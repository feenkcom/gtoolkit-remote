Extension { #name : #GtPhlowStencil }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtPhlowStencil >> exportedDataOf: aView builder: aBuilder [
	^aBuilder exportedPictureOfViewWithoutData: aView
]
