CREATE DATABASE WebRequestsDB;
GO

USE WebRequestsDB;
GO

CREATE TABLE Clients (
    ClientID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20),
    Email NVARCHAR(100)
);
GO

CREATE TABLE RequestStatuses (
    StatusID INT IDENTITY(1,1) PRIMARY KEY,
    StatusName NVARCHAR(50) NOT NULL
);
GO

CREATE TABLE Requests (
    RequestID INT IDENTITY(1,1) PRIMARY KEY,
    ClientID INT NOT NULL,
    StatusID INT NOT NULL,
    RequestText NVARCHAR(500) NOT NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Requests_Clients
        FOREIGN KEY (ClientID) REFERENCES Clients(ClientID),

    CONSTRAINT FK_Requests_Statuses
        FOREIGN KEY (StatusID) REFERENCES RequestStatuses(StatusID)
);
GO

INSERT INTO Clients (FullName, Phone, Email)
VALUES
(N'Иванов Иван Иванович', N'+79991111111', N'ivanov@example.com'),
(N'Петров Петр Петрович', N'+79992222222', N'petrov@example.com');
GO

INSERT INTO RequestStatuses (StatusName)
VALUES
(N'Новая'),
(N'В работе'),
(N'Завершена');
GO

INSERT INTO Requests (ClientID, StatusID, RequestText)
VALUES
(1, 1, N'Заявка на консультацию'),
(2, 2, N'Заявка на подключение услуги');
GO