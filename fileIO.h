#pragma once
#include <QObject>
#include <QJsonArray>
#include <QJsonObject>


class fileIO: public QObject{
    Q_OBJECT
    Q_PROPERTY(QJsonArray cards READ cards NOTIFY cardsChanged)

public:
    explicit fileIO(QObject *parent = nullptr);

    QJsonArray cards() const;

    Q_INVOKABLE bool updateCard(int index, const QJsonObject& card);
    Q_INVOKABLE bool deleteCard(int index);
    Q_INVOKABLE bool addCard(const QString& title,
                             const QString& content,
                             const QString& start,
                             const QString& deadline,
                             int priority);

public slots:
    void loadData();
    void saveData();

signals:
    void cardsChanged();
    void errorOccurred(const QString& message);

private:
    QJsonArray m_cards;
    QString m_dataFilePath;

    bool readFromFile();
    bool writeToFile();
};

