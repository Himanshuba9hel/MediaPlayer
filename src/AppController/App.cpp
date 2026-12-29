#include "App.hpp"

App::App(QObject *parent)
{

}

void App::login(QString email, QString password)
{
    loginAuthentication.login(email, password);
}
