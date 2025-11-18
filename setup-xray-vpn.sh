#!/bin/bash

# Цвета для вывода
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}================================${NC}"
echo -e "${BLUE}  Установка Xray VPN (VMess + VLess)${NC}"
echo -e "${BLUE}================================${NC}\n"

# Проверка прав root
if [[ $EUID -ne 0 ]]; then
   echo -e "${RED}Этот скрипт должен быть запущен с правами root${NC}"
   exit 1
fi

# Обновление системы
echo -e "${GREEN}[1/7] Обновление системы...${NC}"
apt update && apt upgrade -y

# Установка необходимых пакетов
echo -e "${GREEN}[2/7] Установка необходимых пакетов...${NC}"
apt install -y curl wget unzip uuid-runtime

# Загрузка и установка Xray
echo -e "${GREEN}[3/7] Загрузка и установка Xray-core...${NC}"
bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install

# Генерация UUID для пользователей
echo -e "${GREEN}[4/7] Генерация UUID...${NC}"
UUID_VMESS=$(uuidgen)
UUID_VLESS=$(uuidgen)

echo -e "${BLUE}UUID для VMess: ${UUID_VMESS}${NC}"
echo -e "${BLUE}UUID для VLess: ${UUID_VLESS}${NC}"

# Создание конфигурационного файла
echo -e "${GREEN}[5/7] Создание конфигурации Xray...${NC}"
cat > /usr/local/etc/xray/config.json <<EOF
{
  "log": {
    "loglevel": "warning"
  },
  "inbounds": [
    {
      "port": 443,
      "protocol": "vmess",
      "settings": {
        "clients": [
          {
            "id": "${UUID_VMESS}",
            "alterId": 0
          }
        ]
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {
          "path": "/vmess"
        }
      }
    },
    {
      "port": 8443,
      "protocol": "vless",
      "settings": {
        "clients": [
          {
            "id": "${UUID_VLESS}",
            "level": 0
          }
        ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "security": "none",
        "wsSettings": {
          "path": "/vless"
        }
      }
    }
  ],
  "outbounds": [
    {
      "protocol": "freedom",
      "settings": {}
    }
  ]
}
EOF

# Настройка firewall
echo -e "${GREEN}[6/7] Настройка firewall...${NC}"
ufw allow 443/tcp
ufw allow 8443/tcp
ufw --force enable

# Запуск и включение автозапуска
echo -e "${GREEN}[7/7] Запуск Xray сервиса...${NC}"
systemctl enable xray
systemctl restart xray
sleep 2

# Проверка статуса
if systemctl is-active --quiet xray; then
    echo -e "\n${GREEN}✓ Xray успешно установлен и запущен!${NC}\n"
else
    echo -e "\n${RED}✗ Ошибка запуска Xray. Проверьте логи: journalctl -u xray -n 50${NC}\n"
    exit 1
fi

# Получение IP адреса сервера
SERVER_IP=$(curl -s ifconfig.me)

# Генерация ссылок для подключения
echo -e "${BLUE}================================${NC}"
echo -e "${BLUE}  Настройки подключения${NC}"
echo -e "${BLUE}================================${NC}\n"

# VMess конфигурация
VMESS_CONFIG=$(cat <<VMESS_EOF
{
  "v": "2",
  "ps": "VPN-VMess",
  "add": "${SERVER_IP}",
  "port": "443",
  "id": "${UUID_VMESS}",
  "aid": "0",
  "net": "ws",
  "type": "none",
  "host": "",
  "path": "/vmess",
  "tls": ""
}
VMESS_EOF
)

VMESS_LINK="vmess://$(echo -n "$VMESS_CONFIG" | base64 -w 0)"

echo -e "${GREEN}VMess настройки:${NC}"
echo -e "  Адрес: ${SERVER_IP}"
echo -e "  Порт: 443"
echo -e "  UUID: ${UUID_VMESS}"
echo -e "  Сеть: WebSocket"
echo -e "  Путь: /vmess"
echo -e "  AlterId: 0"
echo -e "\n${GREEN}VMess ссылка:${NC}"
echo -e "${VMESS_LINK}\n"

echo -e "${GREEN}VLess настройки:${NC}"
echo -e "  Адрес: ${SERVER_IP}"
echo -e "  Порт: 8443"
echo -e "  UUID: ${UUID_VLESS}"
echo -e "  Сеть: WebSocket"
echo -e "  Путь: /vless"
echo -e "  Шифрование: none"
echo -e "\n${GREEN}VLess ссылка:${NC}"
echo -e "vless://${UUID_VLESS}@${SERVER_IP}:8443?type=ws&path=/vless&encryption=none#VPN-VLess\n"

# Сохранение настроек в файл
cat > /root/xray-vpn-config.txt <<CONFIG_EOF
=================================
Xray VPN - Настройки подключения
=================================

Дата установки: $(date)
IP сервера: ${SERVER_IP}

----- VMess -----
Адрес: ${SERVER_IP}
Порт: 443
UUID: ${UUID_VMESS}
AlterId: 0
Сеть: WebSocket
Путь: /vmess

VMess ссылка:
${VMESS_LINK}

----- VLess -----
Адрес: ${SERVER_IP}
Порт: 8443
UUID: ${UUID_VLESS}
Сеть: WebSocket
Путь: /vless
Шифрование: none

VLess ссылка:
vless://${UUID_VLESS}@${SERVER_IP}:8443?type=ws&path=/vless&encryption=none#VPN-VLess

----- Управление сервисом -----
Статус: systemctl status xray
Остановить: systemctl stop xray
Запустить: systemctl start xray
Перезапустить: systemctl restart xray
Логи: journalctl -u xray -f

----- Конфигурация -----
Файл конфига: /usr/local/etc/xray/config.json
CONFIG_EOF

echo -e "${BLUE}================================${NC}"
echo -e "${GREEN}Настройки сохранены в файл: /root/xray-vpn-config.txt${NC}"
echo -e "${BLUE}================================${NC}\n"

echo -e "${GREEN}Установка завершена! Используйте ссылки выше для подключения.${NC}\n"
