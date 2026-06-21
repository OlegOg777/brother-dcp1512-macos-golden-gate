# Brother DCP-1512R on macOS 27 Golden Gate

Рабочий способ вернуть USB-печать на Brother DCP-1512R после обновления
до macOS 27 Golden Gate, если стандартный драйвер Brother завершает задания
с ошибкой `Filter failed` или `Сбой фильтра Data`.

Решение проверено на:

- Mac с Apple Silicon;
- macOS 27 Golden Gate beta;
- Brother DCP-1512R, подключенном по USB;
- открытом драйвере CUPS `brlaser`.

> macOS 27 пока является тестовой системой. Способ может потребовать
> повторной настройки после будущих обновлений Apple.

## Быстрая установка

Откройте приложение Terminal и выполните команды по очереди:

```bash
brew tap ws/brlaser
brew trust ws/brlaser
brew install --cask brlaser
```

При запросе `Password:` введите пароль пользователя Mac и нажмите Enter.
Символы пароля в Terminal не отображаются.

Успешная установка заканчивается сообщением:

```text
brlaser was successfully installed!
```

Можно также скачать репозиторий и запустить:

```bash
bash scripts/install-brlaser.sh
```

## Добавление принтера

1. Подключите Brother DCP-1512R непосредственно к Mac по USB.
2. Откройте `Настройки системы` -> `Принтеры и сканеры`.
3. Удалите ранее добавленный Brother, если он использует старый драйвер.
4. Нажмите `Добавить принтер, сканер или факс`.
5. Выберите подключенный Brother.
6. В поле `Использовать` выберите вариант с пометкой `brlaser`, например
   `Brother DCP-1510 series, brlaser`.
7. Нажмите `Добавить` и распечатайте тестовую страницу.

## Если Homebrew не установлен

Установите Homebrew по официальной инструкции:

https://brew.sh/

После установки закройте и снова откройте Terminal, затем повторите команды
из раздела `Быстрая установка`.

## Возможные ошибки

### Refusing to load cask from untrusted tap

Выполните:

```bash
brew trust ws/brlaser
brew install --cask brlaser
```

### Принтер добавлен, но появляется Filter failed

1. Удалите принтер в настройках macOS.
2. Перезагрузите Mac и принтер.
3. Добавьте принтер снова.
4. Проверьте, что в поле `Использовать` выбран именно `brlaser`.

### В списке нет варианта brlaser

Проверьте установку:

```bash
brew list --cask brlaser
```

Затем перезапустите систему печати:

```bash
sudo launchctl kickstart -k system/org.cups.cupsd
```

После этого отключите и снова подключите USB-кабель.

### Полный сброс системы печати

Сброс удалит все добавленные принтеры и незавершенные задания:

1. Откройте `Настройки системы` -> `Принтеры и сканеры`.
2. Нажмите правой кнопкой мыши или Control-кликом по списку принтеров.
3. Выберите `Сбросить систему печати`.
4. Добавьте Brother заново с драйвером `brlaser`.

## Удаление

```bash
brew uninstall --cask brlaser
brew untap ws/brlaser
```

После удаления также удалите принтер из настроек macOS.

## Почему это работает

Brother DCP-1512R относится к семейству DCP-1510. Проект `brlaser`
предоставляет открытый CUPS-драйвер для ряда монохромных лазерных принтеров
Brother, включая DCP-1510 series.

Основной проект:

https://github.com/pdewacht/brlaser

Homebrew-пакет:

https://github.com/ws/homebrew-brlaser

## Поддержка проекта

Если инструкция помогла, поставьте репозиторию звезду. В дальнейшем здесь
появятся дополнительные инструкции для старых USB-принтеров Brother и новые
версии macOS.

## Отказ от ответственности

Это независимый пользовательский проект, не связанный с Apple Inc. или
Brother Industries, Ltd. Команды выполняются пользователем на свой риск.
Перед изменением системы рекомендуется иметь актуальную резервную копию.

## English

An English version is available in [docs/README_EN.md](docs/README_EN.md).

## License

The guide and helper scripts are distributed under the MIT License.

