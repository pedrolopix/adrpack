unit CxTranslate;

interface
uses cxIntl;

Procedure CxTranslation(FcxIntl:TcxIntl);

implementation


Procedure CxTranslation(FcxIntl:TcxIntl);
begin
    FcxIntl.cxLibrary.CantCreateRegistryKey  := 'Erro a criar chave de registo : \%s';

    FcxIntl.PageControl2.ImageListIndexError := 'O índice (%d) tem de estar entre  0 e %d';
    FcxIntl.PageControl2.NoBaseImages        := 'BaseImages no está assignado';
    FcxIntl.PageControl2.NoRegisteredStyles  := 'Não há resgistos encontrados';
    FcxIntl.PageControl2.PageIndexError      := '%d é um valor inválido para PageIndex, deve estar entre 0 e %d';
    FcxIntl.PageControl2.PainterClassError   := 'A classe PCPainter é nula';
    FcxIntl.PageControl2.StandardStyleError  := '%s é um estilo standard não suportado';
    FcxIntl.PageControl2.StyleNameError      := '%s é um nome de estilo não registado';
    FcxIntl.PageControl2.TabCountEqualsZero  := 'Tabs.Count := 0';
    FcxIntl.PageControl2.TabIndexError       := 'O índice de Tabulador está fora do limite';
    FcxIntl.PageControl2.TabVisibleIndexOutsOfBounds := 'Propriedade TabVisibleIndex (%d) deve estar entre 0 e %d';
    FcxIntl.PageControl2.VisibleTabListEmpty := 'Não há Tabuladores visiveis';

    FcxIntl.QuantumGrid4.GridRecursiveLevels                  := 'Não se podem criar niveis recursivos';
    FcxIntl.QuantumGrid4.GridDeletingConfirmationCaption      := 'Confirmar';
    FcxIntl.QuantumGrid4.GridDeletingFocusedConfirmationText  := 'Eliminar registo seleccionado?';
//    FcxIntl.QuantumGrid4.GridNoDataInfoText                   := '<sem dados para mostrar>';
    FcxIntl.QuantumGrid4.GridDeletingSelectedConfirmationText := 'Eliminar todos os registos seleccionados?';
    FcxIntl.QuantumGrid4.GridNewItemRowInfoText               := 'Faça click aqui para agregar uma linha nova';
    FcxIntl.QuantumGrid4.GridFilterIsEmpty                    := '<filtro vazio>';
    FcxIntl.QuantumGrid4.GridCustomizationFormCaption         := 'Personalização';
//    FcxIntl.QuantumGrid4.GridColumnsQuickCustomizationHint    := '<clique aqui para selecionar as colunas visiveis>';
//    FcxIntl.QuantumGrid4.GridBandsQuickCustomizationHint      := '<clique aqui para selecionar as bandas visiveis>';
//    FcxIntl.QuantumGrid4.GridCustomizationFormRowsPageCaption := 'Linhas';
    FcxIntl.QuantumGrid4.GridCustomizationFormColumnsPageCaption := 'Colunas';
    FcxIntl.QuantumGrid4.GridGroupByBoxCaption                   := 'Arraste para aqui a coluna que deseja agrupar';
    FcxIntl.QuantumGrid4.GridFilterCustomizeButtonCaption        := 'Personalizar...';
    FcxIntl.QuantumGrid4.GridCustomizationFormBandsPageCaption   := 'Bandas';
    FcxIntl.QuantumGrid4.GridConverterIntermediaryMissing        := 'Falta o componente intermidiario!'#13#10'Por favor adicione o componente %s no formulário.';
    FcxIntl.QuantumGrid4.GridConverterNotExistGrid               := 'cxGrid não existe';
    FcxIntl.QuantumGrid4.GridConverterNotExistComponent          := 'O Componente não existe';
    FcxIntl.QuantumGrid4.ImportErrorCaption                      := 'Erro a importar';
    FcxIntl.QuantumGrid4.NotExistGridView                        := 'Não existe a vista da grelha';
    FcxIntl.QuantumGrid4.NotExistGridLevel                       := 'Não existe um nível de grelha activo';
    FcxIntl.QuantumGrid4.CantCreateExportOutputFile              := 'Não foi possível criar o ficheiro de exportação';
    FcxIntl.QuantumGrid4.EditRepositoryExtLookupComboBoxItem     := 'ExtLookupComboBox|Representa um avançado controlo de busca (lookup) usa a QuantumGrid como seu control';


