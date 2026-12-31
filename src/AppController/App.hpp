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

    bool remember();
    Q_INVOKABLE void login(QString email, QString password); // to send it to the server
    Q_INVOKABLE void setRemember(bool value);
    Q_INVOKABLE void tryAutoLogin();

signals:
    void rememberChanged();
    void loginSuccessful();
    void fetchProfileSuccessful(const QString &user, const QString &email);

private:
    LoginAuthentication loginAuthenticate;

};

#endif // APP_H
