#pragma once
#include <QObject>
#include <QJsonArray>
#include <QJsonObject>
using json = nlohmann::json;


class fileIO: public QObject{
    Q_OBJECT
    Q_PROPERTY(QJsonArray cards READ cards NOTIFY cardsChanged)

public:
    explicit fileIO(QObject *parent = nullptr);

    Q_INVOKABLE bool addCard(const QString& title,
                             const QString& content,
                             const QString& start,
                             const QString& deadline,
                             int priority);

    Q_INVOKABLE bool deleteCard(int index);
    Q_INVOKABLE void update();

public slots:
    json loadData();
    void saveData();

signals:
    void cardsChanged();

private:
    json data_arr = json::array();
    QString dataFilePath;

    bool readFromFile();
    bool writeToFile();
};