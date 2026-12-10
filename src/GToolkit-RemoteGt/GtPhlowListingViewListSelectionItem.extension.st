Extension { #name : #GtPhlowListingViewListSelectionItem }

{ #category : #'*GToolkit-RemoteGt' }
GtPhlowListingViewListSelectionItem >> asRemoteSelectionItem [
	| item |
	item := GtRemotePhlowListingViewListSelectionItem new
			nodeIdentifier: self nodeIdentifier asRemoteNodeIdentifier.
	self selectionIndex ifNotNil: [ :idx | item selectionIndex: idx ].
	^ item
]
