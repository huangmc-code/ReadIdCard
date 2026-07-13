# ReadIdCard
本次文件用于解决外网服务器和内网服务器无法直接读取本地读卡服务的问题，
例如：
我自己的本地读卡服务是http://127.0.0.1:6045/ReadIDCard，该接口只作用在本机，当项目部署到服务器时，直接访问可能会出现CORS跨域问题和浏览器策略矛盾（无法直接读取内网）
下面的代理服务是直接在本机开启一个读卡代理，浏览器访问代理链接时，本服务直接转到本机的读卡服务，将结果返回。
需要注意：当你的项目部署到外网时，服务端的nginx代理需要配置https协议。
下面的代理服务已经配置"Access-Control-Allow-Private-Network", "true"，允许私有网络访问。
源代码为：main.go
1.安装读卡代理服务
使用系统管理员运行cmd,cd到本代理服务所在路径下（例如：C:\Users\ykyr\Desktop\idCard）
执行命令：
C:\Windows\System32>cd C:\Users\ykyr\Desktop\idCard

C:\Users\ykyr\Desktop\idCard>cardService install
Installing service '读卡器代理服务 (CardProxy)'...
Service '读卡器代理服务 (CardProxy)' was installed successfully.
服务安装完成，开机自启已启用
2.启动
目前已经注册服务，重启电脑可开启服务，也可以直接命令启动
C:\Users\ykyr\Desktop\idCard>cardService start
Starting service '读卡器代理服务 (CardProxy)'...
Service '读卡器代理服务 (CardProxy)' started successfully.

C:\Users\ykyr\Desktop\idCard>


3.各种用法：维护
C:\Users\ykyr\Desktop\idCard>cardService usage
用法: cardService.bat [install|uninstall|start|stop|restart|status]
Press any key to continue . . .