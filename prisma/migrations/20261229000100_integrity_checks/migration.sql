-- Rules the database enforces even if application code has a bug.
ALTER TABLE "Lease" ADD CONSTRAINT "Lease_dates_check" CHECK ("endDate" > "startDate");
ALTER TABLE "Lease" ADD CONSTRAINT "Lease_amounts_check" CHECK ("monthlyRent" > 0 AND "securityDeposit" >= 0);
ALTER TABLE "RentPayment" ADD CONSTRAINT "RentPayment_amounts_check" CHECK ("amountDue" >= 0 AND "amountPaid" >= 0 AND "amountPaid" <= "amountDue");
ALTER TABLE "PaymentTransaction" ADD CONSTRAINT "PaymentTransaction_amount_check" CHECK ("amount" > 0);
ALTER TABLE "Expense" ADD CONSTRAINT "Expense_amount_check" CHECK ("amount" >= 0);
ALTER TABLE "Property" ADD CONSTRAINT "Property_values_check" CHECK (("purchasePrice" IS NULL OR "purchasePrice" >= 0) AND ("marketValue" IS NULL OR "marketValue" >= 0));
ALTER TABLE "ExchangeRate" ADD CONSTRAINT "ExchangeRate_rate_check" CHECK ("rate" > 0);
