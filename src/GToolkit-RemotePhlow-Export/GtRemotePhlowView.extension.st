Extension { #name : #GtRemotePhlowView }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowView >> exportAsData [
	"Outside GT, this view is shown as a list, table, tree or text when it is one and its items are text, otherwise as a picture"
	self exportStrategy: GtPhlowExportAsData new
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowView >> exportAsDataWithPictures [
	"Like exportAsData, but the cells of a columned list that are elements become pictures"
	self exportStrategy: GtPhlowExportAsDataWithPictures new
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowView >> exportAsPicture [
	"Outside GT, for example in a wiki, this view is shown as a picture"
	self exportStrategy: GtPhlowExportAsPicture new
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowView >> exportRenderingView [
	"The local view that GT builds from my specification renders me"
	^self asGtDeclarativeView viewFor: GtPhlowView empty
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowView >> exportStrategy [
	^self propertyAt: #exportStrategy ifAbsent: [GtPhlowExportAsData new]
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowView >> exportStrategy: anExportStrategy [
	self propertyAt: #exportStrategy put: anExportStrategy
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowView >> exportTarget [
	"The view whose content is exported"
	^self
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedPictureOfViewWithoutData: self
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowView >> exportedViewAsDeclaredWith: aBuilder [
	^self exportStrategy exportedViewOf: self builder: aBuilder
]
