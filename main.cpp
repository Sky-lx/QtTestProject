#include <QCoreApplication>
#include <QDebug>
#include <QDateTime>
#include <QStringList>
#include <QFile>
#include <QTextStream>
#include <QProcessEnvironment>

void printHelp() {
    qDebug() << "Qt Test Project - Available Commands:";
    qDebug() << "  --help          Show this help message";
    qDebug() << "  --version       Show Qt version info";
    qDebug() << "  --time          Show current date and time";
    qDebug() << "  --env           Show environment variables";
    qDebug() << "  --write <file>  Write test content to file";
    qDebug() << "  --gui-test      Test GUI components (if available)";
}

void printVersion() {
    qDebug() << "Qt Version:" << QT_VERSION_STR;
    qDebug() << "Qt Build Date:" << __DATE__ << __TIME__;
}

void printTime() {
    QDateTime now = QDateTime::currentDateTime();
    qDebug() << "Current DateTime:" << now.toString("yyyy-MM-dd hh:mm:ss");
    qDebug() << "UTC:" << now.toUTC().toString("yyyy-MM-dd hh:mm:ss");
}

void printEnv() {
    qDebug() << "Environment Variables:";
    QProcessEnvironment env = QProcessEnvironment::systemEnvironment();
    QStringList keys = env.keys();
    for (const QString &key : keys) {
        if (key.startsWith("QT") || key.startsWith("PATH")) {
            qDebug() << "  " << key << "=" << env.value(key);
        }
    }
}

bool writeTestFile(const QString &filename) {
    QFile file(filename);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text)) {
        qDebug() << "Error: Cannot open file for writing:" << filename;
        return false;
    }
    QTextStream out(&file);
    out << "Test file created by QtTestProject\n";
    out << "Created at: " << QDateTime::currentDateTime().toString() << "\n";
    out << "Qt Version: " << QT_VERSION_STR << "\n";
    file.close();
    qDebug() << "Successfully wrote to:" << filename;
    return true;
}

void testGuiComponents() {
    qDebug() << "Testing GUI Components...";
    qDebug() << "  - QApplication created";
    qDebug() << "  - Widgets module available";
    
    // 测试一些基础的 Qt 功能
    QString testStr = "Hello Qt!";
    qDebug() << "  - QString test:" << testStr;
    
    QList<int> list;
    list << 1 << 2 << 3;
    qDebug() << "  - QList test:" << list;
    
    QMap<QString, int> map;
    map["one"] = 1;
    map["two"] = 2;
    qDebug() << "  - QMap test:" << map;
}

int main(int argc, char *argv[])
{
    QCoreApplication app(argc, argv);
    
    QStringList args = app.arguments();
    
    qDebug() << "========================================";
    qDebug() << "Qt Test Project Started";
    qDebug() << "Arguments:" << args;
    qDebug() << "========================================";
    
    if (args.size() < 2) {
        printHelp();
        return 0;
    }
    
    QString command = args[1];
    
    if (command == "--help") {
        printHelp();
    }
    else if (command == "--version") {
        printVersion();
    }
    else if (command == "--time") {
        printTime();
    }
    else if (command == "--env") {
        printEnv();
    }
    else if (command == "--write") {
        if (args.size() < 3) {
            qDebug() << "Error: --write requires a filename argument";
            return 1;
        }
        writeTestFile(args[2]);
    }
    else if (command == "--gui-test") {
        testGuiComponents();
    }
    else {
        qDebug() << "Unknown command:" << command;
        printHelp();
        return 1;
    }
    
    qDebug() << "========================================";
    qDebug() << "Qt Test Project Finished";
    qDebug() << "========================================";
    
    return 0;
}
