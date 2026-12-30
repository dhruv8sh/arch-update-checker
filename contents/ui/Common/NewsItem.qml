pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import org.kde.plasma.extras as PlasmaExtras
import org.kde.kirigami as Kirigami
import org.kde.ksvg as KSvg

PlasmaExtras.ExpandableListItem {
    id: newsItem
    required index
    required property string link
    required property string desc
    property bool showSeparator: false
    icon: "news-subscribe"

    KSvg.SvgItem {
        id: separatorLine
        anchors {
            horizontalCenter: parent.horizontalCenter
            top: parent.top
        }
        imagePath: "widgets/line"
        elementId: "horizontal-line"
        width: parent.width - Kirigami.Units.gridUnit
        visible: newsItem.showSeparator
    }
    contextualActions: [
        QQC2.Action {
            text: i18n("Go to page")
            icon.name: "link"
            onTriggered: Qt.openUrlExternally(newsItem.link)
        }
    ]
    customExpandedViewContent: QQC2.Label {
        text: newsItem.desc
        wrapMode: Text.WordWrap
        onLinkActivated: link => Qt.openUrlExternally(link)
    }
}
