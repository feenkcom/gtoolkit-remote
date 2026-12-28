Extension { #name : #GtRemotePhlowTreeView }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowTreeView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedTreeOf: self
]
