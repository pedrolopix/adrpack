unit uROXMLIntf;

{----------------------------------------------------------------------------}
{ RemObjects SDK Library - Core Library                                      }
{                                                                            }
{ compiler: Delphi 5 and up, Kylix 2 and up                                  }
{ platform: Win32, Linux                                                     }
{                                                                            }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of the RemObjects SDK             }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

{$I RemObjects.inc}

interface

uses Classes, uROTypes;

type
  { Misc. }
  TXMLEncoding = (xeUTF8, xeUTF16); // Some are missing...
  {$IFNDEF UNICODE}
  UnicodeString = WideString;
  {$ENDIF}

const
  XMLEncodingStr : array[TXMLEncoding] of UnicodeString = ('UTF8', 'UTF16');
  XMLBooleans: array[boolean] of string = ('false', 'true');

type
  { Forward declarations }
  IXMLNodeList = interface;
  IXMLDocument = interface;

  { IXMLNode }
  IXMLNode = interface
  ['{8E0508D5-EFC0-4E1F-9BC5-2CBE3536D008}']
    function GetName : UnicodeString;
    function GetLocalName : UnicodeString;

    function GetRef : pointer;

    function GetParent : IXMLNode;

    function GetValue : Variant;
    procedure SetValue(const Value : Variant);

    function GetXML : UnicodeString;

    function GetAttributes(Index : integer) : IXMLNode;
    function GetAttributeCount : integer;

    function GetChildren(Index : integer) : IXMLNode;
    function GetChildrenCount : integer;

    function Add(const aNodeName : UnicodeString; aNameSpaceURI: UnicodeString = '') : IXMLNode;
    function AddXml(const Xml: UnicodeString): IXMLNode;
    function AddAttribute(const anAttributeName : UnicodeString; const anAttributeValue : Variant; aCreateResultNode: Boolean = True) : IXMLNode;
    function AddCDATASection(const aData: UnicodeString): IXMLNode;

    procedure Delete(Index : integer);
    procedure Remove(const aNode : IXMLNode);

    function GetNodeByName(const aNodeName : UnicodeString) : IXMLNode; // Returns NIL if none is found or exception. Up to you.
    function GetNodeValue(const aNodeName : UnicodeString; const Default : Variant) : Variant;

    function GetAttributeByName(const anAttributeName : UnicodeString) : IXMLNode;
    function GetAttributeValue(const anAttributeName : UnicodeString; DefaultValue : Variant) : Variant;

    function GetNodesByName(const aNodeName : UnicodeString) : IXMLNodeList; // Returns NIL if none are found or exception. Up to you.

    function GetNodeByAttribute(const anAttributeName, anAttributeValue : UnicodeString) : IXMLNode; // Returns NIL if none are found or exception. Up to you.

    function GetFirstChild: IXMLNode;
    function GetNextSibling: IXMLNode;
    
    function GetNamespaceURI: UnicodeString;

    function GetDocument: IXMLDocument;

    property Name : UnicodeString read GetName; // When one is creates it MUST have a name
    property LocalName : UnicodeString read GetLocalName;
    property NamespaceURI : UnicodeString read GetNamespaceURI;
    property Value : Variant read GetValue write SetValue; // Only possible if there are no children.

    property Attributes[Index : integer] : IXMLNode read GetAttributes; // NIL if it has no attributes. I am open to other solutions
    property AttributeCount : integer read GetAttributeCount;

    property Children[Index : integer] : IXMLNode read GetChildren; // NIL if it has no children. I am open to other solutions
    property ChildrenCount : integer read GetChildrenCount;

    property FirstChild: IXMLNode read GetFirstChild;
    property NextSibling: IXMLNode read GetNextSibling;

    property XML : UnicodeString read GetXML;
    property Ref : pointer read GetRef;
    property Parent : IXMLNode read GetParent;
    property Document : IXMLDocument read GetDocument;
  end;

  IXMLNodeList = interface
  ['{C5393D52-8CB1-4E36-9A8D-25396C3C6716}']
    function GetNodes(Index : integer) : IXMLNode;
    function GetCount : integer;

    property Nodes[Index : integer] : IXMLNode read GetNodes; default;
    property Count : integer read GetCount;
  end;

  { IXMLDocument }
  IXMLDocument = interface
  ['{61715E40-F8D5-4A7E-A01B-80114EF35428}']
    function GetDocumentNode : IXMLNode;

    function GetEncoding : TXMLEncoding;

    procedure New(aDocumentName : UnicodeString = ''; anEncoding : TXMLEncoding = xeUTF8); // Once the encoding is set cannot be changed

    procedure SaveToStream(aStream : TStream);
    procedure SaveToFile(const aFileName : string);
    procedure LoadFromStream(aStream : TStream);
    procedure LoadFromFile(const aFileName : string);
    function GetXML : UnicodeString;
    procedure SetXML(const Value : UnicodeString);

    function Transform(const XSL : string) : string;

    property Encoding : TXMLEncoding read GetEncoding;
    property DocumentNode : IXMLNode read GetDocumentNode; // NIL until New is called. New frees everything each time is called
    property XML : UnicodeString read GetXML write SetXML;
  end;

function NewROXmlDocument : IXMLDocument;
function SelectNodeLocal(aParent: IXMLNode; const aLocalName: string): IXMLNode;

implementation

{$IFDEF RemObjects_MSXML}
uses uROMSXMLImpl;
{$ENDIF}
{$IFDEF RemObjects_OpenXML}
uses uROOpenXMLImpl;
{$ENDIF}

function SelectNodeLocal(aParent: IXMLNode; const aLocalName: string): IXMLNode;
var
  i: Integer;
  lnode: IXMLNode;
begin
  result := nil;
  if aParent = nil then exit;
  for i := 0 to aParent.ChildrenCount -1 do begin
    lnode := aParent.Children[i];
    if lnode.LocalName = aLocalName then begin
      result := lnode;
      exit;
    end;
  end;
end;

function NewROXmlDocument : IXMLDocument;
begin
  {$IFDEF RemObjects_OpenXML}
  result := TROOpenXMLDocument.Create;
  {$ENDIF}
  {$IFDEF RemObjects_MSXML}
  result := TROMSXMLDocument.Create;
  {$ENDIF}
end;

end.
