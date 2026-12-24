#include "LoginAuthentication.hpp"

LoginAuthentication::LoginAuthentication(QObject *parent)
{

}

void LoginAuthentication::login(QString email, QString password)
{
    setLoading(true);
    QUrl url("http://127.0.0.1:8000/login");
    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");

    QJsonObject payload;
    payload["email"] = email;
    payload["password"] = password;

    QJsonDocument doc(payload);

    QNetworkReply* reply = manager.post(request, doc.toJson());

    connect(reply, &QNetworkReply::finished, this, [this, reply](){
        setLoading(false);
        if(reply->error() == QNetworkReply::NoError)
        {
            auto json = QJsonDocument::fromJson(reply->readAll()).object();
            m_token = json["token"].toString();
            if(rememberStatus)
            {
                storeToken();
            }
            else
            {
                clearToken();
            }

            qInfo()<<m_token;
            emit loginSuccessful();
        }
        else {
            emit loginFailed();
        }
        reply->deleteLater();
    });
}

void LoginAuthentication::fetchProfile()
{
    setLoading(true);
    QUrl url("http://127.0.0.1:8000/profile");
    QNetworkRequest request(url);
    request.setRawHeader("Authorization", "Bearer "+m_token.toUtf8());

    QNetworkReply* reply = manager.get(request);

    connect(reply, &QNetworkReply::finished, this, [this, reply](){
        setLoading(false);
        if(reply->error() == QNetworkReply::NoError)
        {
            auto json = QJsonDocument::fromJson(reply->readAll()).object();
            QString user = json["user"].toString();
            QString email = json["email"].toString();
            emit fetchProfileSuccessful(user, email);
            qInfo()<<m_token;
        }
        else {
            const int statusCode = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
            if(statusCode == 401 || statusCode == 403)
            {
                m_token.clear();
                clearToken();
            }
            emit fetchProfileFailed();
        }
        reply->deleteLater();
    });
}

void LoginAuthentication::tryAutoLogin()
{
    m_token = getToken();
    if(!m_token.isEmpty())
    {
        fetchProfile();
    }
}

bool LoginAuthentication::loading()
{
    return m_loading;
}

void LoginAuthentication::setLoading(bool value)
{
    if(m_loading != value)
    {
        m_loading = value;
        emit loadingChanged();
    }
}

bool LoginAuthentication::remember()
{
    return rememberStatus;
}

void LoginAuthentication::setRemember(bool value)
{
    if(rememberStatus != value){
        rememberStatus = value;
        emit rememberChanged();
    }
}

QSettings LoginAuthentication::createSettings() const
{
    // Uses QCoreApplication organizationName/applicationName set in main.cpp:
    // - Windows: Registry (HKCU\Software\<Org>\<App>)
    // - Linux:   ~/.config/<Org>/<App>.conf
    return QSettings();
}

void LoginAuthentication::storeToken()
{
    // QSettings is a lightweight feature, so we can initialise
    // it individually. And it run for 'Remember Me' button
    // which is used rarely as compare to other feature

    QSettings token;
    QSettings settings = createSettings();
    settings.setValue(QStringLiteral("auth/token"), m_token);
    settings.sync();
}

void LoginAuthentication::clearToken()
{
    QSettings settings = createSettings();
    settings.remove(QStringLiteral("auth/token"));
    settings.sync();
}

QString LoginAuthentication::getToken()
{
    QSettings settings = createSettings();
    return settings.value(QStringLiteral("auth/token"), QString()).toString();
}