//    FcxIntl.QuantumGrid4.GridFilterRowInfoText                   := 'Faça click aqui para definir um filtro';
//    FcxIntl.QuantumGrid4.GridFilterApplyButtonCaption            := 'Aplicar filtro';

//    FcxIntl.QuantumGrid4.GridYesterday                           := 'Ontem';
//    FcxIntl.QuantumGrid4.GridToday                               := 'Hoje';
//    FcxIntl.QuantumGrid4.GridTomorrow                            := 'Amanhã';
//    FcxIntl.QuantumGrid4.GridLast30Days                          := 'Últimos 30 dias';
//    FcxIntl.QuantumGrid4.GridLast14Days                          := 'Últimos 14 dias';
//    FcxIntl.QuantumGrid4.GridLast7Days                           := 'Últimos 7 dias';
//    FcxIntl.QuantumGrid4.GridNext7Days                           := 'Próximos 7 dias';
//    FcxIntl.QuantumGrid4.GridNext14Days                          := 'Próximos 14 dias';
//    FcxIntl.QuantumGrid4.GridNext30Days                          := 'Próximos 30 dias';
//    FcxIntl.QuantumGrid4.GridLastTwoWeeks                        := 'Últimas 2 semanas';
//    FcxIntl.QuantumGrid4.GridLastWeek                            := 'Última semana';
//    FcxIntl.QuantumGrid4.GridThisWeek                            := 'Esta semana';
//    FcxIntl.QuantumGrid4.GridNextWeek                            := 'Próxima semana';
//    FcxIntl.QuantumGrid4.GridNextTwoWeeks                        := 'Próximas 2 semanas';
//    FcxIntl.QuantumGrid4.GridLastMonth                           := 'Último mês';
//    FcxIntl.QuantumGrid4.GridThisMonth                           := 'Este mês';
//    FcxIntl.QuantumGrid4.GridNextMonth                           := 'Próximo mês';
//    FcxIntl.QuantumGrid4.GridLastYear                            := 'Último ano';
//    FcxIntl.QuantumGrid4.GridThisYear                            := 'Este ano';
//    FcxIntl.QuantumGrid4.GridNextYear                            := 'Próximo ano';
//    FcxIntl.QuantumGrid4.GridPast                                := 'Passado';
//    FcxIntl.QuantumGrid4.GridFuture                              := 'Futuro';
//    FcxIntl.QuantumGrid4.GridMonthFormat                         := 'mmmm yyyy';
//    FcxIntl.QuantumGrid4.GridYearFormat                          := 'yyyy';

    FcxIntl.Navigator.NavigatorHint_First            := 'Primeiro registo';
    FcxIntl.Navigator.NavigatorHint_Prior            := 'Registo anterior';
    FcxIntl.Navigator.NavigatorHint_PriorPage        := 'Página anterior';
    FcxIntl.Navigator.NavigatorHint_Next             := 'Registro Seguinte';
    FcxIntl.Navigator.NavigatorHint_NextPage         := 'Página Seguinte';
    FcxIntl.Navigator.NavigatorHint_Last             := 'Último registo';
    FcxIntl.Navigator.NavigatorHint_Insert           := 'Inserir registo';
    FcxIntl.Navigator.NavigatorHint_Delete           := 'Eliminar registo';
    FcxIntl.Navigator.NavigatorHint_Edit             := 'Editar registo';
    FcxIntl.Navigator.NavigatorHint_Post             := 'Gravar';
    FcxIntl.Navigator.NavigatorHint_Cancel           := 'Cancelar';
    FcxIntl.Navigator.NavigatorHint_Refresh          := 'Actualizar dados';
    FcxIntl.Navigator.NavigatorHint_SaveBookmark     := 'Guardar posição';
    FcxIntl.Navigator.NavigatorHint_GotoBookmark     := 'Ir para posição guardada';
    FcxIntl.Navigator.NavigatorHint_Filter           := 'Filtrar datos';
    FcxIntl.Navigator.Navigator_DeleteRecordQuestion := 'Deseja eliminar este registo?';

