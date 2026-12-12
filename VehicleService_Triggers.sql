USE VehicleServiceDB;
GO

-- Trigger 1
CREATE OR ALTER TRIGGER trg_ValidatePayment
ON Payment
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT P.INV_ID
        FROM Payment P
        JOIN Invoice I ON P.INV_ID = I.INV_ID
        JOIN inserted X ON P.INV_ID = X.INV_ID
        GROUP BY P.INV_ID, I.TotalAmount
        HAVING SUM(P.Amount) > I.TotalAmount
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50001, 'Payment exceeds invoice amount.', 1;
    END
END;
GO

-- Trigger 2
CREATE OR ALTER TRIGGER trg_AppointmentStatusAudit
ON Appointment
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO AppointmentAudit (AP_ID, OldStatus, NewStatus)
    SELECT I.AP_ID, D.Status, I.Status
    FROM inserted I
    JOIN deleted D ON I.AP_ID = D.AP_ID
    WHERE I.Status <> D.Status;
END;
GO

-- Trigger 3
CREATE OR ALTER TRIGGER trg_PaymentAudit
ON Payment
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO PaymentAudit (PayID, INV_ID, Amount, Method)
    SELECT PayID, INV_ID, Amount, Method
    FROM inserted;
END;
GO