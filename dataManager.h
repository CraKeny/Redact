#ifndef DATAMANAGER_H
#define DATAMANAGER_H

#include <QObject>
#include <QJsonArray>
#include <QJsonObject>
#include <QString>

class dataManager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool isDirty READ isDirty NOTIFY dirtyChanged)
    Q_PROPERTY(int size READ getSize NOTIFY sizeChanged)
    Q_PROPERTY(QJsonArray cards READ getCards NOTIFY cardsChanged)

public:
    explicit dataManager(QObject *parent = nullptr);

    Q_INVOKABLE bool save();
    Q_INVOKABLE bool load();
    Q_INVOKABLE void sort(int tag);

    Q_INVOKABLE void deleteCard(int index);
    Q_INVOKABLE void appendCard(const QString title, const QString content,
                                const QString start, const QString deadline, int priority);
    Q_INVOKABLE void updateCard(int index, const QString title, const QString content,
                                const QString start, const QString deadline, int priority);
    Q_INVOKABLE bool saveTheme(const QString base, const QString base2, const QString bright, const QString mid1, const QString mid2);
    Q_INVOKABLE QVariantMap loadTheme();

    QJsonArray getCards() const { return cards; }
    int getSize() const { return size; }
    bool isDirty() const { return m_isDirty; }

signals:
    void sizeChanged();
    void cardsChanged();
    void dataLoaded();
    void dataSaved();
    void errorOccurred(const QString &errorMessage);
    void dirtyChanged();

private:
    QJsonArray cards;
    int size = 0;
    QString path = "cards.json";
    QString theme_path = "theme.json";
    bool m_isDirty = false;

    void setDirty(bool dirty);
};

#endif // DATAMANAGER_H