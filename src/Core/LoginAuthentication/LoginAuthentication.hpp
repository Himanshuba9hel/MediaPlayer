#include <QObject>
#include <QNetworkAccessManager> // Network
#include <QNetworkReply>

class LoginAuthentication: public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool loading READ loading WRITE setLoading NOTIFY loadingChanged)
public:
    Q_INVOKABLE void login(QString email, QString password); // to send it to the server
    // callable Inside QML
    bool loading();
    void setLoading(bool value);

private:
    bool m_loading = false;
    QNetworkAccessManager manager;

signals:
    void loadingChanged();
};