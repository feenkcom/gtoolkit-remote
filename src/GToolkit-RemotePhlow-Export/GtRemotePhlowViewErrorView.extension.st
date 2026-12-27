Extension { #name : #GtRemotePhlowViewErrorView }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowViewErrorView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedFailureOf: self errorMessage: self errorMessage
]
