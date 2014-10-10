Installation Instruction
------------------------

If you do not want that the PageControl strings were translated or
in case you do not have PageControl installed then open cxVer.inc
and disable {$DEFINE USEPAGECONTROL}.


1. Start Delphi and close all projects
2. Choose Component | Install Component... from the Menu
3. Select Tab "In new Package"
4. Select the cxIntl_Editor.pas as Name of the Unit
5. Enter a name for the new package for example : PcxIntl
6. Type in a short Description
7. Press OK



Version History
---------------

28.12.2003	Updated for QuantumGrid 4.5.1
		Now it's possible to load / save the strings from Inifile in the IDE. (Press the right mouse
		button on the component to do this)
		Thanks to Francisco Armando Dueñas Rodríguez for this addition.

18.07.2003	Updated for QuantumGrid 4.5 

30.05.2003	Version 4.2.2 Beta
		Added Functions SaveToFile, LoadFromFile and
		SaveToString and LoadFromString to save the translation strings in a database field for example

15.05.2003      cxNavigator resourcestrings added
                (Thanks to Dirk Naudts)

16.04.2003	Updated for QuantumGrid 4.2.1

12.04.2003	Updated for QuantumGrid 4.2

25.12.2002	Updates for QuantumGrid 4.1.1
		
		String CantCreateExcelFile under QuantumGrid4 section was replaced by CantCreateExportOutputFile

02.12.2002   	3 Strings in GridPopupMenu added
		(GridNone, GridShowFooter, GridShowGroupFooter)
		2 Strings in EditorsLibrary4 added
		(RadioGroupDefaultCaption, EditRepositoryRadioGroupItem)	
		2 Strings in QuantumGrid4 added
		(GridConverterCantCreateStyleRepository, EditRepositoryExtLookupComboBoxItem)


