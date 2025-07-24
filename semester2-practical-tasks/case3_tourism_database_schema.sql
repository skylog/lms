-- Таблица: Customers — информация о туристах
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY AUTO_INCREMENT,
  FirstName VARCHAR(100) NOT NULL,
  LastName VARCHAR(100) NOT NULL,
  ContactEmail VARCHAR(150),
  PhoneNumber VARCHAR(30)
);

-- Таблица: Destinations — список стран
CREATE TABLE Destinations (
  DestinationID INT PRIMARY KEY AUTO_INCREMENT,
  CountryName VARCHAR(120) NOT NULL
);

-- Таблица: Locations — города в странах
CREATE TABLE Locations (
  LocationID INT PRIMARY KEY AUTO_INCREMENT,
  CityName VARCHAR(120) NOT NULL,
  DestinationRef INT NOT NULL,
  FOREIGN KEY (DestinationRef) REFERENCES Destinations(DestinationID)
);

-- Таблица: Packages — туристические пакеты
CREATE TABLE Packages (
  PackageID INT PRIMARY KEY AUTO_INCREMENT,
  Title VARCHAR(150) NOT NULL,
  Details TEXT,
  DestinationRef INT NOT NULL,
  LocationRef INT NOT NULL,
  Cost DECIMAL(12,2),
  StartDate DATE,
  EndDate DATE,
  FOREIGN KEY (DestinationRef) REFERENCES Destinations(DestinationID),
  FOREIGN KEY (LocationRef) REFERENCES Locations(LocationID)
);

-- Таблица: Bookings — заказы туров (переменная информация)
CREATE TABLE Bookings (
  BookingID INT PRIMARY KEY AUTO_INCREMENT,
  CustomerRef INT NOT NULL,
  PackageRef INT NOT NULL,
  BookingTimestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  OrderStatus VARCHAR(50),
  FOREIGN KEY (CustomerRef) REFERENCES Customers(CustomerID),
  FOREIGN KEY (PackageRef) REFERENCES Packages(PackageID)
);