//    FcxIntl.Editors4.EditInvalidRepositoryItem         := 'Elemento do repositório não é aceitável';
{ TODO : traduzir apartir daqui }
//    FcxIntl.Editors4.EditDateConvertError              := 'Erro a coverter data';
    FcxIntl.Editors4.EditNumericValueConvertError      := 'Erro a converter o valor numérico';
    FcxIntl.Editors4.EditPopupCircularReferencingError := 'Referência circular não permitida';
    FcxIntl.Editors4.EditPostError                     := 'Ocorreu um erro durante a gravação do valor de edição';
    FcxIntl.Editors4.EditTimeConvertError              := 'Erro a converter o valor de Tempo';
    FcxIntl.Editors4.EditValidateErrorText             := 'Valor inválido. Use a tecla ESCAPE para cancelar Câmbio';
    FcxIntl.Editors4.EditValueOutOfBounds              := 'Valor fora dos limites';
    FcxIntl.Editors4.EditCheckBoxChecked               := 'True';
    FcxIntl.Editors4.EditCheckBoxUnchecked             := 'False';
    FcxIntl.Editors4.RadioGroupDefaultCaption          := 'Grupo de botões Radio';
    FcxIntl.Editors4.TextTrue                          := 'True';
    FcxIntl.Editors4.TextFalse                         := 'False';
    FcxIntl.Editors4.BlobButtonOK                      := '&OK';
    FcxIntl.Editors4.BlobButtonCancel                  := '&Cancelar';
    FcxIntl.Editors4.BlobButtonClose                   := '&Fechar';
    FcxIntl.Editors4.BlobMemo                          := '(MEMO)';
    FcxIntl.Editors4.BlobMemoEmpty                     := '(memo)';
    FcxIntl.Editors4.BlobPicture                       := '(IMAGEM)';
    FcxIntl.Editors4.BlobPictureEmpty                  := '(imagem)';
    FcxIntl.Editors4.MenuItemCaptionCut                := 'Cor&tar';
    FcxIntl.Editors4.MenuItemCaptionCopy               := '&Copiar';
    FcxIntl.Editors4.MenuItemCaptionPaste              := '&Colar';
    FcxIntl.Editors4.MenuItemCaptionDelete             := '&Apagar';
    FcxIntl.Editors4.MenuItemCaptionLoad               := '&Ler...';
    FcxIntl.Editors4.MenuItemCaptionSave               := 'Guardar &Como...';
//    FcxIntl.Editors4.DatePopupNow                      := 'Agora';
//    FcxIntl.Editors4.DatePopupOK                       := 'Ok';
    FcxIntl.Editors4.DatePopupToday                    := 'Hoje';
    FcxIntl.Editors4.DatePopupClear                    := 'Limpar';
    FcxIntl.Editors4.DateError                         := 'Data inválida';
    FcxIntl.Editors4.DateToday                         := 'Hoje';
    FcxIntl.Editors4.DateYesterday                     := 'Ontem';
    FcxIntl.Editors4.DateTomorrow                      := 'Amanhã';
    FcxIntl.Editors4.DateSunday                        := 'Domingo';
    FcxIntl.Editors4.DateMonday                        := 'Segunda';
    FcxIntl.Editors4.DateTuesday                       := 'Terça';
    FcxIntl.Editors4.DateWednesday                     := 'Quarta';
    FcxIntl.Editors4.DateThursday                      := 'Quinta';
    FcxIntl.Editors4.DateFriday                        := 'Sexta';
    FcxIntl.Editors4.DateSaturday                      := 'Sábado';
    FcxIntl.Editors4.DateFirst                         := 'Primeiro';
    FcxIntl.Editors4.DateSecond                        := 'Segundo';
    FcxIntl.Editors4.DateThird                         := 'Terceiro';
    FcxIntl.Editors4.DateFourth                        := 'Quarto';
    FcxIntl.Editors4.DateFifth                         := 'Quinto';
    FcxIntl.Editors4.DateSixth                         := 'Sexto';
    FcxIntl.Editors4.DateSeventh                       := 'Sétimo';
    FcxIntl.Editors4.DateBOM                           := 'BOM';
    FcxIntl.Editors4.DateEOM                           := 'EOM';
    FcxIntl.Editors4.DateNow                           := 'Agora';
    FcxIntl.Editors4.CalcError                         := 'Erro';

