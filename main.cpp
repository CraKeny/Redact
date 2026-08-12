#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QIcon>
#include <dataManager.h>


int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setOrganizationName("RedusCOMP");
    app.setOrganizationDomain("redus.com");
    app.setApplicationName("RedAct");
    app.setApplicationVersion("0.1.26");

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    dataManager manager;
    engine.rootContext()->setContextProperty("manager", &manager);

    engine.loadFromModule("redact_v_0", "Main");

    QObject::connect(&app, &QGuiApplication::aboutToQuit, [&]() {
        if (manager.save()) {
            qDebug() << "Данные успешно сохранены при закрытии";
        } else {
            qWarning() << "Не удалось сохранить данные при закрытии!";
        }
    });

    return QGuiApplication::exec();
}