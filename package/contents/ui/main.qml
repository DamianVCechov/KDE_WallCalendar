import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root

    Plasmoid.backgroundHints: Plasmoid.NoBackground
    preferredRepresentation: fullRepresentation

    property color textColor: Kirigami.Theme.textColor

    function getMonthData(monthOffset) {
        var today = new Date();
        var targetDate = new Date(today.getFullYear(), today.getMonth() + monthOffset, 1);
        var year = targetDate.getFullYear();
        var month = targetDate.getMonth();

        var monthName = Qt.locale().standaloneMonthName(month, Locale.LongFormat);
        monthName = monthName.charAt(0).toUpperCase() + monthName.slice(1);

        var daysInMonth = new Date(year, month + 1, 0).getDate();
        var daysList = [];

        for (var d = 1; d <= daysInMonth; d++) {
            var dateObj = new Date(year, month, d);
            var isToday = (d === today.getDate() && month === today.getMonth() && year === today.getFullYear());
            daysList.push({
                "dayNumber": d,
                "date": dateObj,
                "isToday": isToday
            });
        }
        return {
            "label": monthName,
            "year": year,
            "days": daysList
        };
    }

    fullRepresentation: Item {
        Layout.preferredWidth: 600
        Layout.preferredHeight: 400
        Layout.fillWidth: true
        Layout.fillHeight: true

        ColumnLayout {
            anchors.fill: parent
            spacing: 0

            // --- 1. OBRÁZEK ---
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true

                // Pokud ještě není načtený, použijeme defaultní 6 (aktuální měsíc)
                property int currentIndex: (calendarSwipe) ? calendarSwipe.currentIndex : 6

                property string imgUrl: {
                    var monthOffset = currentIndex - 6;
                    var today = new Date();
                    // Zjistíme datum, na které se díváme
                    var targetDate = new Date(today.getFullYear(), today.getMonth() + monthOffset, 1);
                    var monthIndex = targetDate.getMonth(); // 0 = Leden, 11 = Prosinec

                    // Vybereme správnou konfiguraci
                    // Musí přesně odpovídat názvům v main.xml
                    switch (monthIndex) {
                    case 0:
                        return Plasmoid.configuration.urlJanuary;
                    case 1:
                        return Plasmoid.configuration.urlFebruary;
                    case 2:
                        return Plasmoid.configuration.urlMarch;
                    case 3:
                        return Plasmoid.configuration.urlApril;
                    case 4:
                        return Plasmoid.configuration.urlMay;
                    case 5:
                        return Plasmoid.configuration.urlJune;
                    case 6:
                        return Plasmoid.configuration.urlJuly;
                    case 7:
                        return Plasmoid.configuration.urlAugust;
                    case 8:
                        return Plasmoid.configuration.urlSeptember;
                    case 9:
                        return Plasmoid.configuration.urlOctober;
                    case 10:
                        return Plasmoid.configuration.urlNovember;
                    case 11:
                        return Plasmoid.configuration.urlDecember;
                    default:
                        return "";
                    }
                }

                Image {
                    anchors.fill: parent
                    source: parent.imgUrl
                    fillMode: Image.PreserveAspectCrop
                    visible: status === Image.Ready
                }

                Text {
                    anchors.centerIn: parent
                    text: parent.imgUrl === "" ? "V nastavení zadejte URL pro tento měsíc" : "Obrázek se načítá..."
                    visible: parent.children[0].status !== Image.Ready
                    color: root.textColor
                }
            }

            // --- 2. KALENDÁŘ ---
            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: Plasmoid.configuration.calendarHeight
                Layout.fillHeight: false

                Rectangle {
                    anchors.fill: parent
                    color: Kirigami.Theme.backgroundColor
                    opacity: 0.9
                }

                SwipeView {
                    id: calendarSwipe // DŮLEŽITÉ
                    anchors.fill: parent
                    anchors.margins: 2
                    orientation: Qt.Vertical
                    currentIndex: 6
                    clip: true

                    Repeater {
                        model: 25
                        CalendarView {
                            property var data: root.getMonthData(index - 6)
                            monthName: data.label
                            yearNumber: data.year
                            daysModel: data.days
                        }
                    }
                }
            }
        }
    }
}
