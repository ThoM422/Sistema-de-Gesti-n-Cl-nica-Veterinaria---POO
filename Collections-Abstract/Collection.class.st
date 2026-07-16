"
I am the abstract superclass of all classes that represent a group of elements.

To get more information you read the explanation on Pharo by Example book in the next link: [Pharo by Example - Collections](https://github.com/SquareBracketAssociates/UpdatedPharoByExample/blob/pharo5/Collections/Collections.pillar).

Or if you want to read in PDF format, download it from [Pharo by Example](https://github.com/SquareBracketAssociates/PharoByExample80/releases/tag/continuous) and look for Chapter 13: Collections. 
"
Class {
	#name : 'Collection',
	#superclass : 'Object',
	#category : 'Collections-Abstract-Base',
	#package : 'Collections-Abstract',
	#tag : 'Base'
}

{ #category : 'enumerating' }
Collection >> \ aCollection [

	"Return all the elements in self that are not in aCollection.
	Alias of difference:"

	"#(10 20 30) \ (0 to: 15) >>> #(20 30)"
	"'abc' \ 'cbe' >>> 'a'."

	^ self difference: aCollection
]
