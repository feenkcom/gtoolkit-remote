Extension { #name : #GtRemotePhlowListView }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowListView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedListOf: self
]
