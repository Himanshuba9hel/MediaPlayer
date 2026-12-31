#include "App.hpp"

App::App(QObject *parent)
{
    connect(&loginAuthenticate, &LoginAuthentication::rememberChanged,  this, &App::rememberChanged);
    connect(&loginAuthenticate, &LoginAuthentication::loginSuccessful,  this, &App::loginSuccessful);
    connect(&loginAuthenticate, &LoginAuthentication::fetchProfileSuccessful, this, &App::fetchProfileSuccessful);
}

void App::login(QString email, QString password)
{
    loginAuthenticate.login(email, password);
}

bool App::remember()
{
    return loginAuthenticate.remember();
}

void App::setRemember(bool value)
{
    loginAuthenticate.setRemember(value);
}

void App::tryAutoLogin()
{
    loginAuthenticate.tryAutoLogin();
}
