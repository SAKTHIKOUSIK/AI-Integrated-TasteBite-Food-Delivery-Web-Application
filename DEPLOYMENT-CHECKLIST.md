# Render Deployment Checklist

## Pre-Deployment Checklist

- [ ] Code is committed to GitHub repository
- [ ] All sensitive data removed from code (passwords, API keys)
- [ ] Database connection uses environment variables
- [ ] `pom.xml` file is present and configured
- [ ] `Procfile` is present
- [ ] `.gitignore` is configured

## Render Setup Checklist

### 1. Database Setup
- [ ] Created MySQL database on Render
- [ ] Noted down the Internal Database URL
- [ ] Connected to database using MySQL client
- [ ] Imported `database-schema.sql`
- [ ] Verified tables are created
- [ ] Verified sample data is inserted

### 2. Web Service Setup
- [ ] Created new Web Service on Render
- [ ] Connected GitHub repository
- [ ] Set runtime to Java
- [ ] Configured build command: `mvn clean package`
- [ ] Configured start command: `java -jar target/dependency/webapp-runner.jar --port $PORT target/*.war`
- [ ] Added `DATABASE_URL` environment variable
- [ ] Added `JAVA_OPTS` environment variable
- [ ] Selected appropriate plan (Free or Paid)

### 3. Deployment
- [ ] Triggered manual deploy or pushed to GitHub
- [ ] Monitored build logs for errors
- [ ] Waited for deployment to complete
- [ ] Noted the application URL

## Post-Deployment Testing

### Basic Functionality
- [ ] Application loads without errors
- [ ] Home page displays correctly
- [ ] Can navigate to different pages

### User Authentication
- [ ] Registration page works
- [ ] Can create new user account
- [ ] Login page works
- [ ] Can login with test credentials
- [ ] Logout functionality works

### Restaurant Features
- [ ] Restaurant list displays
- [ ] Can view restaurant details
- [ ] Restaurant images load (if applicable)

### Menu Features
- [ ] Menu items display for each restaurant
- [ ] Can view menu item details
- [ ] Prices display correctly

### Cart Features
- [ ] Can add items to cart
- [ ] Cart displays correct items
- [ ] Can update quantities
- [ ] Can remove items
- [ ] Total price calculates correctly

### Checkout Features
- [ ] Checkout page loads
- [ ] Can enter delivery details
- [ ] Can select payment method
- [ ] Order confirmation works

### Database Connectivity
- [ ] Data persists across sessions
- [ ] New orders appear in database
- [ ] User data is saved correctly

## Troubleshooting Steps

If deployment fails:

1. **Check Build Logs**
   - Look for compilation errors
   - Verify all dependencies are resolved
   - Check Java version compatibility

2. **Check Application Logs**
   - Look for runtime errors
   - Verify database connection
   - Check for missing environment variables

3. **Verify Environment Variables**
   - DATABASE_URL is set correctly
   - Format: `mysql://username:password@host:port/database`
   - No extra spaces or special characters

4. **Database Connection Issues**
   - Verify database is running
   - Check database credentials
   - Ensure database schema is imported
   - Test connection from Render shell

5. **Port Issues**
   - Ensure `$PORT` variable is used in start command
   - Don't hardcode port numbers

## Common Issues and Solutions

### Issue: "Failed to connect to database"
**Solution**: 
- Verify DATABASE_URL environment variable
- Check database is running on Render
- Ensure database allows connections from web service

### Issue: "ClassNotFoundException: com.mysql.cj.jdbc.Driver"
**Solution**: 
- Verify mysql-connector-j dependency in pom.xml
- Rebuild the application

### Issue: "404 Not Found"
**Solution**: 
- Check web.xml welcome-file-list
- Verify servlet mappings
- Ensure WAR file is deployed correctly

### Issue: "Out of Memory Error"
**Solution**: 
- Increase JAVA_OPTS memory settings
- Upgrade to a paid Render plan with more RAM

### Issue: "Build timeout"
**Solution**: 
- Optimize build process
- Remove unnecessary dependencies
- Upgrade to a paid plan for faster builds

## Performance Optimization

After successful deployment:

- [ ] Enable caching where appropriate
- [ ] Optimize database queries
- [ ] Add database indexes for frequently queried columns
- [ ] Compress static assets
- [ ] Monitor application performance
- [ ] Set up error tracking (e.g., Sentry)
- [ ] Configure logging

## Security Checklist

- [ ] All passwords are hashed (not plain text)
- [ ] SQL injection prevention implemented
- [ ] XSS protection enabled
- [ ] HTTPS is enforced
- [ ] Environment variables used for sensitive data
- [ ] Database credentials not in source code
- [ ] Session management is secure

## Monitoring and Maintenance

- [ ] Set up uptime monitoring
- [ ] Configure email alerts for downtime
- [ ] Regular database backups
- [ ] Monitor disk space usage
- [ ] Monitor memory usage
- [ ] Review application logs regularly
- [ ] Keep dependencies updated

## Next Steps

After successful deployment:

1. **Custom Domain** (Optional)
   - Purchase domain name
   - Configure DNS settings
   - Add custom domain in Render

2. **SSL Certificate**
   - Render provides free SSL
   - Verify HTTPS is working

3. **Continuous Deployment**
   - Configure auto-deploy on GitHub push
   - Set up staging environment

4. **Monitoring**
   - Set up application monitoring
   - Configure error tracking
   - Set up performance monitoring

5. **Scaling** (If needed)
   - Upgrade to paid plan
   - Enable auto-scaling
   - Add load balancing

## Support Resources

- [Render Documentation](https://render.com/docs)
- [Render Community](https://community.render.com)
- [Render Status Page](https://status.render.com)
- [GitHub Issues](https://github.com/SAKTHIKOUSIK/AI-Integrated-TasteBite-Food-Delivery-Web-Application/issues)

---

**Deployment Date**: _________________

**Deployed By**: _________________

**Application URL**: _________________

**Database URL**: _________________ (Keep secure!)

**Notes**: 
_________________________________________________________________
_________________________________________________________________
_________________________________________________________________
