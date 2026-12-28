"
I show how the views of Remote Phlow are exported: the remote views of each kind and their export declarations, and the picture and web browser views that local view methods build, with each kind of web content.
"
Class {
	#name : #GtRemotePhlowExportExamples,
	#superclass : #Object,
	#category : #'GToolkit-RemotePhlow-Export-Examples'
}

{ #category : #examples }
GtRemotePhlowExportExamples >> columnedTree [
	<gtExample>
	| tree |
	tree := self exportedViewOf: #gtColumnedTreeFor:.
	self assert: tree columnTitles equals: #('x' 'x * x').
	self assert: (self stringsOf: tree roots)
		equals: #('1 · 1' '2 · 4' '3 · 9' '4 · 16' '5 · 25').
	^tree
]

{ #category : #examples }
GtRemotePhlowExportExamples >> declarationKeptByLocalRendering [
	"The local view that GT renders for a picture view keeps the declaration of how it is exported"
	<gtExample>
	| view picture |
	view := self fixture gtPictureFor: GtPhlowView empty.
	view exportAsPicture.
	picture := self
				exportedViewOfView: view transformIfNeededForLocalRendering.
	self assert: picture reason equals: 'exported as a picture'.
	^picture
]

{ #category : #examples }
GtRemotePhlowExportExamples >> declaredPicture [
	"A remote list that declares to be exported as a picture is exported as a picture"
	<gtExample>
	| view picture |
	view := self remoteViewOf: #gtListFor:.
	view exportAsPicture.
	picture := self exportedViewOfView: view.
	self assert: picture isPicture.
	self assert: picture reason equals: 'exported as a picture'.
	^picture
]

{ #category : #examples }
GtRemotePhlowExportExamples >> detailsAsPicture [
	"A view that is not a list, table, tree or text is a picture, rendered by the local view of its specification"
	<gtExample>
	| picture |
	picture := self exportedViewOf: #gtDetailsViewFor:.
	self assert: picture isPicture.
	self assert: picture reason equals: 'not a list, table, tree or text view'.
	self assert: picture view exportRenderingView class
		equals: GtPhlowDetailsView.
	^picture
]

{ #category : #examples }
GtRemotePhlowExportExamples >> emptyView [
	<gtExample>
	| picture |
	picture := self exportedViewOfView: GtRemotePhlowProtoView new empty.
	self assert: picture isPicture.
	self assert: picture view exportRenderingView class
		equals: GtPhlowEmptyView.
	^picture
]

{ #category : #examples }
GtRemotePhlowExportExamples >> errorCells [
	"An item whose text fails gives an error cell"
	<gtExample>
	| list |
	list := self
				exportedViewOfView: (self remoteViewOf: #gtListWithFormatErrors:
						in: GtRemotePhlowDeclarativeErrorTestInspectable new).
	self assert: (self stringsOf: list cells)
		equals: #('error: ZeroDivide' 'error: ZeroDivide' '3' '4').
	^list
]

{ #category : #examples }
GtRemotePhlowExportExamples >> errorView [
	"A remote view that could not be built is a view of its error, exported as a failure"
	<gtExample>
	| failure |
	failure := self exportedViewOfView: ((GtRemotePhlowProtoView new forward)
						title: 'Failing';
						object: [1 / 0];
						view: #gtListFor:).
	self assert: failure isPicture.
	self assert: failure reason equals: 'error: ZeroDivide'.
	^failure
]

{ #category : #fixtures }
GtRemotePhlowExportExamples >> exportedViewOf: aSelector [
	^self exportedViewOfView: (self remoteViewOf: aSelector)
]

{ #category : #fixtures }
GtRemotePhlowExportExamples >> exportedViewOfView: aView [
	^(GtPhlowExportedViewBuilder strategy: GtPhlowExportAsDeclared new)
		exportedViewOf: aView
]

{ #category : #fixtures }
GtRemotePhlowExportExamples >> fixture [
	^GtRemotePhlowDeclarativeTestInspectable new
]

{ #category : #examples }
GtRemotePhlowExportExamples >> forward [
	"A remote forward view is exported as the view it forwards to, also through a chain of forwarders"
	<gtExample>
	| list |
	list := self exportedViewOf: #gtForwardListTwiceFor:.
	self assert: list totalCount equals: 1022.
	self assert: list cells size equals: GtPhlowExportLimits new maximumRows.
	^list
]

{ #category : #examples }
GtRemotePhlowExportExamples >> list [
	"A remote list is read through the same data source as a local one"
	<gtExample>
	| list |
	list := self exportedViewOf: #gtListFor:.
	self assert: ((self stringsOf: list cells) first: 2)
		equals: #('42' 'Hello World').
	self assert: list totalCount equals: 3.
	^list
]

{ #category : #examples }
GtRemotePhlowExportExamples >> localPicture [
	"A picture view built by a local view method is rendered as GT shows it locally"
	<gtExample>
	| view picture |
	view := self fixture gtPictureFor: GtPhlowView empty.
	self assert: view class equals: GtRemotePhlowPictureView.
	picture := self exportedViewOfView: view.
	self assert: picture isPicture.
	self assert: picture view exportRenderingView class
		equals: GtPhlowExplicitView.
	self
		assert: (picture view exportRenderingView
				asElementDo: [:anElement | anElement]) notNil.
	^picture
]

{ #category : #examples }
GtRemotePhlowExportExamples >> localWebBrowser [
	<gtExample>
	| view text |
	view := self webBrowserViewOf: #gtWebBrowserFor:.
	self assert: view class equals: GtRemotePhlowWebBrowserView.
	text := self exportedViewOfView: view.
	self assert: text string equals: '<h1>Web browser</h1>'.
	^text
]

{ #category : #examples }
GtRemotePhlowExportExamples >> locallyForwardedPicture [
	"A local forward view gets the picture view already turned into the local view GT shows"
	<gtExample>
	| picture |
	picture := self exportedViewOfView: ((GtPhlowView empty forward)
						object: [self fixture];
						view: #gtPictureFor:).
	self assert: picture isPicture.
	self assert: picture view class equals: GtPhlowExplicitView.
	^picture
]

{ #category : #examples }
GtRemotePhlowExportExamples >> locallyForwardedWebBrowser [
	"A local forward view gets the web browser view already turned into the local view GT shows, whose stencil keeps the content"
	<gtExample>
	| text |
	text := self exportedViewOfView: ((GtPhlowView empty forward)
						object: [GtRemotePhlowWebBrowserViewTestObject new];
						view: #gtWebBrowserFor:).
	self assert: text string equals: '<h1>Web browser</h1>'.
	^text
]

{ #category : #examples }
GtRemotePhlowExportExamples >> remoteViewAsPicture [
	"Exported as a picture, a remote list is rendered by the local list of its specification"
	<gtExample>
	| picture |
	picture := (GtPhlowExportedViewBuilder
				strategy: GtPhlowExportAsPicture new)
					exportedViewOf: (self remoteViewOf: #gtListFor:).
	self assert: picture reason equals: 'exported as a picture'.
	self assert: picture view exportRenderingView class equals: GtPhlowListView.
	self
		assert: (picture view exportRenderingView
				asElementDo: [:anElement | anElement]) notNil.
	^picture
]

{ #category : #fixtures }
GtRemotePhlowExportExamples >> remoteViewOf: aSelector [
	^self remoteViewOf: aSelector in: self fixture
]

{ #category : #fixtures }
GtRemotePhlowExportExamples >> remoteViewOf: aSelector in: anObject [
	^anObject perform: aSelector with: GtRemotePhlowProtoView new
]

{ #category : #fixtures }
GtRemotePhlowExportExamples >> stringsOf: aCollection [
	^(aCollection collect: [:each | each printString]) asArray
]

{ #category : #examples }
GtRemotePhlowExportExamples >> table [
	<gtExample>
	| table |
	table := self exportedViewOf: #gtColumnedListFor:.
	self assert: table columnTitles equals: #('Value' 'Lowercase').
	self assert: (self stringsOf: table rows first cells) equals: #('42' '42').
	self assert: table hasPictureCells not.
	^table
]

{ #category : #examples }
GtRemotePhlowExportExamples >> tableWithTypedColumns [
	"Number and icon name columns of a remote view compute text too, so they give text cells"
	<gtExample>
	| table |
	table := self exportedViewOf: #gtColumnedListWithTypedColumnsFor:.
	self assert: table columnTitles equals: #('Text' 'Number' 'Icon Name').
	self assert: (self stringsOf: table rows first cells) allButFirst
		equals: #('+2' 'class').
	self assert: table hasPictureCells not.
	self assert: table totalCount equals: 500.
	self assert: table isTruncated.
	^table
]

{ #category : #examples }
GtRemotePhlowExportExamples >> text [
	"A text view and a text editor view are both textual views"
	<gtExample>
	| text |
	text := self exportedViewOf: #gtStringInTextViewFor:.
	self assert: text string equals: 'hello world'.
	self assert: (self exportedViewOf: #gtStringInTextEditorViewFor:) string
		equals: 'hello world'.
	^text
]

{ #category : #examples }
GtRemotePhlowExportExamples >> tree [
	<gtExample>
	| tree |
	tree := self exportedViewOf: #gtTreeFor:.
	self assert: (self stringsOf: tree roots)
		equals: #('1 number' '2 number' '3 number' '4 number' '5 number').
	self assert: (self stringsOf: tree roots second children)
		equals: #('1 number').
	^tree
]

{ #category : #examples }
GtRemotePhlowExportExamples >> webBrowserBytes [
	"A web browser view that shows bytes is exported as a picture"
	<gtExample>
	| picture |
	picture := self
				exportedViewOfView: (self webBrowserViewOf: #gtWebBrowserPngFor:).
	self assert: picture isPicture.
	self assert: picture reason equals: 'its web content is not text'.
	^picture
]

{ #category : #examples }
GtRemotePhlowExportExamples >> webBrowserError [
	"A web browser view whose content fails is exported as a picture of the error that GT shows"
	<gtExample>
	| picture |
	picture := self
				exportedViewOfView: (GtRemotePhlowWebBrowserViewErrorTestObject new
						gtWebBrowserFor: GtPhlowView empty).
	self assert: picture isPicture.
	self assert: picture view computePhlowStencil class
		equals: GtPhlowErrorStencil.
	^picture
]

{ #category : #examples }
GtRemotePhlowExportExamples >> webBrowserText [
	"A web browser view that shows a text is exported as that text"
	<gtExample>
	| text |
	text := self
				exportedViewOfView: (GtPhlowView empty webBrowser textual: ['plain text']).
	self assert: text string equals: 'plain text'.
	^text
]

{ #category : #examples }
GtRemotePhlowExportExamples >> webBrowserUrl [
	"A web browser view that shows a URL is exported as the text of the URL"
	<gtExample>
	| text |
	text := self
				exportedViewOfView: (self webBrowserViewOf: #gtWebBrowserUrlFor:).
	self assert: text string equals: 'https://example.com'.
	^text
]

{ #category : #fixtures }
GtRemotePhlowExportExamples >> webBrowserViewOf: aSelector [
	^GtRemotePhlowWebBrowserViewTestObject new perform: aSelector
		with: GtPhlowView empty
]
