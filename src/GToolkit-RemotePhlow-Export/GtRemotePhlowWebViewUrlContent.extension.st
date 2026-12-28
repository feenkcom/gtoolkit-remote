Extension { #name : #GtRemotePhlowWebViewUrlContent }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowWebViewUrlContent >> exportedDataOf: aView builder: aBuilder [
	^aBuilder exportedTextOfString: url
]
