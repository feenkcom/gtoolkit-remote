Extension { #name : #GtPhlowRemoteDeclarativeStencilBuilder }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtPhlowRemoteDeclarativeStencilBuilder >> exportedDataOf: aView builder: aBuilder [
	"A declarative stencil keeps the data it shows"
	^aView computePhlowStencil exportedDataOf: aView builder: aBuilder
]
