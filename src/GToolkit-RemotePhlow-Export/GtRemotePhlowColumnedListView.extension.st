Extension { #name : #GtRemotePhlowColumnedListView }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowColumnedListView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^self columns
		ifEmpty: [aBuilder exportedPictureOf: self reason: 'it has no columns']
		ifNotEmpty: [anExportStrategy exportedTableOf: self builder: aBuilder]
]
