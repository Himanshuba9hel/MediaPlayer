#include "ThemeManager.hpp"
#include <QFile>
#include <QJsonDocument>
#include <QVariantMap>

ThemeManager* ThemeManager::getThemeInstance()
{
    ThemeManager* instance = new ThemeManager;
    return instance;
}

void ThemeManager::loadTheme()
{
    QFile file(":/defaultTheme.json");
    if(!file.open(QIODevice::ReadOnly))
    {
        qWarning("Not able to load Json Theme File");
    }

    QJsonDocument doc = QJsonDocument::fromJson(file.readAll());
    QVariantMap dict = doc.toVariant();
}
