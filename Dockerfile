FROM tomcat:9.0-jdk21-temurin-noble

# Remove Tomcat's default applications
RUN rm -rf /usr/local/tomcat/webapps/*

# Deploy Hotstar as the root application
COPY target/myapp.war /usr/local/tomcat/webapps/ROOT.war

# Tomcat listens on port 8080 inside the container
EXPOSE 8080
