-- Cash the customer handed over when taking the equipment.
-- Printed on the rent invoice as "Customer Paid" with the balance returned / to pay.
-- (EquipmentRent::ensureCashReceivedColumn() also adds this automatically on first save.)
ALTER TABLE `equipment_rent`
ADD COLUMN `cash_received` DECIMAL(15,2) NOT NULL DEFAULT 0.00 AFTER `deposit_total`;
