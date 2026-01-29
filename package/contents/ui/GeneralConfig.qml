import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

Item {
    id: configRoot

    // Propojení vlastností s konfigurací
    property alias cfg_urlJanuary: urlJan.text
    property alias cfg_urlFebruary: urlFeb.text
    property alias cfg_urlMarch: urlMar.text
    property alias cfg_urlApril: urlApr.text
    property alias cfg_urlMay: urlMay.text
    property alias cfg_urlJune: urlJun.text
    property alias cfg_urlJuly: urlJul.text
    property alias cfg_urlAugust: urlAug.text
    property alias cfg_urlSeptember: urlSep.text
    property alias cfg_urlOctober: urlOct.text
    property alias cfg_urlNovember: urlNov.text
    property alias cfg_urlDecember: urlDec.text

    property alias cfg_calendarHeight: heightSpin.value

    Kirigami.FormLayout {
        anchors.left: parent.left
        anchors.right: parent.right

        Kirigami.Separator {
            Kirigami.FormData.label: "Nastavení obrázků"
        }

        TextField {
            id: urlJan
            Kirigami.FormData.label: "Leden:"
        }
        TextField {
            id: urlFeb
            Kirigami.FormData.label: "Únor:"
        }
        TextField {
            id: urlMar
            Kirigami.FormData.label: "Březen:"
        }
        TextField {
            id: urlApr
            Kirigami.FormData.label: "Duben:"
        }
        TextField {
            id: urlMay
            Kirigami.FormData.label: "Květen:"
        }
        TextField {
            id: urlJun
            Kirigami.FormData.label: "Červen:"
        }
        TextField {
            id: urlJul
            Kirigami.FormData.label: "Červenec:"
        }
        TextField {
            id: urlAug
            Kirigami.FormData.label: "Srpen:"
        }
        TextField {
            id: urlSep
            Kirigami.FormData.label: "Září:"
        }
        TextField {
            id: urlOct
            Kirigami.FormData.label: "Říjen:"
        }
        TextField {
            id: urlNov
            Kirigami.FormData.label: "Listopad:"
        }
        TextField {
            id: urlDec
            Kirigami.FormData.label: "Prosinec:"
        }

        Kirigami.Separator {
            Kirigami.FormData.label: "Vzhled"
        }

        SpinBox {
            id: heightSpin
            Kirigami.FormData.label: "Výška kalendáře (px):"
            from: 50
            to: 500
            stepSize: 10
        }
    }
}
