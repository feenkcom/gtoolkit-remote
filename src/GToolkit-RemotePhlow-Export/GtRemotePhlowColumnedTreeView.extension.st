Extension { #name : #GtRemotePhlowColumnedTreeView }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowColumnedTreeView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedColumnedTreeOf: self
]
