# Xray VPN - VMess & VLess автоматическая установка

Автоматический скрипт установки и настройки Xray VPN сервера с поддержкой протоколов VMess и VLess.

## Возможности

- ✅ Автоматическая установка Xray-core
- ✅ Поддержка протоколов VMess и VLess
- ✅ WebSocket транспорт для обхода блокировок
- ✅ Автоматическая генерация UUID
- ✅ Настройка firewall
- ✅ Systemd сервис для автозапуска
- ✅ Генерация ссылок для быстрого подключения
- ✅ Подробные инструкции для всех платформ

## Быстрый старт

### 1. Подключитесь к серверу

```bash
ssh root@YOUR_SERVER_IP
```

### 2. Скачайте скрипт

```bash
wget https://raw.githubusercontent.com/YOUR-REPO/setup-xray-vpn.sh
chmod +x setup-xray-vpn.sh
```

Или создайте файл вручную и скопируйте содержимое `setup-xray-vpn.sh`

### 3. Запустите установку

```bash
./setup-xray-vpn.sh
```

### 4. Сохраните настройки

После установки скрипт выведет:
- VMess ссылку для подключения
- VLess ссылку для подключения
- Ручные настройки для каждого протокола

Все настройки также сохранятся в `/root/xray-vpn-config.txt`

## Что устанавливается

| Протокол | Порт | Транспорт | Path |
|----------|------|-----------|------|
| VMess | 443 | WebSocket | /vmess |
| VLess | 8443 | WebSocket | /vless |

## Системные требования

- Ubuntu 20.04 / 22.04 / 24.04 (рекомендуется)
- Debian 10 / 11 / 12
- Минимум 512 MB RAM
- 5 GB свободного места
- Открытые порты: 443, 8443

## Документация

- 📖 [Инструкция по установке](INSTALLATION.md) - Детальная инструкция по установке на сервер
- 📱 [Настройка клиентов](CLIENT-SETUP.md) - Настройка клиентских приложений для всех платформ

## Поддерживаемые клиенты

### Android
- v2rayNG ⭐ (рекомендуется)

### iOS
- Shadowrocket (платное)
- Quantumult X (платное)

### Windows
- v2rayN ⭐ (рекомендуется)
- Qv2ray

### macOS
- V2rayU ⭐
- Qv2ray

### Linux
- v2raya (Web UI) ⭐
- Qv2ray

Подробные инструкции по настройке каждого клиента в [CLIENT-SETUP.md](CLIENT-SETUP.md)

## Управление сервером

### Проверка статуса
```bash
systemctl status xray
```

### Просмотр логов
```bash
journalctl -u xray -f
```

### Перезапуск
```bash
systemctl restart xray
```

### Просмотр конфигурации
```bash
cat /usr/local/etc/xray/config.json
```

### Просмотр сохранённых настроек
```bash
cat /root/xray-vpn-config.txt
```

## Изменение конфигурации

Конфигурационный файл находится в `/usr/local/etc/xray/config.json`

После изменений перезапустите сервис:
```bash
systemctl restart xray
```

Проверка конфигурации перед перезапуском:
```bash
/usr/local/bin/xray -test -config /usr/local/etc/xray/config.json
```

## Добавление новых пользователей

Отредактируйте `/usr/local/etc/xray/config.json` и добавьте новый UUID в секцию `clients`:

```json
{
  "clients": [
    {
      "id": "EXISTING-UUID",
      "alterId": 0
    },
    {
      "id": "NEW-UUID",
      "alterId": 0
    }
  ]
}
```

Сгенерировать UUID:
```bash
uuidgen
```

## Обновление Xray

```bash
bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install
systemctl restart xray
```

## Безопасность

### Рекомендации:
1. ✅ Используйте сложные UUID (генерируются автоматически)
2. ✅ Регулярно обновляйте систему
3. ✅ Настройте fail2ban для SSH
4. ✅ Используйте SSH ключи вместо паролей
5. ✅ Мониторьте логи сервера

### Настройка fail2ban (опционально)

```bash
apt install fail2ban -y
systemctl enable fail2ban
systemctl start fail2ban
```

## Troubleshooting

### Сервис не запускается

```bash
# Проверить логи
journalctl -u xray -n 50 --no-pager

# Проверить конфигурацию
/usr/local/bin/xray -test -config /usr/local/etc/xray/config.json
```

### Порты заняты

```bash
# Проверить, что занимает порты
lsof -i :443
lsof -i :8443

# Освободить порт (пример для nginx)
systemctl stop nginx
```

### Не работает подключение

1. Проверьте, что сервер запущен: `systemctl status xray`
2. Проверьте firewall: `ufw status`
3. Проверьте, что порты слушаются: `netstat -tulpn | grep xray`
4. Проверьте логи: `journalctl -u xray -f`

### Медленная скорость

1. Попробуйте другой протокол (VLess обычно быстрее)
2. Проверьте нагрузку на сервер: `htop`
3. Проверьте пропускную способность: `iftop`

## Удаление

```bash
# Остановить сервис
systemctl stop xray
systemctl disable xray

# Удалить Xray
bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ remove

# Удалить конфигурацию
rm -rf /usr/local/etc/xray
rm -f /root/xray-vpn-config.txt
```

## Информация о протоколах

### VMess
- Проверенный временем протокол
- Хорошая совместимость
- AlterId: 0 (современный стандарт)
- Порт: 443

### VLess
- Современный, более производительный протокол
- Меньше накладных расходов
- Рекомендуется для новых установок
- Порт: 8443

### WebSocket
- Обход DPI (Deep Packet Inspection)
- Маскировка под обычный веб-трафик
- Работает через стандартные HTTP/HTTPS порты

## Производительность

Типичная производительность на VPS:
- 1 CPU, 1GB RAM: 50-100 Мбит/с
- 2 CPU, 2GB RAM: 200-300 Мбит/с
- 4 CPU, 4GB RAM: 500+ Мбит/с

## Поддержка и вопросы

### Полезные ресурсы:
- [Официальная документация Xray](https://xtls.github.io/)
- [GitHub Xray-core](https://github.com/XTLS/Xray-core)
- [V2Ray конфигуратор](https://www.v2fly.org/)

## Лицензия

Этот скрипт предоставляется "как есть", без каких-либо гарантий.

## Предупреждение

Используйте VPN в соответствии с законодательством вашей страны. Автор не несёт ответственности за использование скрипта.

---

Made with ❤️ for internet freedom
