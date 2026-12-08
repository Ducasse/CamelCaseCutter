"
I cut a camel case identifier into the words it is made of: `CamelCaseCutter new cut: 'parseHTTPRequest'` answers `#('parse' 'HTTP' 'Request')`.

## Examples

```
CamelCaseCutter exampleCutIdentifiers
```

## Design Rationale

- A word starts at an uppercase letter that follows a lowercase letter or a digit, so `fooBar` gives `foo` and `Bar`.
- A run of uppercase letters is an acronym: its last letter starts the next word when a lowercase letter follows it, so `HTTPRequest` gives `HTTP` and `Request`.
- A run of digits is a word of its own: `FOOBar12AndSomething` gives `FOO`, `Bar`, `12`, `And` and `Something`.
- Other characters (underscores, spaces, punctuation) separate words and are dropped.

## Usage

Whoever needs the words of an identifier creates me with `new` and sends me `cut:`. I keep no state, so one instance can be reused and shared.
"
Class {
	#name : 'CamelCaseCutter',
	#superclass : 'Object',
	#category : 'CamelCaseCutter',
	#package : 'CamelCaseCutter'
}

{ #category : 'examples' }
CamelCaseCutter class >> exampleCutIdentifiers [
	"The words of a few identifiers: simple camel case, an acronym, digits and an underscore."

	<example>
	| cutter |
	cutter := self instanceDefault.
	^ (#( 'camelCaseCutter' 'parseHTTPRequest' 'utf8Encoder' 'my_variable' ) collect: [ :each | each -> (cutter cut: each) asArray ])
		  inspect
]

{ #category : 'instances' }
CamelCaseCutter class >> instanceDefault [

	<sampleInstance>
	^ self new
]

{ #category : 'cutting' }
CamelCaseCutter >> cut: aString [
	"Answer the words of the camel case identifier aString, in order. Characters that are neither letters nor digits separate words and are dropped."

	| words current |
	words := OrderedCollection new.
	current := WriteStream on: String new.
	aString doWithIndex: [ :char :index |
		char isAlphaNumeric
			ifFalse: [ self flush: current into: words ]
			ifTrue: [
				(self does: aString startWordAt: index) ifTrue: [ self flush: current into: words ].
				current nextPut: char ] ].
	self flush: current into: words.
	^ words
]

{ #category : 'private' }
CamelCaseCutter >> does: aString startWordAt: index [
	"Answer whether the character at index starts a new word: a digit after a letter, a letter after a digit, an uppercase letter after a lowercase one, or the last letter of an acronym followed by a lowercase letter."

	| current previous |
	index > 1 ifFalse: [ ^ false ].
	current := aString at: index.
	previous := aString at: index - 1.
	previous isAlphaNumeric ifFalse: [ ^ false ].
	current isDigit ~= previous isDigit ifTrue: [ ^ true ].
	current isUppercase ifFalse: [ ^ false ].
	previous isLowercase ifTrue: [ ^ true ].
	^ previous isUppercase and: [ index < aString size and: [ (aString at: index + 1) isLowercase ] ]
]

{ #category : 'private' }
CamelCaseCutter >> flush: aStream into: words [

	aStream isEmpty ifTrue: [ ^ self ].
	words add: aStream contents.
	aStream reset
]
