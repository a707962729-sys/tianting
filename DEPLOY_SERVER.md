# 部署天庭项目到103.153.138.222

## 方法1：使用WinSCP（推荐）

1. 下载WinSCP: https://winscp.net/eng/download.php
2. 连接信息：
   - 主机名: 103.153.138.222
   - 用户名: root
   - 密码: Jia_4800324
3. 上传以下文件：
   - `e:\tianting\web\classic\dist\` → `/www/tianting/web/classic/dist/`
   - `e:\tianting\tianting.exe` → `/www/tianting/`

4. SSH登录服务器后执行：
   ```bash
   cd /www/tianting
   pkill -f tianting || true
   nohup ./tianting.exe > /dev/null 2>&1 &
   ```

## 方法2：使用宝塔面板

1. 登录宝塔面板
2. 上传文件到对应目录
3. 重启服务

## 需要上传的文件

| 本地路径 | 服务器路径 |
|---------|-----------|
| `e:\tianting\web\classic\dist\*` | `/www/tianting/web/classic/dist/` |
| `e:\tianting\tianting.exe` | `/www/tianting/` |

## 部署后访问

- IP: http://103.153.138.222/
- 域名: http://tokenova.top/