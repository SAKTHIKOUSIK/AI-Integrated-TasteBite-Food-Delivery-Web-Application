# AI-Integrated TasteBite Food Delivery Web Application

A full-stack food delivery web application built with Java Servlets/JSP, featuring AI-powered nutrition analysis.

## 🚀 Deployment Guide for Render

### Prerequisites
1. A [Render](https://render.com) account
2. A GitHub account (to push your code)
3. MySQL database (Render provides this)

### Step 1: Prepare Your Repository

1. **Initialize Git and push to GitHub** (if not already done):
```bash
cd AI-Integrated-TasteBite-Food-Delivery-Web-Application
git add .
git commit -m "Prepare for Render deployment"
git push origin main
```

### Step 2: Create MySQL Database on Render

1. Log in to your [Render Dashboard](https://dashboard.render.com/)
2. Click **"New +"** → Select **"MySQL"**
3. Configure your database:
   - **Name**: `tastebite-db` (or your preferred name)
   - **Database**: `fooddeliverydb`
   - **User**: (auto-generated)
   - **Region**: Choose closest to your users
   - **Plan**: Free tier or paid plan
4. Click **"Create Database"**
5. Wait for the database to be created
6. **Important**: Copy the **Internal Database URL** from the database dashboard

### Step 3: Import Database Schema

1. In your Render MySQL dashboard, click **"Connect"**
2. Use the provided connection details to connect via MySQL client or phpMyAdmin
3. Import your database schema and initial data:

```sql
-- Create your tables here
-- Example:
CREATE TABLE IF NOT EXISTS `user` (
  `userId` INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(100),
  `email` VARCHAR(100) UNIQUE,
  `password` VARCHAR(255),
  `address` VARCHAR(255),
  `role` VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS `restaurant` (
  `restaurantId` INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(100),
  `cuisineType` VARCHAR(50),
  `deliveryTime` INT,
  `address` VARCHAR(255),
  `adminUserId` INT,
  `rating` DECIMAL(2,1),
  `isActive` BOOLEAN,
  `imagePath` VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS `menu` (
  `menuId` INT PRIMARY KEY AUTO_INCREMENT,
  `restaurantId` INT,
  `itemName` VARCHAR(100),
  `description` TEXT,
  `price` DECIMAL(10,2),
  `isAvailable` BOOLEAN,
  `imagePath` VARCHAR(255),
  FOREIGN KEY (`restaurantId`) REFERENCES `restaurant`(`restaurantId`)
);

CREATE TABLE IF NOT EXISTS `order` (
  `orderId` INT PRIMARY KEY AUTO_INCREMENT,
  `userId` INT,
  `restaurantId` INT,
  `orderDate` DATETIME,
  `totalAmount` DECIMAL(10,2),
  `status` VARCHAR(20),
  `paymentMode` VARCHAR(20),
  FOREIGN KEY (`userId`) REFERENCES `user`(`userId`),
  FOREIGN KEY (`restaurantId`) REFERENCES `restaurant`(`restaurantId`)
);

CREATE TABLE IF NOT EXISTS `orderitem` (
  `orderItemId` INT PRIMARY KEY AUTO_INCREMENT,
  `orderId` INT,
  `menuId` INT,
  `quantity` INT,
  `subTotal` DECIMAL(10,2),
  FOREIGN KEY (`orderId`) REFERENCES `order`(`orderId`),
  FOREIGN KEY (`menuId`) REFERENCES `menu`(`menuId`)
);
```

### Step 4: Deploy Web Service on Render

1. In Render Dashboard, click **"New +"** → Select **"Web Service"**
2. Connect your GitHub repository
3. Configure the web service:

   **Basic Settings:**
   - **Name**: `tastebite-app` (or your preferred name)
   - **Region**: Same as your database
   - **Branch**: `main`
   - **Root Directory**: Leave empty
   - **Runtime**: `Java`
   - **Build Command**: 
     ```
     mvn clean package
     ```
   - **Start Command**: 
     ```
     java -jar target/dependency/webapp-runner.jar --port $PORT target/*.war
     ```

   **Advanced Settings:**
   - **Environment Variables**: Click "Add Environment Variable"
     - Key: `DATABASE_URL`
     - Value: Paste the **Internal Database URL** from your MySQL database
       (Format: `mysql://username:password@host:port/database`)
     
     - Key: `JAVA_OPTS`
     - Value: `-Xmx512m -Xms256m`

4. Click **"Create Web Service"**

### Step 5: Monitor Deployment

1. Render will automatically build and deploy your application
2. Watch the logs for any errors
3. Once deployed, you'll get a URL like: `https://tastebite-app.onrender.com`

### Step 6: Verify Deployment

1. Visit your application URL
2. Test the following:
   - User registration
   - User login
   - Browse restaurants
   - View menu items
   - Add items to cart
   - Checkout process
   - AI nutrition analysis

## 🔧 Troubleshooting

### Database Connection Issues
- Verify the `DATABASE_URL` environment variable is set correctly
- Ensure the MySQL database is running
- Check that the database schema is imported

### Build Failures
- Check the build logs in Render dashboard
- Ensure all dependencies are in `pom.xml`
- Verify Java version is 17

### Application Crashes
- Check the application logs in Render dashboard
- Verify environment variables are set
- Check for any missing database tables

## 📝 Local Development

To run locally:

1. Install Java 17 and Maven
2. Set up local MySQL database
3. Update database credentials in `DBconnection.java` (local section)
4. Build the project:
   ```bash
   mvn clean package
   ```
5. Deploy the WAR file to Tomcat 10.1

## 🌟 Features

- User authentication and authorization
- Restaurant browsing and search
- Menu management
- Shopping cart functionality
- Order placement and tracking
- AI-powered nutrition analysis
- Responsive design for mobile and desktop

## 🛠️ Technology Stack

- **Backend**: Java Servlets, JSP
- **Database**: MySQL
- **Server**: Apache Tomcat 10.1
- **Build Tool**: Maven
- **Frontend**: HTML, CSS, JavaScript

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Author

Sakthi Kousik

---

**Need Help?** Check the [Render Documentation](https://render.com/docs) or open an issue on GitHub.