//    FcxIntl.Editors4.HyperLinkDoubleSlash              := '//';
//    FcxIntl.Editors4.HyperLinkPrefix                   := 'http://';


    FcxIntl.Editors4.EditRepositoryBlobItem            := 'BlobEdit|Representa o editor de BLOB';
    FcxIntl.Editors4.EditRepositoryButtonItem          := 'ButtonEdit|Representa um control de edição com controlos incrustados';
    FcxIntl.Editors4.EditRepositoryCalcItem            := 'CalcEdit|Representa um control de edição com uma janela de calculadora';
    FcxIntl.Editors4.EditRepositoryCheckBoxItem        := 'CheckBox|Representa um control de caixa que permite seleccionar uma opção';
    FcxIntl.Editors4.EditRepositoryComboBoxItem        := 'ComboBox|Representa o editor da caixa Combo';
    FcxIntl.Editors4.EditRepositoryCurrencyItem        := 'CurrencyEdit|Representa um editor que permite a edição de valores monetários';
    FcxIntl.Editors4.EditRepositoryDateItem            := 'DateEdit|Representa um control de edição com um calendário desagregável';
    FcxIntl.Editors4.EditRepositoryHyperLinkItem       := 'HyperLink|Representa um editor de texto de Hiperligações';
    FcxIntl.Editors4.EditRepositoryImageComboBoxItem   := 'ImageComboBox|Representa um editor que mostra uma lista de imagens e texto numa janela';
    FcxIntl.Editors4.EditRepositoryImageItem           := 'Image|Representa um editor de imagens';
    FcxIntl.Editors4.EditRepositoryLookupComboBoxItem  := 'LookupComboBox|Representa uma caixa de busca';
    FcxIntl.Editors4.EditRepositoryMaskItem            := 'MaskEdit|Representa um control de edição genérico com máscara';
    FcxIntl.Editors4.EditRepositoryMemoItem            := 'Memo|Representa um control de edição que permite editar um Memo Data';
    FcxIntl.Editors4.EditRepositoryMRUItem             := 'MRUEdit|Representa um editor de texto mostrando a lista dos elementos mais recentemente usados (MRU)numa janela dropdown';
    FcxIntl.Editors4.EditRepositoryPopupItem           := 'PopupEdit|Representa um control com uma lista dropdown';
    FcxIntl.Editors4.EditRepositorySpinItem            := 'SpinEdit|Representa um editor de incrementos\decrementos (rotação)';
    FcxIntl.Editors4.EditRepositoryRadioGroupItem      := 'RadioGroup|Representa um grupo de botões de radio';
    FcxIntl.Editors4.EditRepositoryTextItem            := 'TextEdit|Representa um editor de texto de linha simples';
    FcxIntl.Editors4.EditRepositoryTimeItem            := 'TimeEdit|Representa um editor mostrando valores de tempo';

    FcxIntl.Editors4.RegExprLine                       := 'Linha';
    FcxIntl.Editors4.RegExprChar                       := 'Caracter';
    FcxIntl.Editors4.RegExprNotAssignedSourceStream    := 'Não se atribuiu a origem do Stream';
    FcxIntl.Editors4.RegExprEmptySourceStream          := 'Origem do Stream está vazio';
    FcxIntl.Editors4.RegExprCantUsePlusQuantifier      := 'O Quantificador '#39'+'#39'; não se pode aplicar aqui';
    FcxIntl.Editors4.RegExprCantUseStarQuantifier      := 'O Quantificador '#39'*'#39'; não se pode aplicar aqui';
    FcxIntl.Editors4.RegExprCantCreateEmptyAlt         := 'A Alternativa não deve estar vazia';
    FcxIntl.Editors4.RegExprCantCreateEmptyBlock       := 'O Block não pode estar vazio';
    FcxIntl.Editors4.RegExprIllegalSymbol              := 'Símbolo incorrecto '#39'%s'#39;
    FcxIntl.Editors4.RegExprIllegalQuantifier          := 'Quantificador incorrecto '#39'%s'#39;
    FcxIntl.Editors4.RegExprNotSupportQuantifier       := 'O Parâmetro quantificador não é suportado';
    FcxIntl.Editors4.RegExprIllegalIntegerValue        := 'Valor inteiro incorrecto';
    FcxIntl.Editors4.RegExprTooBigReferenceNumber      := 'Número de referência demasiado grande';
    FcxIntl.Editors4.RegExprCantCreateEmptyEnum        := 'Não pode criar uma enumeração vazia';
    FcxIntl.Editors4.RegExprSubrangeOrder              := 'O caracter inicial do Subrange deve ser menor que o final';
    FcxIntl.Editors4.RegExprHexNumberExpected0         := 'Espera-se um número Hexadecimal';
    FcxIntl.Editors4.RegExprHexNumberExpected          := 'Número Hexadecimal esperado mas foi encontrado '#39'%s'#39;
    FcxIntl.Editors4.RegExprMissing                    := 'Falta '#39'%s'#39;
    FcxIntl.Editors4.RegExprUnnecessary                := 'Desnecessário '#39'%s'#39;
    FcxIntl.Editors4.RegExprIncorrectSpace             := 'Espaço incorrecto depois de '#39'\'#39;
    FcxIntl.Editors4.RegExprNotCompiled                := 'Expressão regular não compilada';
    FcxIntl.Editors4.RegExprIncorrectParameterQuantifier := 'Quantificador do parâmetro incorrecto';
    FcxIntl.Editors4.RegExprCantUseParameterQuantifier   := 'O Quantificador do parâmetro não se pode aplicar aqui';
    FcxIntl.Editors4.MaskEditRegExprError                := 'Erros em expressões regulares:';
    FcxIntl.Editors4.MaskEditInvalidEditValue            := 'O valor de edição é inválido';
    FcxIntl.Editors4.MaskEditNoMask                      := 'Nenhum';
    FcxIntl.Editors4.MaskEditIllegalFileFormat           := 'Formato de ficheiro incorrecto';
    FcxIntl.Editors4.MaskEditEmptyMaskCollectionFile     := 'O aquivo de colecção de máscaras está vazio';
    FcxIntl.Editors4.MaskEditMaskCollectionFiles         := 'Aquivos de colecção de máscaras';

