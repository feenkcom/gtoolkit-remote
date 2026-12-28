Extension { #name : #GtRemotePhlowLocalView }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowLocalView >> exportRenderingView [
	"The view that GT renders when I am used locally"
	^self transformIfNeededForLocalRendering
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowLocalView >> exportedDataWith: anExportStrategy builder: aBuilder [
	"I am exported as the local view that GT renders for me"
	^self exportRenderingView exportedDataWith: anExportStrategy
		builder: aBuilder
]
