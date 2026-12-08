"
I check that `CamelCaseCutter` cuts identifiers into their words: simple camel case, acronyms, digits and separators.
"
Class {
	#name : 'CamelCaseCutterTest',
	#superclass : 'TestCase',
	#category : 'CamelCaseCutter-Tests',
	#package : 'CamelCaseCutter-Tests'
}

{ #category : 'tests' }
CamelCaseCutterTest >> testCutAcronym [

	self assert: (CamelCaseCutter new cut: 'parseHTTPRequest') asArray equals: #( 'parse' 'HTTP' 'Request' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutAcronymAtEnd [

	self assert: (CamelCaseCutter new cut: 'readURL') asArray equals: #( 'read' 'URL' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutAcronymFollowedByWord [

	self assert: (CamelCaseCutter new cut: 'FOOBar') asArray equals: #( 'FOO' 'Bar' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutAcronymWordDigitsAndWords [

	self assert: (CamelCaseCutter new cut: 'FOOBar12AndSomething') asArray equals: #( 'FOO' 'Bar' '12' 'And' 'Something' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutCapitalized [

	self assert: (CamelCaseCutter new cut: 'CamelCase') asArray equals: #( 'Camel' 'Case' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutDigits [

	self assert: (CamelCaseCutter new cut: 'utf8Encoder') asArray equals: #( 'utf' '8' 'Encoder' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutDigitsBetweenWords [

	self assert: (CamelCaseCutter new cut: 'Aa12Bb') asArray equals: #( 'Aa' '12' 'Bb' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutEmpty [

	self assertEmpty: (CamelCaseCutter new cut: '')
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutEndingWithCapital [

	self assert: (CamelCaseCutter new cut: 'AaB') asArray equals: #( 'Aa' 'B' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutLowercaseThenUppercase [

	self assert: (CamelCaseCutter new cut: 'aB') asArray equals: #( 'a' 'B' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutSeparators [

	self assert: (CamelCaseCutter new cut: 'my_variable name') asArray equals: #( 'my' 'variable' 'name' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutSimple [

	self assert: (CamelCaseCutter new cut: 'camelCaseCutter') asArray equals: #( 'camel' 'Case' 'Cutter' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutSingleWord [

	self assert: (CamelCaseCutter new cut: 'word') asArray equals: #( 'word' )
]

{ #category : 'tests' }
CamelCaseCutterTest >> testCutUnderscore [

	self assert: (CamelCaseCutter new cut: 'Aa_Bb') asArray equals: #( 'Aa' 'Bb' )
]
