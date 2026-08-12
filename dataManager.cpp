#include "dataManager.h"
#include <QFile>
#include <QJsonDocument>
#include <QJsonArray>
#include <QDebug>
#include <QString>
#include <QDateTime>
#include <algorithm>
#include <string>
#include <chrono>


dataManager::dataManager(QObject *parent) : QObject(parent) {
    cards = QJsonArray();
    size = 0;
    m_isDirty = false;
    load();
}

void dataManager::setDirty(bool dirty) {
    if (m_isDirty != dirty) {
        m_isDirty = dirty;
        emit dirtyChanged();
    }
}

void dataManager::deleteCard(int index) {
    if(index >= 0 && index < size) {
        qDebug() << "Удаление карточки с индексом:" << index;

        QJsonArray newCards;
        for(int i = 0; i < cards.size(); ++i) {
            if(i != index) {
                newCards.append(cards[i]);
            }
        }
        cards = newCards;
        size = cards.size();

        qDebug() << "Карточка удалена. Осталось карточек:" << size;

        emit cardsChanged();
        emit sizeChanged();
        setDirty(true);
    } else {
        qWarning() << "Ошибка удаления карточки: неверный индекс" << index;
    }
}

void dataManager::appendCard(const QString title, const QString content,
                             const QString start, const QString deadline, int priority) {

    QJsonObject card;
    card["title"] = title;
    card["content"] = content;
    card["start"] = start;
    card["deadline"] = deadline;
    card["priority"] = priority;

    cards.append(card);
    size = cards.size();

    qDebug() << "Карточка добавлена. Всего карточек:" << size;

    emit cardsChanged();
    emit sizeChanged();
    setDirty(true);
}

void dataManager::updateCard(int index, const QString title, const QString content, const QString start, const QString deadline, int priority) {
    if(index >= 0 && index < size) {
        QJsonObject card;
        card["title"] = title;
        card["content"] = content;
        card["start"] = start;
        card["deadline"] = deadline;
        card["priority"] = priority;

        cards[index] = card;

        qDebug() << "Карточка обновлена";

        emit cardsChanged();
        setDirty(true);
    } else {
        qWarning() << "Ошибка обновления карточки: неверный индекс" << index;
    }
}

bool dataManager::saveTheme(const QString base, const QString base2, const QString bright, const QString mid1, const QString mid2){
    QFile file(theme_path);

    if (!file.open(QIODevice::WriteOnly | QIODevice::Text)) {
        QString error = "Не удалось открыть файл для записи: " + theme_path;
        qWarning() << error;
        emit errorOccurred(error);
        return false;
    }

    QJsonObject themeObject;
    themeObject["base"] = base;
    themeObject["base_2"] = base2;
    themeObject["bright"] = bright;
    themeObject["mid_1"] = mid1;
    themeObject["mid_2"] = mid2;

    QJsonDocument doc(themeObject);

    QByteArray jsonData = doc.toJson(QJsonDocument::Indented);

    qint64 bytesWritten = file.write(jsonData);
    file.close();

    if (bytesWritten > 0) {
        qDebug() << "Данные сохранены успешно. Записано байт:" << bytesWritten;
        return true;
    } else {
        qWarning() << "Ошибка записи в файл!";
        return false;
    }
}

QVariantMap dataManager::loadTheme(){
    QFile file(theme_path);
    QVariantMap result;

    if (!file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        qDebug() << "Файл не найден, создаем пустой массив";
        return result;
    }

    QByteArray jsonData = file.readAll();
    file.close();

    QJsonDocument doc = QJsonDocument::fromJson(jsonData);

    if (doc.isNull()) {
        QString error = "Ошибка парсинга JSON";
        qWarning() << error;
        qWarning() << "Некорректный JSON:" << jsonData;
        emit errorOccurred(error);
        return result;
    }

    QJsonObject theme = doc.object();

    result["base"] = theme["base"].toString();
    result["base_2"] = theme["base_2"].toString();
    result["bright"] = theme["bright"].toString();
    result["mid_1"] = theme["mid_1"].toString();
    result["mid_2"] = theme["mid_2"].toString();

    return result;
}

