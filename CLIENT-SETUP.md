# Настройка клиентских приложений

## Общая информация

После установки сервера вы получите две ссылки для подключения:
- VMess ссылка (начинается с `vmess://`)
- VLess ссылка (начинается с `vless://`)

Эти ссылки можно импортировать напрямую в клиентские приложения.

---

## Android - v2rayNG

### Установка
1. Скачайте v2rayNG с [GitHub Releases](https://github.com/2dust/v2rayNG/releases)
2. Установите APK файл

### Импорт конфигурации

**Метод 1: Импорт из буфера обмена**
1. Скопируйте VMess или VLess ссылку
2. Откройте v2rayNG
3. Нажмите на значок "+" в правом верхнем углу
4. Выберите "Import config from clipboard"
5. Конфигурация автоматически импортируется

**Метод 2: Сканирование QR кода**
1. Сгенерируйте QR код из ссылки (можно использовать онлайн генератор)
2. В v2rayNG нажмите "+" → "Scan QR code"
3. Отсканируйте код

### Подключение
1. Выберите импортированную конфигурацию (нажмите на неё)
2. Нажмите на кнопку подключения (значок V в правом нижнем углу)
3. Разрешите создание VPN подключения

---

## iOS - Shadowrocket

### Установка
1. Скачайте Shadowrocket из App Store (платное приложение, ~$2.99)

### Импорт конфигурации

**Метод 1: Через URL**
1. Скопируйте VMess или VLess ссылку
2. Откройте Shadowrocket
3. Нажмите "+" в правом верхнем углу
4. Выберите "Type" → "Subscribe"
5. Вставьте URL и нажмите "Done"

**Метод 2: Сканирование QR**
1. В Shadowrocket нажмите на иконку камеры
2. Отсканируйте QR код

### Подключение
1. Нажмите на переключатель рядом с конфигурацией
2. Разрешите добавление VPN конфигурации
3. Введите пароль/Touch ID

---

## Windows - v2rayN

### Установка
1. Скачайте v2rayN с [GitHub Releases](https://github.com/2dust/v2rayN/releases)
2. Скачайте архив `v2rayN-With-Core.zip`
3. Распакуйте в папку (например, `C:\Program Files\v2rayN`)
4. Запустите `v2rayN.exe`

### Импорт конфигурации

**Метод 1: Импорт из буфера обмена**
1. Скопируйте VMess или VLess ссылку
2. В v2rayN: Servers → Import bulk URL from clipboard
3. Конфигурация добавится в список

**Метод 2: Сканирование QR кода**
1. Servers → Import from QR code on screen
2. Программа автоматически найдёт QR код на экране

**Метод 3: Ручная настройка VMess**
1. Servers → Add VMess server
2. Заполните поля:
   - Address: IP вашего сервера
   - Port: 443
   - User ID: UUID из настроек
   - Alter ID: 0
   - Security: auto
   - Network: ws
   - Path: /vmess

### Подключение
1. Правый клик на иконку в трее
2. Выберите сервер
3. "System Proxy" → "Auto Config System Proxy"

---

## Windows/macOS/Linux - Qv2ray

### Установка
1. Скачайте с [GitHub Releases](https://github.com/Qv2ray/Qv2ray/releases)
2. Установите для вашей ОС
3. При первом запуске скачайте V2Ray Core (Preferences → Kernel Settings)

### Импорт конфигурации

**VMess подключение:**
1. Группы → Default → Правый клик → Создать новое подключение
2. Выберите "VMess"
3. Заполните:
   - Host: IP сервера
   - Port: 443
   - UUID: ваш UUID
   - Alter ID: 0
   - Security: auto
   - Network: WebSocket
   - Path: /vmess

**VLess подключение:**
1. Создайте новое подключение → "VLess"
2. Заполните:
   - Host: IP сервера
   - Port: 8443
   - UUID: ваш UUID
   - Encryption: none
   - Network: WebSocket
   - Path: /vless

### Подключение
1. Правый клик на подключение → Connect
2. Системный прокси настроится автоматически

---

## macOS - V2rayU

### Установка
1. Скачайте с [GitHub Releases](https://github.com/yanue/V2rayU/releases)
2. Откройте DMG и перетащите в Applications
3. При первом запуске разрешите запуск в System Preferences → Security

### Импорт конфигурации

**Метод 1: Из буфера обмена**
1. Скопируйте VMess или VLess ссылку
2. Нажмите на иконку V2rayU в меню баре
3. "Import" → "Import from pasteboard"

**Метод 2: Сканирование QR**
1. Меню → "Import" → "Scan QR code on screen"

### Подключение
1. Выберите сервер из списка
2. Нажмите "Turn On"
3. Pac Mode или Global Mode

---

## Linux - v2raya (Web интерфейс)

### Установка (Debian/Ubuntu)
```bash
# Установка v2ray core
bash <(curl -Ls https://raw.githubusercontent.com/v2fly/fhs-install-v2ray/master/install-release.sh)

# Установка v2raya
wget -qO - https://apt.v2raya.org/key/public-key.asc | sudo tee /etc/apt/trusted.gpg.d/v2raya.asc
echo "deb https://apt.v2raya.org/ v2raya main" | sudo tee /etc/apt/sources.list.d/v2raya.list
sudo apt update
sudo apt install v2raya

# Запуск
sudo systemctl enable v2raya --now
```

### Использование
1. Откройте браузер: `http://localhost:2017`
2. Создайте аккаунт администратора
3. В разделе "Import" вставьте VMess или VLess ссылку
4. Нажмите "Import"
5. Выберите сервер и нажмите "Connect"

---

## Ручная конфигурация (JSON)

Если ваш клиент требует JSON конфигурацию:

### VMess клиент (пример)
```json
{
  "outbounds": [
    {
      "protocol": "vmess",
      "settings": {
        "vnext": [
          {
            "address": "83.222.19.161",
            "port": 443,
            "users": [
              {
                "id": "YOUR-UUID-HERE",
                "alterId": 0,
                "security": "auto"
              }
            ]
          }
        ]
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {
          "path": "/vmess"
        }
      }
    }
  ]
}
```

### VLess клиент (пример)
```json
{
  "outbounds": [
    {
      "protocol": "vless",
      "settings": {
        "vnext": [
          {
            "address": "83.222.19.161",
            "port": 8443,
            "users": [
              {
                "id": "YOUR-UUID-HERE",
                "encryption": "none"
              }
            ]
          }
        ]
      },
      "streamSettings": {
        "network": "ws",
        "security": "none",
        "wsSettings": {
          "path": "/vless"
        }
      }
    }
  ]
}
```

---

## Проверка подключения

### Способ 1: Проверка IP
После подключения откройте:
- https://ifconfig.me
- https://whoer.net

Должен отображаться IP вашего VPN сервера (83.222.19.161)

### Способ 2: Curl
```bash
curl ifconfig.me
```

### Способ 3: DNS leak test
- https://dnsleaktest.com

---

## Типичные проблемы

### Не удаётся подключиться

1. **Проверьте, что сервер запущен:**
   ```bash
   ssh root@83.222.19.161
   systemctl status xray
   ```

2. **Проверьте firewall:**
   ```bash
   ufw status
   ```

3. **Проверьте порты:**
   ```bash
   netstat -tulpn | grep xray
   ```

### Медленное соединение

1. Попробуйте другой протокол (VLess вместо VMess или наоборот)
2. Проверьте нагрузку на сервер
3. Попробуйте изменить режим прокси (PAC vs Global)

### Конфигурация не импортируется

1. Убедитесь, что скопирована вся ссылка целиком
2. Проверьте, что ссылка начинается с `vmess://` или `vless://`
3. Попробуйте импортировать через QR код
4. Используйте ручную настройку

---

## Рекомендации

1. **Используйте VLess** для лучшей производительности (более современный протокол)
2. **Режим PAC** экономит трафик (только определённые сайты через VPN)
3. **Global режим** направляет весь трафик через VPN
4. Регулярно обновляйте клиентские приложения
5. Храните UUID в безопасном месте
