Extension { #name : #GtRemotePhlowWebViewContent }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowWebViewContent >> exportedDataOf: aView builder: aBuilder [
	^aBuilder exportedPictureOf: aView reason: 'its web content is not text'
]
