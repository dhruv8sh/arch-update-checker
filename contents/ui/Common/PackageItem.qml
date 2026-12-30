pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import org.kde.plasma.extras as PlasmaExtras
import "../../Util.js" as Util

PlasmaExtras.ExpandableListItem {
    id: packageItem
    required index
    required property var model
    property bool showSeparator: false
    icon: Util.fetchIcon(packageItem.model.PackageName, packageItem.model.Source, packageItem.model.Group)
    title: packageItem.model.PackageName
    allowStyledText: true
    subtitle: "<b>" + packageItem.model.Source + "</b>   |   " + packageItem.model.FromVersion + cfg.packageSeparator + packageItem.model.ToVersion
    defaultActionButtonAction: QQC2.Action {
        icon.name: "showinfo"
        onTriggered: {
            if (packageItem.model.Source.startsWith("FLATPAK")) Util.commands["showFlatpakInfo"].run(packageItem.model.FromVersion)
            else if (packageItem.model.Source === "AUR") Util.commands["showAURInfo"].run(packageItem.model.PackageName)
            else Util.commands["showPacmanInfo"].run(packageItem.model.PackageName)
        }
    }
    contextualActions: [
        QQC2.Action {
            id: singleInstallButton
            icon.name: "run-install"
            text: i18n("Update")
            onTriggered: {
                if (packageItem.model.Source.startsWith("FLATPAK")) Util.commands["installFlatpak"].run(packageItem.model.FromVersion)
                else if (packageItem.model.Source === "AUR") Util.commands["installAUR"].run(packageItem.model.PackageName)
                else Util.commands["installPacman"].run(packageItem.model.PackageName)
            }
            enabled: packageItem.model.Source === "FLATPAK" || cfg.allowSingleModification != 0
        },
        QQC2.Action {
            text: i18n("Uninstall")
            icon.name: "uninstall"
            onTriggered: {
                if (packageItem.model.Source.startsWith("FLATPAK")) Util.commands["uninstallFlatpak"].run(packageItem.model.FromVersion)
                else if (packageItem.model.Source === "AUR") Util.commands["uninstallAUR"].run(packageItem.model.PackageName)
                else Util.commands["uninstallPacman"].run(packageItem.model.PackageName)
            }
        },
        QQC2.Action {
            text: i18n("Open URL")
            icon.name: "edit-link"
            onTriggered: Qt.openUrlExternally(packageItem.model.URL)
        }
    ]
    customExpandedViewContent: DetailsText {
        id: detailsText
        details: (packageItem.model.Desc ?? "").trim().split('\n')
        packageName: packageItem.model.PackageName
        toVersion: packageItem.model.ToVersion
    }
}
