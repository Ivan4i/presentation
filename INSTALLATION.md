# Инструкция по установке Xray VPN (VMess + VLess)

## Подключение к серверу

Подключитесь к вашему серверу через SSH:

```bash
ssh root@83.222.19.161
```

Введите пароль: `YH2nzuaAq6*m`

## Установка

### Шаг 1: Загрузка скрипта на сервер

После подключения к серверу, загрузите скрипт установки:

```bash
curl -O https://raw.githubusercontent.com/[YOUR-REPO]/setup-xray-vpn.sh
# ИЛИ если скрипт локально, используйте scp для загрузки:
# На вашем локальном компьютере:
# scp setup-xray-vpn.sh root@83.222.19.161:/root/
```

Или создайте файл вручную:

```bash
nano setup-xray-vpn.sh
```

Скопируйте содержимое скрипта `setup-xray-vpn.sh` в этот файл, затем сохраните (Ctrl+O, Enter, Ctrl+X).

### Шаг 2: Установка прав на выполнение

```bash
chmod +x setup-xray-vpn.sh
```

### Шаг 3: Запуск установки

```bash
./setup-xray-vpn.sh
```

Скрипт автоматически:
- Обновит систему
- Установит Xray-core
- Сгенерирует UUID для VMess и VLess
- Настроит конфигурацию
- Настроит firewall
- Запустит сервис
- Выведет настройки подключения

### Шаг 4: Сохранение настроек

После завершения установки, все настройки будут отображены на экране и сохранены в файле:

```bash
cat /root/xray-vpn-config.txt
```

## Что будет установлено

- **VMess** на порту **443** с WebSocket
- **VLess** на порту **8443** с WebSocket

## Управление сервисом

### Проверка статуса
```bash
systemctl status xray
```

### Остановка
```bash
systemctl stop xray
```

### Запуск
```bash
systemctl start xray
```

### Перезапуск
```bash
systemctl restart xray
```

### Просмотр логов
```bash
journalctl -u xray -f
```

## Проверка открытых портов

```bash
netstat -tulpn | grep xray
# или
ss -tulpn | grep xray
```

Вы должны увидеть, что Xray слушает порты 443 и 8443.

## Использование на клиенте

После установки вы получите:
1. **VMess ссылку** - для импорта в v2rayNG, v2rayN и другие клиенты
2. **VLess ссылку** - для импорта в современные клиенты

Просто скопируйте ссылку и импортируйте в ваше клиентское приложение.

## Клиентские приложения

### Android
- **v2rayNG** - https://github.com/2dust/v2rayNG/releases

### iOS
- **Shadowrocket** (платное)
- **Quantumult X** (платное)

### Windows
- **v2rayN** - https://github.com/2dust/v2rayN/releases
- **Qv2ray** - https://github.com/Qv2ray/Qv2ray

### macOS
- **V2rayU** - https://github.com/yanue/V2rayU
- **Qv2ray** - https://github.com/Qv2ray/Qv2ray

### Linux
- **Qv2ray** - https://github.com/Qv2ray/Qv2ray
- **v2raya** - https://github.com/v2rayA/v2rayA

## Troubleshooting

### Xray не запускается

Проверьте логи:
```bash
journalctl -u xray -n 50 --no-pager
```

### Проверка конфигурации

```bash
/usr/local/bin/xray -test -config /usr/local/etc/xray/config.json
```

### Порты заняты

Проверьте, что порты 443 и 8443 не используются другими приложениями:
```bash
lsof -i :443
lsof -i :8443
```

### Переустановка

Если нужно переустановить:
```bash
systemctl stop xray
bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ remove
./setup-xray-vpn.sh
```

## Безопасность

Рекомендации:
1. Регулярно обновляйте систему: `apt update && apt upgrade`
2. Настройте fail2ban для защиты SSH
3. Используйте сложные UUID (скрипт генерирует их автоматически)
4. Регулярно мониторьте логи

## Обновление Xray

```bash
bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install
systemctl restart xray
```
