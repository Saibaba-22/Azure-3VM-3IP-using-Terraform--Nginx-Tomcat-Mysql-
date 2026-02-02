3 - TIER ARCHITECTURE AZURE PROJECT USING TERRAFORM 

3 – Tier Architecture Diagram or Flow Chart
+-------------------------------------------------------------------------------+
|                          |                                         |                                    |
|  WEB SERVER | APPLICATION SERVER | DATABASE SERVER |
|                          |                                         |                                    |
|  PORT : 80       |    PORT : 8080               |   PORT :3306            |
|                          |                                         |                                    |
+-------------------------------------------------------------------------------+

Aim : Create 3 tier architecture in azure using terraform and with secure Connection 

Requirements : RG, Virtual Networks, Subnets, Public IP, NIC Card, Network Security Group and Virtual Machines

Using Terraform Create Files and execute it to deploy

1. Provider File 
For providing version, provider blocks and for storage support backend block

2. RgVnetsub.tf
Using this file or code 
Create Resource Group, Virtual Network and Subnets 

Note : For Free account due to location, RAM and CPUs issue 
2 locations are used 
1 location is for storage and 1 Virtual Machines 
1 Location is for 2 Virtual Machines 
Use peering for Virtual Network Communication 

3. Public IP 
Using this file or code for creating public IP address

4. NIC Card
Using this file or code for creating NIC Card 
and attach Public IP to NIC 

5. NSG 
Using this file or code for creating NSG 
and attach NSG to Subnet

there is a folder known as windows and linux 
if you want to create windows Virtual Machine 
execute 3 files from Windows 

if you want to create Linux Virtual Machine 
execute 3 files from Linux 

6. Virtual Machine 
1st block is for RG, Virtual network and Subnet 
2nd is for OS Disk
3rd is for OS 
4th is for authentication 



for Web Server
Steps for installing Nginx :- 

	With sudo user 
•	Sudo su
•	Apt update 
•	Install nginx -y

or 

	Normal user
•	sudo apt update 
•	sudo apt install Nginx -y



For App Server 
Steps for install Tomcat
Login and install Tomcat
Steps for installing Tomcat :- 

	Tomcat Install 
•	sudo apt update
•	sudo apt upgrade -y
•	sudo apt install openjdk-17-jdk -y
o	java -version 
•	wget https://downloads.apache.org/tomcat/tomcat-9/v9.0.113/bin/apache-tomcat-9.0.113.tar.gz
•	sudo tar xzf apache-tomcat-9.0.113.tar.gz -C /opt/tomcat --strip-components=1
•	set permissions 
o	sudo chown -R tomcat:tomcat /opt/tomcat
o	sudo chmod -R u+x /opt/tomcat/bin
•	sudo nano /etc/systemd/system/tomcat.service

	 [Unit]
	Description=Apache Tomcat
	After=network.target
	
	 [Service]
	Type=forking
	
	User=tomcat
	Group=tomcat
	
	Environment="JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64"
	Environment="CATALINA_HOME=/opt/tomcat"
	Environment="CATALINA_BASE=/opt/tomcat"
	Environment="CATALINA_PID=/opt/tomcat/temp/tomcat.pid"
	
	ExecStart=/opt/tomcat/bin/startup.sh
	ExecStop=/opt/tomcat/bin/shutdown.sh
	
	Restart=always
	
	 [Install]
	WantedBy=multi-user.target

•	sudo systemctl daemon-reload
•	sudo systemctl start tomcat
•	sudo systemctl enable tomcat
•	sudo systemctl status tomcat

•	sudo ufw allow 8080
•	sudo ufw reload

Now enter in chrome url IPaddress:8080



for My sql 


III.	 For Data Base Server 
Login and install My SQL
Steps for installing My SQL :- 

	For Installing my sql 
•	sudo su
•	apt update
•	apt upgrade -y
•	sudo apt install mysql-server -y

For checking : sudo systemctl status mysql

if yes sudo My SQL
if no : sudo systemctl start mysql
sudo systemctl enable mysql


