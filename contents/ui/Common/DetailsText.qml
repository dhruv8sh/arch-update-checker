pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import org.kde.kquickcontrolsaddons as KQuickControlsAddons
import org.kde.kirigami as Kirigami
import org.kde.plasma.extras as PlasmaExtras
import org.kde.plasma.components as PlasmaComponents

MouseArea {
    id: detailsRoot
    required property var details
    required property string packageName
    required property string toVersion
    acceptedButtons: Qt.RightButton
    height: detailsGrid.height + Kirigami.Units.mediumSpacing
    onPressed: mouse => {
        const item = detailsGrid.childAt(mouse.x, mouse.y);
        if (!item || !item.isContent) {
            return;
        }
        contextMenu.show(this, item.text, mouse.x, mouse.y);
    }
    KQuickControlsAddons.Clipboard {
        id: clipboard
    }
    PlasmaExtras.Menu {
        id: contextMenu
        property string text

        function show(item, text, x, y) {
            contextMenu.text = text
            visualParent = item
            open(x, y)
        }

        PlasmaExtras.MenuItem {
            text: i18n("Copy 'Name - New Version'")
            icon: "edit-copy"
            enabled: contextMenu.text !== ""
            onClicked: clipboard.content = detailsRoot.packageName + " - " + detailsRoot.toVersion
        }
    }
    ColumnLayout {
        id: detailsGrid
        width: parent.width
        spacing: Kirigami.Units.smallSpacing / 4
        Repeater {
            id: repeater
            model: detailsRoot.details
            RowLayout {
                id: detailRow
                required property string modelData
                readonly property int separatorIndex: modelData.indexOf(':')
                visible: separatorIndex !== -1
                Layout.fillWidth: true
                PlasmaComponents.Label {
                    font: Kirigami.Theme.smallFont
                    text: detailRow.separatorIndex !== -1 ? detailRow.modelData.slice(0, detailRow.separatorIndex + 1) : ""
                    textFormat: Text.PlainText
                    Layout.preferredWidth: detailsGrid.width * 0.2
                    Layout.minimumWidth: detailsGrid.width * 0.2
                    Layout.alignment: Qt.AlignTop
                    horizontalAlignment: Text.AlignRight
                    opacity: 0.6
                }
                PlasmaComponents.Label {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignTop
                    font: Kirigami.Theme.smallFont
                    text: detailRow.separatorIndex !== -1 ? detailRow.modelData.slice(detailRow.separatorIndex + 1).trim() : detailRow.modelData
                    elide: Text.ElideRight
                    textFormat: Text.PlainText
                    //wrapMode: Text.WordWrap
                    onLinkActivated: link => Qt.openUrlExternally(link)
                }
            }
        }
    }
}
