Extension { #name : #GtRemotePhlowWebViewTextualContent }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowWebViewTextualContent >> exportedDataOf: aView builder: aBuilder [
	^aBuilder exportedTextOfString: self content
]
