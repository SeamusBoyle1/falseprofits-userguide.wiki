False Profits is built using the Qt framework (http://qt.io) which provides the main UI components; QtQuick Controls 2, and QtCharts. The primary programming languages used are C++ for the client SDK that provides access to the REST API server, C++ for the core (non-graphical) features, and a combination of C++ and QML for the user interface. 

This document is available online at https://github.com/SeamusBoyle1/falseprofits-userguide/wiki

## Overview

False Profits is a list based application, most of the data displayed in the screens if provided by subclasses of [QAbstractItemModel](http://doc.qt.io/qt-5/qabstractitemmodel.html) and displayed in a QML [ListView](http://doc.qt.io/qt-5/qml-qtquick-listview.html) with custom QtQuick Controls 2 [ItemDelegate](https://doc.qt.io/qt-5/qml-qtquick-controls2-itemdelegate.html).

![Architectural diagram](images/dev-reference/architechtural-diagram.png)

All network access and JSON parsing is performed in C++ using [QNetworkAccessManager](http://doc.qt.io/qt-5/qnetworkaccessmanager.html).