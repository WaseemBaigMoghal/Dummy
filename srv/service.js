const cds = require('@sap/cds');

/**
 * Implement the business logic for the CAPSTONE Customer Loyalty and Rewards Management application using CAP Node.js event handlers.
 */
module.exports = cds.service.impl(async function() {
  const { Customers, Transactions, Redemptions } = cds.entities;

  /**
   * @Before(event = "CREATE", entity = "Transactions")
   */
  this.before('CREATE', 'Transactions', async (req) => {
    const { channel, amount, customer_ID } = req.data;

    // Validate that customer_ID is provided
    if (!customer_ID) {
      req.error(400, 'Customer ID must be provided');
      return;
    }

    // Retrieve the corresponding customer
    const customer = await SELECT.one.from(Customers).where({ ID: customer_ID });
    if (!customer) {
      req.error(404, 'Customer not found');
      return;
    }

    // Transaction validation
    if (!amount || amount <= 0) {
      req.error(400, 'Transaction amount must be greater than zero');
      return;
    }
    if (!channel || (channel !== 'Store' && channel !== 'Online')) {
      req.error(400, 'Transaction channel must be either "Store" or "Online"');
      return;
    }

    // Calculate pointsEarned based on the transaction channel
    let pointsEarned = 0;
    if (channel === 'Store') {
      pointsEarned = Math.floor(amount);
    } else if (channel === 'Online') {
      pointsEarned = Math.floor(amount * 2);
    }
    req.data.pointsEarned = pointsEarned;

    // Add the earned points to the corresponding customer's totalPoints
    await UPDATE(Customers).set({ totalPoints: customer.totalPoints + pointsEarned }).where({ ID: customer_ID });
  });

  /**
   * @Before(event = "CREATE", entity = "Redemptions")
   */
  this.before('CREATE', 'Redemptions', async (req) => {
    const { pointsUsed, customer_ID } = req.data;

    // Validate that customer_ID is provided
    if (!customer_ID) {
      req.error(400, 'Customer ID must be provided');
      return;
    }

    // Retrieve the corresponding customer
    const customer = await SELECT.one.from(Customers).where({ ID: customer_ID });
    if (!customer) {
      req.error(404, 'Customer not found');
      return;
    }

    // Redemption validation
    if (!pointsUsed || pointsUsed <= 0) {
      req.error(400, 'Points used must be greater than zero');
      return;
    }

    // Check whether the customer's totalPoints is greater than or equal to pointsUsed
    if (customer.totalPoints < pointsUsed) {
      req.error(400, 'Insufficient points for redemption');
      return;
    }

    // Deduct pointsUsed from the customer's totalPoints
    await UPDATE(Customers).set({ totalPoints: customer.totalPoints - pointsUsed }).where({ ID: customer_ID });
  });
});