//    FcxIntl.Editors4.SpinEditInvalidNumericValue         := 'Número inválido';


    FcxIntl.Datacontroller.DataReadError                 := 'Erro na leitura de dados';
    FcxIntl.Datacontroller.DataWriteError                := 'Erro na escrita de dados (Stream)';
    FcxIntl.Datacontroller.DataItemExistError            := 'O Elemento já existe';
    FcxIntl.Datacontroller.DataRecordIndexError          := 'Índice do registro fora do intervalo';
    FcxIntl.Datacontroller.DataItemIndexError            := 'Índice do elemento fora do intervalo';
    FcxIntl.Datacontroller.DataProviderModeError         := 'A Operação não é suportada em modo de fornecedor (provider)';
    FcxIntl.Datacontroller.DataInvalidStreamFormat       := 'Origem de dados (Stream) inválida';
    FcxIntl.Datacontroller.DataRowIndexError             := 'Índice do elemento de linha fora do intervalo';
    FcxIntl.Datacontroller.DataCustomDataSourceInvalidCompare := 'Instrução GetInfoForCompare não implementada';
    FcxIntl.Datacontroller.DBDetailFilterControllerNotFound   := 'DetailFilterController não encontrado';
    FcxIntl.Datacontroller.DBNotInGridMode                := 'o controlador de dados não está em modo de Grid';
