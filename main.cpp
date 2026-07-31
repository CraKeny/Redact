#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <fileIO.h>


int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    fileIO dataManager;
    engine.rootContext()->setContextProperty("dataManager", &dataManager);

    engine.loadFromModule("redact_v_0", "Main");

    return QGuiApplication::exec();
}