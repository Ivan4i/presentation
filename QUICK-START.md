# Быстрый старт - Установка VPN на ваш сервер

## Информация о сервере
- **IP**: 83.222.19.161
- **Пользователь**: root
- **ОС**: Ubuntu 24.04

## Шаг 1: Подключение к серверу

Откройте терминал и выполните:

```bash
ssh root@83.222.19.161
```

Введите пароль: `YH2nzuaAq6*m`

## Шаг 2: Скачивание скрипта

На сервере выполните одну из команд:

**Вариант A: Если файл уже в репозитории GitHub**
```bash
wget https://raw.githubusercontent.com/Ivan4i/presentation/claude/setup-vpn-protocols-011Q9zJsnC52CMnbrmBsH8kt/setup-xray-vpn.sh
```

**Вариант B: Создать файл вручную**
```bash
nano setup-xray-vpn.sh
```
Затем скопируйте содержимое файла `setup-xray-vpn.sh` из репозитория

**Вариант C: Загрузить с локального компьютера через SCP**

На вашем локальном компьютере (в папке с файлом):
```bash
scp setup-xray-vpn.sh root@83.222.19.161:/root/
```

## Шаг 3: Установка прав на выполнение

```bash
chmod +x setup-xray-vpn.sh
```

## Шаг 4: Запуск установки

```bash
./setup-xray-vpn.sh
```

## Шаг 5: Сохранение настроек

После установки скрипт выведет:

```
================================
  Настройки подключения
================================

VMess настройки:
  Адрес: 83.222.19.161
  Порт: 443
  UUID: xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
  ...

VMess ссылка:
vmess://eyJ2IjoiMiIsInBzIjoi...

VLess ссылки:
vless://xxxxxxxx-xxxx-xxxx@83.222.19.161:8443?type=ws&path=/vless...
```

**ВАЖНО**: Скопируйте и сохраните эти ссылки!

Настройки также сохраняются в файл:
```bash
cat /root/xray-vpn-config.txt
```

## Шаг 6: Установка клиента

### Для Android:
1. Скачайте **v2rayNG** с [GitHub](https://github.com/2dust/v2rayNG/releases)
2. Установите приложение
3. Нажмите "+" → "Import config from clipboard"
4. Вставьте VMess или VLess ссылку
5. Нажмите на подключение

### Для iOS:
1. Купите **Shadowrocket** в App Store ($2.99)
2. Откройте приложение
3. Нажмите "+" → "Type" → "Subscribe"
4. Вставьте ссылку
5. Включите подключение

### Для Windows:
1. Скачайте **v2rayN** с [GitHub](https://github.com/2dust/v2rayN/releases)
2. Распакуйте архив `v2rayN-With-Core.zip`
3. Запустите `v2rayN.exe`
4. Servers → Import bulk URL from clipboard
5. Вставьте ссылку
6. Выберите сервер и включите прокси

### Для macOS:
1. Скачайте **V2rayU** с [GitHub](https://github.com/yanue/V2rayU/releases)
2. Установите приложение
3. Import → Import from pasteboard
4. Вставьте ссылку
5. Turn On

### Для Linux:
1. Установите **v2raya**:
   ```bash
   bash <(curl -Ls https://raw.githubusercontent.com/v2fly/fhs-install-v2ray/master/install-release.sh)
   wget -qO - https://apt.v2raya.org/key/public-key.asc | sudo tee /etc/apt/trusted.gpg.d/v2raya.asc
   echo "deb https://apt.v2raya.org/ v2raya main" | sudo tee /etc/apt/sources.list.d/v2raya.list
   sudo apt update && sudo apt install v2raya
   sudo systemctl enable v2raya --now
   ```
2. Откройте http://localhost:2017
3. Import → вставьте ссылку
4. Connect

## Проверка работы

После подключения проверьте IP:
```bash
curl ifconfig.me
```

Должен отобразиться: `83.222.19.161`

Или откройте в браузере: https://ifconfig.me

## Управление VPN на сервере

### Проверить статус
```bash
systemctl status xray
```

### Остановить
```bash
systemctl stop xray
```

### Запустить
```bash
systemctl start xray
```

### Перезапустить
```bash
systemctl restart xray
```

### Посмотреть логи
```bash
journalctl -u xray -f
```

### Посмотреть настройки
```bash
cat /root/xray-vpn-config.txt
```

## Если что-то пошло не так

### Скрипт не запускается
```bash
# Убедитесь, что есть права
chmod +x setup-xray-vpn.sh

# Проверьте, что вы root
whoami  # должно вывести: root
```

### Сервис не запустился
```bash
# Посмотрите ошибки
journalctl -u xray -n 50 --no-pager

# Проверьте конфигурацию
/usr/local/bin/xray -test -config /usr/local/etc/xray/config.json
```

### Порты заняты
```bash
# Проверьте, что занимает порты
lsof -i :443
lsof -i :8443

# Если что-то мешает, остановите это
# Например: systemctl stop nginx
```

### Не могу подключиться с клиента
1. Проверьте firewall: `ufw status`
2. Убедитесь, что Xray запущен: `systemctl status xray`
3. Проверьте, что порты слушаются: `netstat -tulpn | grep xray`

## Полезные команды

```bash
# Узнать IP сервера
curl ifconfig.me

# Сгенерировать новый UUID
uuidgen

# Проверить открытые порты
netstat -tulpn

# Обновить систему
apt update && apt upgrade -y

# Посмотреть нагрузку
htop
```

## Дополнительная документация

- [INSTALLATION.md](INSTALLATION.md) - Полная инструкция по установке
- [CLIENT-SETUP.md](CLIENT-SETUP.md) - Детальная настройка всех клиентов
- [README.md](README.md) - Общая информация о проекте

## Что дальше?

После успешного подключения:

1. Сохраните UUID и ссылки в надежном месте
2. Рекомендуется настроить автоматическое обновление системы
3. Можете добавить больше пользователей, отредактировав конфиг
4. Мониторьте использование ресурсов сервера

---

Если остались вопросы - смотрите полную документацию в [INSTALLATION.md](INSTALLATION.md) и [CLIENT-SETUP.md](CLIENT-SETUP.md)
