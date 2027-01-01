#include "ThemeManager.hpp"
#include <QFile>
#include <QJsonDocument>
#include <QVariantMap>
#include <QJsonObject>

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

    QJsonObject object = doc.object();
    QVariantMap dict = object.toVariantMap();
    QVariantMap rawTheme = dict["theme"].toMap();
    QVariantMap dict = doc.toVariant();

}