//    FcxIntl.Datacontroller.DBKeyFieldNotFound             := 'Campo da chave não encontrado';

    FcxIntl.Filter.FilterOperatorEqual                    := 'igual';
    FcxIntl.Filter.FilterOperatorNotEqual                 := 'não é igual';
    FcxIntl.Filter.FilterOperatorLess                     := 'é menor que';
    FcxIntl.Filter.FilterOperatorLessEqual                := 'é menor ou igual que';
    FcxIntl.Filter.FilterOperatorGreater                  := 'é maior que';
    FcxIntl.Filter.FilterOperatorGreaterEqual             := 'é maior ou igual que';
    FcxIntl.Filter.FilterOperatorLike                     := 'como';
    FcxIntl.Filter.FilterOperatorNotLike                  := 'não é como';
    FcxIntl.Filter.FilterOperatorBetween                  := 'entre';
    FcxIntl.Filter.FilterOperatorNotBetween               := 'não está entre';
    FcxIntl.Filter.FilterOperatorInList                   := 'está';
    FcxIntl.Filter.FilterOperatorNotInList                := 'não está';
    FcxIntl.Filter.FilterOperatorYesterday                := 'é ontem';
    FcxIntl.Filter.FilterOperatorToday                    := 'é hoje';
    FcxIntl.Filter.FilterOperatorTomorrow                 := 'é amanhã';
    FcxIntl.Filter.FilterOperatorLastWeek                 := 'é a última semana';
    FcxIntl.Filter.FilterOperatorLastMonth                := 'é o último mês';
    FcxIntl.Filter.FilterOperatorLastYear                 := 'é o ano passado';
    FcxIntl.Filter.FilterOperatorThisWeek                 := 'é esta semana';
    FcxIntl.Filter.FilterOperatorThisMonth                := 'é este mês';
    FcxIntl.Filter.FilterOperatorThisYear                 := 'é este ano';
    FcxIntl.Filter.FilterOperatorNextWeek                 := 'é a semana seguinte';
    FcxIntl.Filter.FilterOperatorNextMonth                := 'é o mês seguinte';
    FcxIntl.Filter.FilterOperatorNextYear                 := 'é o próximo ano';
    FcxIntl.Filter.FilterAndCaption                       := 'e';
    FcxIntl.Filter.FilterOrCaption                        := 'ou';
    FcxIntl.Filter.FilterNotCaption                       := 'não';
    FcxIntl.Filter.FilterBlankCaption                     := 'vazio';
    FcxIntl.Filter.FilterOperatorIsNull                   := 'é nulo';
    FcxIntl.Filter.FilterOperatorIsNotNull                := 'não é nulo';
    FcxIntl.Filter.FilterOperatorBeginsWith               := 'começa com';
    FcxIntl.Filter.FilterOperatorDoesNotBeginWith         := 'não começa com';
    FcxIntl.Filter.FilterOperatorEndsWith                 := 'termina com';
    FcxIntl.Filter.FilterOperatorDoesNotEndWith           := 'não termina com';
    FcxIntl.Filter.FilterOperatorContains                 := 'contém';
    FcxIntl.Filter.FilterOperatorDoesNotContain           := 'não contém';
    FcxIntl.Filter.FilterBoxAllCaption                    := '(Todos)';
    FcxIntl.Filter.FilterBoxCustomCaption                 := '(Personalizado...)';
    FcxIntl.Filter.FilterBoxBlanksCaption                 := '(Vazios)';
    FcxIntl.Filter.FilterBoxNonBlanksCaption              := '(NaoVazios)';
    FcxIntl.Filter.FilterBoolOperatorAnd                  := 'AND';
    FcxIntl.Filter.FilterBoolOperatorOr                   := 'OR';
    FcxIntl.Filter.FilterBoolOperatorNotAnd               := 'NOT AND';
    FcxIntl.Filter.FilterBoolOperatorNotOr                := 'NOT OR';
    FcxIntl.Filter.FilterRootButtonCaption                := 'Filtro';
    FcxIntl.Filter.FilterAddCondition                     := 'Agregar  &Condicão';
    FcxIntl.Filter.FilterAddGroup                         := 'Agregar &Grupo';
    FcxIntl.Filter.FilterRemoveRow                        := '&Remover linha';
    FcxIntl.Filter.FilterClearAll                         := 'Limpar &Tudo';
    FcxIntl.Filter.FilterFooterAddCondition               := 'prima o botão para adicionar uma nova condição';
    FcxIntl.Filter.FilterGroupCaption                     := 'aplica-se às seguintes circunstâncias';
    FcxIntl.Filter.FilterRootGroupCaption                 := '<raiz>';
    FcxIntl.Filter.FilterControlNullString                := '<vazio>';
    FcxIntl.Filter.FilterErrorBuilding                    := 'O filtro não pode ser construído da origem';
    FcxIntl.Filter.FilterDialogCaption                    := 'Filtro Personalizado';
    FcxIntl.Filter.FilterDialogInvalidValue               := 'Valor inválido';
    FcxIntl.Filter.FilterDialogUse                        := 'Usar';
    FcxIntl.Filter.FilterDialogSingleCharacter            := 'para representar um caracter simples';
    FcxIntl.Filter.FilterDialogCharactersSeries           := 'para representar uma série de caracteres';
    FcxIntl.Filter.FilterDialogOperationAnd               := 'e';
    FcxIntl.Filter.FilterDialogOperationOr                := 'ou';
    FcxIntl.Filter.FilterDialogRows                       := 'Mostrar linhas de:';
    FcxIntl.Filter.FilterControlDialogCaption             := 'Constructor do Filtro';
    FcxIntl.Filter.FilterControlDialogNewFile             := 'semnome.flt';
    FcxIntl.Filter.FilterControlDialogOpenDialogCaption   := 'Abrir um filtro existente';
    FcxIntl.Filter.FilterControlDialogSaveDialogCaption   := 'Gravar o filtro activo para o ficheiro';
    FcxIntl.Filter.FilterControlDialogActionSaveCaption   := '&Guardar como..';
    FcxIntl.Filter.FilterControlDialogActionOpenCaption   := '&Abrir...';
    FcxIntl.Filter.FilterControlDialogActionApplyCaption  := '&Aplicar';
    FcxIntl.Filter.FilterControlDialogActionOkCaption     := 'Aceitar';
    FcxIntl.Filter.FilterControlDialogActionCancelCaption := 'Cancelar';
    FcxIntl.Filter.FilterControlDialogFileExt             := 'flt';
    FcxIntl.Filter.FilterControlDialogFileFilter          := 'Filtros (*.flt)|*.flt';

    FcxIntl.GridPopupMenu.GridNone                        := 'Nenhum';
    FcxIntl.GridPopupMenu.GridSortColumnAsc               := 'Ordenar Ascendente';
    FcxIntl.GridPopupMenu.GridSortColumnDesc              := 'Ordenar Descendente';
    FcxIntl.GridPopupMenu.GridGroupByThisField            := 'Agrupar por este campo';
