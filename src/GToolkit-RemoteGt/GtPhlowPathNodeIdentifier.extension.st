Extension { #name : #GtPhlowPathNodeIdentifier }

{ #category : #'*GToolkit-RemoteGt' }
GtPhlowPathNodeIdentifier >> asRemoteNodeIdentifier [
	^ GtRemotePhlowNodeIdentifier forTreePath: self nodeIndexPath
]