bool dataManager::save() {
    QFile file(path);

    if (!file.open(QIODevice::WriteOnly | QIODevice::Text)) {
        QString error = "Не удалось открыть файл для записи: " + path;
        qWarning() << error;
        emit errorOccurred(error);
        return false;
    }

    QJsonDocument doc(cards);
    QByteArray jsonData = doc.toJson(QJsonDocument::Indented);

    qint64 bytesWritten = file.write(jsonData);
    file.close();

    if (bytesWritten > 0) {
        qDebug() << "Данные сохранены успешно. Записано байт:" << bytesWritten;
        setDirty(false);
        emit dataSaved();
        return true;
    } else {
        qWarning() << "Ошибка записи в файл!";
        return false;
    }
}

bool dataManager::load() {
    QFile file(path);

    if (!file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        qDebug() << "Файл не найден, создаем пустой массив";
        cards = QJsonArray();
        size = 0;
        setDirty(false);
        emit cardsChanged();
        emit sizeChanged();
        return true;
    }

    QByteArray jsonData = file.readAll();
    file.close();

    QJsonDocument doc = QJsonDocument::fromJson(jsonData);

    if (doc.isNull()) {
        QString error = "Ошибка парсинга JSON";
        qWarning() << error;
        qWarning() << "Некорректный JSON:" << jsonData;
        emit errorOccurred(error);
        return false;
    }

    if (doc.isArray()) {
        cards = doc.array();
        size = cards.size();

        qDebug() << "Загружено карточек:" << size;

        if (size > 0) {
            qDebug() << "Первая карточка:" << cards[0].toObject();
        }

        setDirty(false);
        emit cardsChanged();
        emit sizeChanged();
        emit dataLoaded();
        return true;
    } else {
        QString error = "JSON не является массивом";
        qWarning() << error;
        emit errorOccurred(error);
        return false;
    }
}

void dataManager::sort(int tag) {
    QVariantList tmp = cards.toVariantList();

    if (tag == 0){
        std::sort(tmp.begin(), tmp.end(), [](const QVariant& first, const QVariant& second) {
            QJsonObject obj1 = first.toJsonObject();
            QJsonObject obj2 = second.toJsonObject();
            return obj1["priority"].toInt() > obj2["priority"].toInt();
        });
    }else if (tag == 1){
        std::sort(tmp.begin(), tmp.end(), [](const QVariant& first, const QVariant& second) {
            QJsonObject obj1 = first.toJsonObject();
            QJsonObject obj2 = second.toJsonObject();
            return obj1["priority"].toInt() < obj2["priority"].toInt();
        });
    }else if (tag == 2) {
        std::sort(tmp.begin(), tmp.end(), [](const QVariant& first, const QVariant& second) {
            QJsonObject obj1 = first.toJsonObject();
            QJsonObject obj2 = second.toJsonObject();

            QDateTime date1 = QDateTime::fromString(obj1["start"].toString(), "dd.MM.yyyy");
            QDateTime date2 = QDateTime::fromString(obj2["start"].toString(), "dd.MM.yyyy");

            return date1 < date2;
        });
    } else if (tag == 3) {
        std::sort(tmp.begin(), tmp.end(), [](const QVariant& first, const QVariant& second) {
            QJsonObject obj1 = first.toJsonObject();
            QJsonObject obj2 = second.toJsonObject();

            QDateTime date1 = QDateTime::fromString(obj1["deadline"].toString(), "dd.MM.yyyy");
            QDateTime date2 = QDateTime::fromString(obj2["deadline"].toString(), "dd.MM.yyyy");

            return date1 < date2;
        });
    }

    cards = QJsonArray::fromVariantList(tmp);
    save();
    load();
}