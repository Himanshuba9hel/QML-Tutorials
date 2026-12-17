import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 780
    height: 640
    visible: true
    title: qsTr("QML Loader Complete Guide (Qt 6)")

    // =========================================================================
    // 1. OVERVIEW: source vs. sourceComponent, item, unloading, loaded()
    // - Loader delays component instantiation until needed (on demand / perf).
    // - `source` (URL) loads a QML file; `sourceComponent` instantiates a Component.
    // - `item` exposes the loaded top-level object (null when unloaded/not ready).
    // - Changing source/sourceComponent destroys any previous loaded item.
    // - Setting `source = ""` or `sourceComponent = undefined` unloads & frees it.
    // - `loaded()` / `onLoaded` fires when status becomes Ready or on initial load.
    // =========================================================================
    Component {
        id: inlineBoxComponent
        Rectangle {
            color: "#3182ce"
            radius: 4
            Text {
                anchors.centerIn: parent
                color: "white"
                text: qsTr("Inline sourceComponent")
            }
        }
    }

    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth

        ColumnLayout {
            width: parent.width
            spacing: 14

            // --- Section A: source, sourceComponent, unload, status, progress ---
            GroupBox {
                title: qsTr("1. source / sourceComponent / unload / status / progress")
                Layout.fillWidth: true

                ColumnLayout {
                    width: parent.width
                    RowLayout {
                        Button {
                            text: qsTr("Load URL (SignalEmitterItem)")
                            onClicked: {
                                mainLoader.sourceComponent = undefined
                                mainLoader.source = "SignalEmitterItem.qml"
                            }
                        }
                        Button {
                            text: qsTr("Load Component id")
                            onClicked: {
                                mainLoader.source = ""
                                mainLoader.sourceComponent = inlineBoxComponent
                            }
                        }
                        Button {
                            text: qsTr("Unload")
                            onClicked: {
                                mainLoader.source = ""
                                mainLoader.sourceComponent = undefined
                            }
                        }
                    }

                    Loader {
                        id: mainLoader
                        Layout.preferredWidth: 260
                        Layout.preferredHeight: 46

                        // `progress` tracks network loading from 0.0 to 1.0 (rapid for local files).
                        // `status` is Loader.Null, Loader.Loading, Loader.Ready, or Loader.Error.
                        onStatusChanged: {
                            if (status === Loader.Ready) {
                                console.log("mainLoader Ready, item:", item)
                            } else if (status === Loader.Error) {
                                console.log("mainLoader Error")
                            }
                        }

                        onLoaded: {
                            console.log("mainLoader onLoaded fired; item:", item)
                        }
                    }

                    // Receiving signals from a dynamically loaded object via Connections:
                    // Target `mainLoader.item` so it safely reconnects as `item` changes.
                    Connections {
                        target: mainLoader.item
                        function onMessage(msg) {
                            signalLogLabel.text = qsTr("Received signal: ") + msg
                        }
                    }

                    Label {
                        id: signalLogLabel
                        text: qsTr("Received signal: (none yet)")
                    }

                    Label {
                        text: qsTr("status: ") + mainLoader.status
                              + qsTr(" | progress: ") + mainLoader.progress
                              + qsTr(" | has item: ") + (mainLoader.item !== null)
                    }
                }
            }

            // =================================================================
            // 2. SIZING BEHAVIOR & NON-VISUAL OBJECTS
            // - No explicit size on Loader -> Loader resizes to loaded Item's size.
            // - Explicit width/height or anchors on Loader -> Item resizes to Loader.
            // - Both make Loader and Item sizes match for consistent anchoring.
            // - Non-Item objects (e.g., QtObject) have no visual sizing rules applied.
            // =================================================================
            GroupBox {
                title: qsTr("2. Sizing Behavior & Non-Visual Components")
                Layout.fillWidth: true

                RowLayout {
                    width: parent.width
                    spacing: 20

                    // Implicit size: Loader has no explicit width/height, so it matches
                    // the 60x40 red rectangle once loaded.
                    ColumnLayout {
                        Label { text: qsTr("Implicit size (60x40)") }
                        Rectangle {
                            width: 90; height: 60; color: "#edf2f7"
                            Loader {
                                anchors.centerIn: parent
                                sourceComponent: Component {
                                    Rectangle { width: 60; height: 40; color: "#e53e3e" }
                                }
                            }
                        }
                    }

                    // Explicit size: Loader has fixed 90x50, so the inner Rectangle is
                    // resized to 90x50.
                    ColumnLayout {
                        Label { text: qsTr("Explicit size (90x50)") }
                        Loader {
                            width: 90; height: 50
                            sourceComponent: Component {
                                Rectangle { width: 20; height: 20; color: "#805ad5" }
                            }
                        }
                    }

                    // Non-visual component example (QtObject)
                    ColumnLayout {
                        Label { text: qsTr("Non-visual QtObject") }
                        Loader {
                            id: nonVisualLoader
                            source: "NonVisualConfig.qml"
                        }
                        Label {
                            text: nonVisualLoader.item ? nonVisualLoader.item.tag : ""
                        }
                    }
                }
            }

            // =================================================================
            // 3. FOCUS & KEY EVENTS
            // - Loader acts as a focus scope; `focus: true` on Loader AND on the
            //   inner focusable Item is needed for active focus.
            // - Setting `event.accepted = true` in child's Keys.onPressed stops
            //   the key event from propagating up to parent/Loader handlers.
            // =================================================================
            GroupBox {
                title: qsTr("3. Focus Scope & Key Event Acceptance")
                Layout.fillWidth: true

                ColumnLayout {
                    width: parent.width

                    Rectangle {
                        id: keyHost
                        width: 360; height: 70
                        color: "#fffaf0"
                        border.color: "#dd6b20"

                        Loader {
                            id: keyLoader
                            anchors.centerIn: parent
                            focus: true
                            source: "KeyReaderItem.qml"
                        }

                        // Keys handled by KeyReaderItem set event.accepted = true,
                        // so they won't also log here. Other keys/cases propagate.
                        Keys.onPressed: (event) => {
                            console.log("Parent/Loader captured:", event.text)
                        }
                    }
                }
            }

            // =================================================================
            // 4. ACTIVE, ASYNCHRONOUS & setSource(url, properties)
            // - `active` (default true): false prevents instantiation and releases
            //   current item (status becomes Loader.Null) without clearing source.
            // - `asynchronous` (default false): instantiates across frames/threads
            //   to reduce animation glitches; setting false mid-load forces sync
            //   completion. Pair with `visible: status === Loader.Ready` to avoid
            //   partial visual pop-in.
            // - `setSource(url, properties)`: creates instance with initial props
            //   without triggering initial Behaviors; caches props if active=false
            //   (cleared if source/sourceComponent changes before activating).
            // =================================================================
            GroupBox {
                title: qsTr("4. active, asynchronous & setSource(url, properties)")
                Layout.fillWidth: true

                ColumnLayout {
                    width: parent.width

                    RowLayout {
                        CheckBox {
                            id: activeBox
                            text: qsTr("active")
                            checked: true
                        }
                        CheckBox {
                            id: asyncBox
                            text: qsTr("asynchronous")
                            checked: true
                        }
                        Button {
                            text: qsTr("setSource(color: blue)")
                            onClicked: {
                                asyncBehaviorLoader.setSource(
                                    "BehaviorBox.qml",
                                    { "color": "blue" }
                                )
                            }
                        }
                    }

                    Loader {
                        id: asyncBehaviorLoader
                        active: activeBox.checked
                        asynchronous: asyncBox.checked
                        visible: status === Loader.Ready
                        onLoaded: {
                            console.log("BehaviorBox loaded; initial width (no Behavior):",
                                        item.width, "color:", item.color)
                        }
                    }

                    Label {
                        text: qsTr("Loader status: ") + asyncBehaviorLoader.status
                    }
                }
            }

            // =================================================================
            // 5. LOADER IN A VIEW DELEGATE (CREATION CONTEXT RULE)
            // - External/sibling Component `id` uses THAT component's creation
            //   context, so ListView's `index` is NOT in its context chain.
            // - Fix options:
            //   1) Inline `Component` inside `sourceComponent`
            //   2) Separate file via `source: "DelegateCard.qml"`
            //   3) Expose a property on the `Loader` itself (e.g., `modelIndex: index`)
            //      because Loader acts as the context object for its loaded item.
            // =================================================================
            GroupBox {
                title: qsTr("5. Loader Inside a ListView Delegate (Context Property Fix)")
                Layout.fillWidth: true

                Component {
                    id: contextAwareComponent
                    // Accesses `modelIndex` defined on the parent Loader instance.
                    DelegateCard {
                        width: ListView.view ? ListView.view.width : 300
                        itemIndex: modelIndex
                        itemLabel: qsTr("via Loader context property")
                    }
                }

                ListView {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 110
                    clip: true
                    model: 4
                    delegate: Loader {
                        width: ListView.view.width
                        property int modelIndex: index
                        sourceComponent: contextAwareComponent
                    }
                }
            }
        }
    }
}