#include "fileIO.h"
#include <QFile>
#include <QJsonDocument>
#include <QJsonArray>
#include <QDebug>


fileIO::fileIO(QObject *parent): QObject(parent){
    m_dataFilePath = "cards_data.json";
    loadData();
}

QJsonArray fileIO::cards() const {
    return m_cards;
}

bool fileIO::addCard(const QString& title,
                          const QString& content,
                          const QString& start,
                          const QString& deadline,
                          int priority){
    QJsonObject card;
    card["title"] = title;
    card["content"] = content;
    card["start"] = start;
    card["deadline"] = deadline;
    card["priority"] = priority;
    card["createdAt"] = QDateTime::currentDateTime().toString(Qt::ISODate);

    m_cards.append(card);
    saveData();
    emit cardsChanged();

    qDebug() << "Карточка добавлена:" << title;
    return true;
}

bool fileIO::updateCard(int index, const QJsonObject& card) {
    if (index < 0 || index >= m_cards.size()) {
        qWarning() << "Индекс вне диапазона:" << index;
        return false;
    }

    m_cards[index] = card;
    saveData();
    emit cardsChanged();
    return true;
}

bool fileIO::deleteCard(int index) {
    if (index < 0 || index >= m_cards.size()) {
        qWarning() << "Индекс вне диапазона:" << index;
        return false;
    }

    m_cards.removeAt(index);
    saveData();
    emit cardsChanged();
    return true;
}

void fileIO::loadData() {
    if (!readFromFile()) {
        qWarning() << "Не удалось загрузить данные, создаём пустую базу";
        m_cards = QJsonArray();
    }
}

void fileIO::saveData() {
    if (!writeToFile()) {
        emit errorOccurred("Ошибка сохранения данных!");
    }
}

bool fileIO::readFromFile() {
    QFile file(m_dataFilePath);
    if (!file.exists()) {
        qWarning() << "Файл не существует:" << m_dataFilePath;
        return false;
    }

    if (!file.open(QIODevice::ReadOnly)) {
        qWarning() << "Не удалось открыть файл:" << m_dataFilePath;
        return false;
    }

    QByteArray data = file.readAll();
    file.close();

    QJsonParseError error;
    QJsonDocument doc = QJsonDocument::fromJson(data, &error);

    if (error.error != QJsonParseError::NoError) {
        qWarning() << "Ошибка парсинга JSON:" << error.errorString();
        return false;
    }

    if (!doc.isArray()) {
        qWarning() << "Данные не являются массивом";
        return false;
    }

    m_cards = doc.array();
    return true;
}

bool fileIO::writeToFile() {
    QFile file(m_dataFilePath);

    if (!file.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
        qWarning() << "Не удалось открыть файл для записи:" << m_dataFilePath;
        return false;
    }

    QJsonDocument doc(m_cards);
    QByteArray data = doc.toJson(QJsonDocument::Indented);

    file.write(data);
    file.close();

    return true;
}