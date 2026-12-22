#include "LoginAuthentication.hpp"

void LoginAuthentication::login(QString email, QString password)
{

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
