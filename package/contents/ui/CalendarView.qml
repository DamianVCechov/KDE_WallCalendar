import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import org.kde.kirigami as Kirigami

Item {
    id: calendarViewRoot

    property string monthName
    property int yearNumber
    property var daysModel: []

    // ochrana proti dělení nulou
    property int daysCount: (daysModel && daysModel.length > 0) ? daysModel.length : 1

    function isCzechHoliday(dateObj) {
        if (!dateObj)
            return false;
        var d = dateObj.getDate();
        var m = dateObj.getMonth() + 1; // getMonth() vrací 0-11, my chceme 1-12
        var y = dateObj.getFullYear();

        // A) Pevné svátky
        // 1.1., 1.5., 8.5., 5.7., 6.7., 28.9., 28.10., 17.11., 24.12., 25.12., 26.12.
        var dateKey = d + "." + m;
        var fixedHolidays = ["1.1", "1.5", "8.5", "5.7", "6.7", "28.9", "28.10", "17.11", "24.12", "25.12", "26.12"];

        if (fixedHolidays.indexOf(dateKey) !== -1)
            return true;

        // B) Pohyblivé svátky (Velikonoce)
        // standardní algoritmus pro výpočet Velikonoc
        var a = y % 19;
        var b = Math.floor(y / 100);
        var c = y % 100;
        var d_calc = Math.floor(b / 4);
        var e = b % 4;
        var f = Math.floor((b + 8) / 25);
        var g = Math.floor((b - f + 1) / 3);
        var h = (19 * a + b - d_calc - g + 15) % 30;
        var i = Math.floor(c / 4);
        var k = c % 4;
        var l = (32 + 2 * e + 2 * i - h - k) % 7;
        var m_calc = Math.floor((a + 11 * h + 22 * l) / 451);
        var monthEaster = Math.floor((h + l - 7 * m_calc + 114) / 31);
        var dayEaster = ((h + l - 7 * m_calc + 114) % 31) + 1;

        // Velikonoční neděle
        // Poznámka: v JS je měsíc 0-11, proto 'monthEaster - 1'
        var easterSunday = new Date(y, monthEaster - 1, dayEaster);

        // Velký pátek (-2 dny od neděle)
        var goodFriday = new Date(easterSunday.getTime());
        goodFriday.setDate(easterSunday.getDate() - 2);

        // Velikonoční pondělí (+1 den od neděle)
        var easterMonday = new Date(easterSunday.getTime());
        easterMonday.setDate(easterSunday.getDate() + 1);

        // Porovnání s aktuálním datem
        if (d === goodFriday.getDate() && m === (goodFriday.getMonth() + 1))
            return true;
        if (d === easterMonday.getDate() && m === (easterMonday.getMonth() + 1))
            return true;

        return false;
    }

    // --- VZHLED ---
    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Nadpis: Měsíc Rok
        Text {
            text: monthName + " " + yearNumber
            font.bold: true
            font.pixelSize: Math.max(10, calendarViewRoot.height * 0.1) // Dynamická velikost
            color: Kirigami.Theme.textColor
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredHeight: calendarViewRoot.height * 0.20
            verticalAlignment: Text.AlignVCenter
        }

        // Mřížka dní
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Row {
                anchors.fill: parent

                Repeater {
                    model: calendarViewRoot.daysModel

                    Item {
                        // Rozpočítání šířky na přesný počet dní
                        width: parent.width / calendarViewRoot.daysCount
                        height: parent.height

                        property var dateObj: modelData.date
                        property int dayOfWeek: dateObj.getDay() // 0 = Neděle
                        property bool isToday: modelData.isToday

                        // Detekce víkendu (Sobota=6, Neděle=0)
                        property bool isWeekend: (dayOfWeek === 0 || dayOfWeek === 6)

                        // Detekce svátku
                        property bool isHoliday: isCzechHoliday(dateObj)

                        property color dayColor: {
                            if (isHoliday || isWeekend)
                                return "red";
                            return Kirigami.Theme.textColor;
                        }

                        Column {
                            anchors.centerIn: parent
                            width: parent.width
                            spacing: 0

                            // Název dne (Po, Út...)
                            Text {
                                width: parent.width
                                text: Qt.locale("cs_CZ").dayName(dayOfWeek, Locale.ShortFormat).substring(0, 2)
                                color: dayColor
                                horizontalAlignment: Text.AlignHCenter
                                font.pixelSize: calendarViewRoot.height * 0.2
                                font.bold: true
                                opacity: 0.7
                            }

                            // Číslo dne (1, 2...)
                            Item {
                                width: parent.width
                                height: calendarViewRoot.height * 0.4

                                // Kroužek pro dnešní den
                                Rectangle {
                                    anchors.centerIn: parent
                                    width: Math.min(parent.width, parent.height) * 1.1
                                    height: width
                                    radius: width / 2
                                    color: "transparent"
                                    border.color: Kirigami.Theme.highlightColor
                                    border.width: 1
                                    visible: isToday
                                }

                                Text {
                                    anchors.fill: parent
                                    text: modelData.dayNumber
                                    color: dayColor
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                    font.pixelSize: parent.height * 0.8
                                    font.bold: isToday
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