//    FcxIntl.GridPopupMenu.GridRemoveThisGroupItem         := 'Tirar do grupo';
//    FcxIntl.GridPopupMenu.GridClearSorting                := 'Não ordenar';

    FcxIntl.GridPopupMenu.GridGroupByBox                  := 'Caixa Agrupada por';
    FcxIntl.GridPopupMenu.GridAlignmentSubMenu            := 'Alinhamento';
    FcxIntl.GridPopupMenu.GridAlignLeft                   := 'Alinhamento à esquerda';
    FcxIntl.GridPopupMenu.GridAlignRight                  := 'Alinhamento à direita';
    FcxIntl.GridPopupMenu.GridAlignCenter                 := 'Alinhar centrado';
    FcxIntl.GridPopupMenu.GridRemoveColumn                := 'Remover esta coluna';
    FcxIntl.GridPopupMenu.GridFieldChooser                := 'Selector de campos';
    FcxIntl.GridPopupMenu.GridBestFit                     := 'Melhor distribuição';
    FcxIntl.GridPopupMenu.GridBestFitAllColumns           := 'Melhor distribuição (Todas as colunas)';
    FcxIntl.GridPopupMenu.GridShowFooter                  := 'Rodapé';
    FcxIntl.GridPopupMenu.GridShowGroupFooter             := 'Rodapé de grupo';
    FcxIntl.GridPopupMenu.GridSumMenuItem                 := 'Somar';
    FcxIntl.GridPopupMenu.GridMinMenuItem                 := 'Mínimo';
    FcxIntl.GridPopupMenu.GridMaxMenuItem                 := 'Máximo';
    FcxIntl.GridPopupMenu.GridCountMenuItem               := 'Contar';
    FcxIntl.GridPopupMenu.GridAvgMenuItem                 := 'Média';
    FcxIntl.GridPopupMenu.GridNoneMenuItem                := 'Nenhum';

    FcxIntl.GridExport.UnsupportedExport                  := 'Tipo de exportação não suportado: %1 ';
    FcxIntl.GridExport.StyleManagerKill                   := 'O Administrador de estilo esta a ser utilizado e não pode ser libertado neste momento';
    FcxIntl.GridExport.StyleManagerCreate                 := 'Não se pode criar o aministrador de estilos';
    FcxIntl.GridExport.ExportToHtml                       := 'Exportar a página Web (*.html)';
    FcxIntl.GridExport.ExportToXml                        := 'Exportar o documento XML (*.xml)';
    FcxIntl.GridExport.ExportToText                       := 'Exportar o formato de texto (*.txt)';
    FcxIntl.GridExport.EmptyExportCache                   := 'Cache de exportação vazio';
    FcxIntl.GridExport.IncorrectUnion                     := 'União de células incorrecta';
    FcxIntl.GridExport.IllegalWidth                       := 'Tamanho de coluna inválido';
    FcxIntl.GridExport.InvalidColumnRowCount              := 'Contagem de coluna ou Linha inválida';
    FcxIntl.GridExport.IllegalHeight                      := 'Altura incorrecta';
    FcxIntl.GridExport.InvalidColumnIndex                 := 'O índice da coluna %d está fora dos limites';
    FcxIntl.GridExport.InvalidRowIndex                    := 'O índice de linha %d está fora dos limites';
    FcxIntl.GridExport.InvalidStyleIndex                  := 'Índice de estilo %d inválido';
    FcxIntl.GridExport.ExportToExcel                      := 'Exportar o MS Excel (*.xls)';
    FcxIntl.GridExport.WorkbookWrite                      := 'Erro a escrever o ficheiro XLS';
    FcxIntl.GridExport.InvalidCellDimension               := 'Dimensão da célula inválida';
    FcxIntl.GridExport.BoolTrue                           := 'True';
    FcxIntl.GridExport.BoolFalse                          := 'False';


    FcxIntl.Translate.cxLibrary      := True;
    FcxIntl.Translate.PageControl2   := True;
    FcxIntl.Translate.QuantumGrid4   := True;
    FcxIntl.Translate.Editors4        := True;
    FcxIntl.Translate.Datacontroller := True;
    FcxIntl.Translate.Filter         := True;
    FcxIntl.Translate.GridPopupMenu  := True;
    FcxIntl.Translate.GridExport     := True;
    FcxIntl.Translate.Navigator      := True;

    FcxIntl.Connected:=true;

end;


end.


