Extension { #name : #GtRemotePhlowWebViewHtmlContent }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowWebViewHtmlContent >> exportedDataOf: aView builder: aBuilder [
	^aBuilder exportedTextOfString: html
]
