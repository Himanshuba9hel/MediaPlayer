#include <QObject>

class ThemeManager: public QObject
{
    Q_OBJECT
public:
    static ThemeManager* getThemeInstance();
    void loadTheme();
private:
    ThemeManager(QObject* parent = nullptr);
};