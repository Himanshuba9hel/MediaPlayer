#ifndef APP_H
#define APP_H

#include <QObject>
#include "LoginAuthentication.hpp"

class App: public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool remember READ remember WRITE setRemember NOTIFY rememberChanged FINAL)

public:
    App(QObject* parent= nullptr);

    Q_INVOKABLE void login(QString email, QString password); // to send it to the server

signals:
    void rememberChanged();

private:
    LoginAuthentication loginAuthentication;
};

#endif // APP_H
