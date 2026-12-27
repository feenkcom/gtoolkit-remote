Extension { #name : #GtRemotePhlowTextualView }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowTextualView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedTextOf: self
]
