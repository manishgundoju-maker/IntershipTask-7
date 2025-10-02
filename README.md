# IntershipTask-7
Task 7: Creating Views (Basic view, Join-based view, Aggregated view, Security/abstraction view)
1. Simple View (CustomerInfo)

A simple view that selects only certain columns from a table.

It hides unnecessary details and shows only CustomerID, Name, and City.

Useful for providing a clean, simplified version of the table.

2. Complex View with JOIN (CustomerOrders)

A view that joins two related tables (Customers and Orders).

It combines customer details with their order information.

This saves users from writing long join queries repeatedly.

3. Aggregated View (CustomerTotalOrders)

A view that uses SUM and GROUP BY to calculate total spending per customer.

It simplifies reporting by directly returning summarized results.

Useful for analytics without exposing raw order details.

4. Security / Abstraction View (SecureOrders)

A restricted view that hides sensitive or unnecessary columns.

Provides only selected fields like OrderID, CustomerID, and Amount.

Improves security and controls access to sensitive data.
