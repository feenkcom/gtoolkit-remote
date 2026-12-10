Extension { #name : #GtPhlowListingViewTreeSelectionItem }

{ #category : #'*GToolkit-RemoteGt' }
GtPhlowListingViewTreeSelectionItem >> asRemoteSelectionItem [
	| item |
	item := GtRemotePhlowListingViewTreeSelectionItem new
			nodeIdentifier: self nodeIdentifier asRemoteNodeIdentifier.
	self selectionIndex ifNotNil: [ :idx | item selectionIndex: idx ].
	^ item
]
