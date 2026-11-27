program Project1;
 //created by Gallamov Ruslan copyright ® 15.08.2019
uses
 {FastMM4,}Windows,KOL,_Hint,Messages,
 Unit_Act in 'Unit_Act.pas',
 //Conrtol_Options in 'Conrtol_Options.pas', //Опции управления внешний вид надписей и так далее;
 KOLMHFontDialog in 'KOLMHFontDialog.pas';
  {$R *.res}
  {$R StyleXP.RES}

//===Для подсказок ===
var
hHint : HWND; // Хэндл для -> ИнфоНадпись
hHint1: HWND; //Хэндл для -> Для Кнопка Увеличения уровня вложенности
hHint2: HWND; //Хэндл для -> Кнопка Добавления из теста "ссылки на рисунок"
hHint3: HWND; //Хэндл для -> Кнопка Удаления из теста "ссылки на рисунок"
hHint4: HWND; //Хэндл для -> Кнопка "Добавить Ответ в вопрос"
hHint5: HWND; //Хэндл для -> Кнопка "Удалить Ответ в вопросе"
hHint6: HWND; //Хэндл для -> Кнопка "Редактировать 'текущий' ответ"
hHint7: HWND; //Хэндл для -> Кнопка "Добавить новый вопрос"
//====================
//hHint8: HWND; //Хэндл для -> Кнопка "Вызов формы назначения баллов и интерпритация"
//--------------------
{Вызов окна Опции}
Win_Options: PControl; //Форма окна опции
lbl: PControl; //Надпись для демострации шрифта
procedure HintsOff;
begin
// Уничтожает все хинты связанные с переменной hHint:
 if hHint<>0 then DestroyHint(hHint) else exit;
 if hHint1<>0 then  DestroyHint(hHint1) else exit;
 if hHint2<>0 then  DestroyHint(hHint2) else exit;
 if hHint3<>0 then  DestroyHint(hHint3) else exit;
 if hHint4<>0 then  DestroyHint(hHint4) else exit;
 if hHint5<>0 then  DestroyHint(hHint5) else exit;
 if hHint6<>0 then  DestroyHint(hHint6) else exit;
 if hHint7<>0 then  DestroyHint(hHint7) else exit
end;

{Вызов формы редактирования и создания готового вопроса}
procedure NewRedQForm; //Форма для редактирования и создания нового вопроса
var j:integer;
   // StrQuestion:String;

begin
Form1_EditQst:=NewForm(applet,'Редактирование вопроса').SetSize( 596,515  ).CenterOnParent;

Form1_EditQst.Style := Form1_EditQst.Style and not (WS_MINIMIZEBOX or WS_MAXIMIZEBOX);//отключаем кнопку раскрыть и минимизировать
//ввод вопроса
EB_Q := NewEditBox( Form1_EditQst, [eomultiline,eoNoHScroll] ).SetAlign(caTOP);//SetPosition( 68, 18).SetSize( 282,40);
//EB_Q.Text:= 'Введите Вопрос!';
EB_Q.Color := clWindow;
//********************************EV
EB_Q.OnChange:=TonEvent(MakeMethod(nil,@Unit_Act.EB_Q_text_Change));
//Ввод ответа
EB_Otvet := NewEditBox( Form1_EditQst, [eomultiline,eoNoHScroll] ).SetAlign(caTOP);//SetPosition( 68, 18).SetSize( 282,40);
EB_Otvet.SetClientSize(0,50);
//EB_Otvet.Text:= 'Введите ответ!';
EB_Otvet.Color := clWindow;
//кнопка добавить
{$R Form1_BitBtn2.res}
BtAdd_Otvet := NewBitBtn( Form1_EditQst, ' + Ответ', [  ],
 glyphLeft, LoadBmp( hInstance, 'BITBTN2_BITMAP', Form1_EditQst ), 1 )
 .placeunder.SetAlign ( caLeft );//placeunder.SetSize( 128, 22 );SetPosition( 70, 72 ).;AutoSize(true)
BtAdd_Otvet.Color := TColor(clBtnFace);
BtAdd_Otvet.SetSize( 75, 0 );
hHint4  := CreateHint (0, 0, '');
Hint(hHint4, BtAdd_Otvet,'Кнопка "Добавить Ответ в вопрос" ');

BtAdd_Otvet.TextShiftX := 1;
BtAdd_Otvet.TextShiftY := 1;
//*********************************EV
BtAdd_Otvet.OnClick:=TonEvent(MakeMethod(nil,@Unit_Act.BtAdd_Otvet_click));
{$R Form1_BitBtn1.res}
BtOtvetDel := NewBitBtn( Form1_EditQst, '- Удалить', [  ],
 glyphLeft, LoadBmp( hInstance, 'BITBTN1_BITMAP', Form1_EditQst  ), 1 )
 .placeunder.SetAlign ( caLeft );//.placeRight.SetSize( 122, 22 );
BtOtvetDel.SetSize( 85, 0 );

BtOtvetDel.Color := TColor(clBtnFace);
BtOtvetDel.TextShiftX := 1;
BtOtvetDel.TextShiftY := 1;
hHint5  := CreateHint (0, 0, '');
Hint(hHint5, BtOtvetDel,'Кнопка "Удалить Ответ в вопросе" '+#13+
          ' Сперва необходиом выбрать "Ответ"');
//*********************************EV
BtOtvetDel.OnClick:=TonEvent(MakeMethod(nil,@Unit_Act.BtOtvetDel_click));
{$R Form1_BitBtn3.res}
if GlobalFlagEdit then
  begin
          Bt_A_Replace:= NewBitBtn( Form1_EditQst, 'Редакт-ть', [  ],
           glyphLeft, LoadBmp( hInstance, 'BITBTN3_BITMAP', Form1_EditQst ), 1 )
          .placeunder.SetAlign ( caLeft ); //.placeRight.SetSize( 70, 22 );
          Bt_A_Replace.SetSize( 85, 0 );
          hHint6  := CreateHint (0, 0, '');
          Hint(hHint6, Bt_A_Replace,'Кнопка "Редактировать текущий ответ" '+#13+
          ' Сперва необходиом выбрать "Ответ"');
          Bt_A_Replace.TextShiftX := 1;
          Bt_A_Replace.TextShiftY := 1;
          //*********************************EV
          Bt_A_Replace.OnClick:=TonEvent(MakeMethod(nil,@Unit_Act.Bt_A_Replace_click));
  end;
{$R Form1_Bt_Q_Ready.res}
Bt_Q_Ready := NewBitBtn( Form1_EditQst, 'Готово', [  ],
 glyphLeft, LoadBmp( hInstance, 'BT_READY_BITMAP', Form1_EditQst ), 1 )
.placeunder.SetAlign ( caLeft ); //.placeRight.SetSize( 70, 22 );
Bt_Q_Ready.SetSize( 75, 0 );
hHint7  := CreateHint (0, 0, '');
Hint(hHint7, Bt_Q_Ready,'Кнопка "Добавить новый вопрос"');

Bt_Q_Ready.TextShiftX := 1;
Bt_Q_Ready.TextShiftY := 1;
//*********************************EV
Bt_Q_Ready.OnClick:=TonEvent(MakeMethod(nil,@Unit_Act.Bt_Q_Ready_click));

Bt_Add_Pic:= NewButton( Form1_EditQst, '+ рисунок' ).placeunder.SetAlign ( caRight );
Bt_Add_Pic.SetSize( 75, 22 );

hHint2  := CreateHint (0, 0, '');
Hint(hHint2, Bt_Add_Pic,'Кнопка Добавления в тест "ссылки на рисунок"');
//Bt_Add_Pic.SetClientSize(150, 22 );
//*********************************EV
Bt_Add_Pic.OnClick:=TonEvent(MakeMethod(nil,@Unit_Act.Bt_Add_Pic_Click));

Bt_Del_Pic:= NewButton( Form1_EditQst, '- рисунок' ).placeunder.SetAlign ( caRight );
Bt_Del_Pic.SetSize( 75, 22 );
hHint3  := CreateHint (0, 0, '');
Hint(hHint3, Bt_Del_Pic,'Кнопка Удаления из теста "ссылки на рисунок"');
//*********************************EV
Bt_Del_Pic.OnClick:=TonEvent(MakeMethod(nil,@Unit_Act.Bt_Del_Pic_Click));

Btn_Change_PicState:= NewButton( Form1_EditQst,'^').placeunder.SetAlign ( caRight );
Btn_Change_PicState.SetSize(20,0);
hHint1 := CreateHint (0, 0, '');
Hint(hHint1, Btn_Change_PicState,'Изменяет уровень вложенности папок с картинками');
//hHint1 := CreateHint (1, 1, 'Изменяет уровень вложенности папок с картинками');
//Hint(hHint1,Btn_Change_PicState,' ');
//*********************************EV
Btn_Change_PicState.OnClick:=TonEvent(MakeMethod(nil,@Unit_Act.Btn_Change_PicState_Click));

Info_PicState_Label:= NewLabel(  Form1_EditQst, '1' ).placeunder.SetAlign ( caRight );
Info_PicState_Label.SetSize(20,0);
hHint  := CreateHint (0, 0, '');
Hint(hHint, Info_PicState_Label, 'Уровень вложенности папок с картинками'
+#13+' 1 - уровень, 2 - уровня');

Panel_Puth_Text := NewPanel( Form1_EditQst , esRaised ).placeunder.SetSize( 0, 30 ).SetAlign (caBottom );
Puth_Text := NewEditBox( Panel_Puth_Text, [  ] ).SetAlign ( caClient );
Puth_Text.Text := 'Путь к рисунку';
Puth_Text.Color := TColor(clWindow);
Btn_OK_Puth_Text := NewButton( Panel_Puth_Text, '...' ).SetAlign ( caRight ).SetSize( 80, 0 );
//*********************************EV
Btn_OK_Puth_Text.OnClick:=TonEvent(MakeMethod(nil,@Unit_Act.Btn_OK_Get_Puth_Click));
//лист вью для ответов
QuestionCheckList:=newlistview(Form1_EditQst,lvsDetailNoHeader,[lvoNoScroll,lvoCheckBoxes,lvoEditLabel],nil,nil,nil).SetAlign(caBottom);//SetPosition(12,102).SetSize(332,134);
//*********************************EV
QuestionCheckList.OnMouseDown := TOnMouse(MakeMethod(nil, @Unit_Act.QuestionCheckList_MouseDown));

if GlobalFlagEdit then
              begin
                if QuestionTreeView.TVSelected=0 then exit;

                index:=QuestionTreeView.TVSelected;
                 //Запоминаю номер текущего вопроса
                // Current_Edit_num_Q:= PQuestion(QuestionTreeView.TVItemData[index]).Name;//Параметры должны быть идентичны
                // Current_Edit_num_Q:= kol.Parse(Current_Edit_num_Q,#32);
                //заполяю EB_Q.text текущим вопросом
                         EB_Q.text:=PQuestion(QuestionTreeView.TVItemData[index]).Name;
                //очищаю список вариантов ответов в окне редактирования
                QuestionCheckList.Clear;

                //заполняю варианты ответов, если они есть
                //QuestionCheckList.LVColAdd('Colum1', taLeft, (ResultView.Width - 4));
                QuestionCheckList.LVColAdd('colum1',taleft,(QuestionCheckList.Width+350));

                for j:=0 to  PQuestion(QuestionTreeView.TVItemData[index]).ResultCount-1 do begin
                QuestionCheckList.LVItemAdd(PQuestion(QuestionTreeView.TVItemData[index]).ResiltText[j]);

                if  PQuestion(QuestionTreeView.TVItemData[index]).ResiltValue[j]=true then
                QuestionCheckList.LVItemStateImgIdx[j]:=2;
                                                                                              end;
                end;



Form1_EditQst.Show
end;

//procedure QuestionTreeView1Click(Sender: PObj );
//begin
//end
{Новый вопрос}
procedure Toolbar_Add_NewQClick(Sender: Pobj; BtnID: Integer);
begin
GlobalFlagEdit:=False;
//Выставляем флаг в режим создания новых вопросов
NewRedQForm
end;
{'Редактировать вопрос'}
procedure Toolbar_Edit_QClick(Sender: PObj; BtnID: Integer);
begin
GlobalFlagEdit:=True;
//Выставляем флаг в режим редактирования вопросов
NewRedQForm
end;
procedure QuestionTreeView1MouseDblClk(Sender: PControl);
begin
Toolbar_Edit_QClick(Sender,1)
//TOnToolbarButtonClick(MakeMethod(nil,@Toolbar_Edit_QClick)
//NewRedQForm
end;
Procedure Form1_Main_Form_Close(Sender: PObj; var Accept: Boolean);
begin

end;
{Изменение размеров главной формы при раскрытий окна}
procedure Form1_Main_form_ReSize(Sender: PControl);
begin

 QuestionTreeView.Width:= Form1_Main.form.Width div 2;

end;
Procedure Form1_Main_Form_Destroy(Sender: PControl);
begin
// if Form1_EditQst <> nil then Form1_EditQst.Free;
 // HintsOff;

 // Form1_Main := nil;
//
// if Form1_Main.Panel1 <> nil then Form1_Main.Panel1.Free;
// if Form1_Main.Panel2 <> nil then Form1_Main.Panel2.Free;
//
// if Form1_Main.Toolbar2  <>  nil then Form1_Main.Toolbar2.free;
// if Form1_Main.ToolbarUnder <> nil then Form1_Main.ToolbarUnder.Free;
// if Form1_Main.Splitter1 <> nil then Form1_Main.Splitter1.Free;
// if Form1_Main.ImageList3 <> nil then Form1_Main.ImageList3.Destroy;
 
end;
{Вызов окна настройки параметров всего редактора}
//-+-+-+-+ И его методы
procedure Win_Options_Close(Sender: PObj; var Accept: Boolean);
begin
 Form1_Main.OptBtn.Focused:=true
end;
procedure DoMHFontClick(Dummy,Sender: PObj);
var fd: PMHFontDialog;
begin
 fd := NewMHFontDialog(Form1_Main.form);

 fd.options :=  fd.options + [fdEffects, fdInitFont];

 fd.InitFont.Assign(lbl.font);
 //fd.InitFont.Assign(QuestionLabel.font);
 if fd.Execute then begin
   lbl.Font.assign(fd.Font);
   //QuestionLabel.Font.Assign(fd.Font);
       Form1_Main.Form.Font.Assign(fd.Font);
                    end;
 fd.Free;
end;
{Метод передачи настроек шрифта для-> "Варианты Ответов"  }
procedure DoMHFont_Ansers_Click(Dummy,Sender: PObj);
var fd_A: PMHFontDialog;
begin
 fd_A := NewMHFontDialog(Form1_Main.form);

 fd_A.options :=  fd_A.options + [fdEffects, fdInitFont];

 fd_A.InitFont.Assign(lbl.font);
 fd_A.InitFont.Assign(QuestionCheckList.font);
 if fd_A.Execute then begin
   lbl.Font.assign(fd_A.Font);
   QuestionCheckList.font.Assign(fd_A.Font);
   QuestionCheckList.LVTextColor:=fd_A.Font.Color;
                    end;
 fd_A.Free;
end;
{Метод возврат настройек по умолчанию}
procedure Default_Click(Dummy,Sender: PObj);
begin
//Form.Font.FontName
with Form1_Main.Form.Font^ do begin
//QuestionLabel.font.Assign(Form.Font);
//QuestionCheckList.font.Assign(Form.Font);
                    end;
// QuestionCheckList.Font.FontName := 'MS Sans Serif';
// QuestionCheckList.Font.FontCharset := 0;
// QuestionCheckList.LVTextColor:=clblack;
//**********************************************************
 //Obt[g].Font.fontStyle:=Obt[g].Font.fontStyle+[fsBold];//жирный
//Obt[g].Font.fontStyle:=Obt[g].Font.fontStyle+[fsItalic];//курсив
//Obt[g].Font.fontStyle:=Obt[g].Font.fontStyle+[fsUnderline];//подчёркнутый
//Obt[g].Font.fontStyle:=Obt[g].Font.fontStyle+[fsStrikeOut];//зачёркнутый
end;
{Метод сохранить текущие настройки}
procedure btn_SaveMature_Click(Dummy,Sender: PObj);
var
    file_Font:pstrlist;
//-------------------
begin
file_Font:= NewStrList;
//----- Read params -----
//Ini_Obj_Font1.Assign(lbl.font);
{file_Font.Add(QuestionLabel.font.FontName); //  lbl.font.Name
file_Font.Add(Int2Str(QuestionLabel.font.Color));
file_Font.Add(Int2Str(QuestionLabel.font.FontHeight));
if fsBold in QuestionLabel.font.fontStyle then file_Font.Add('fsBold ');
if fsItalic in QuestionLabel.font.fontStyle then file_Font.Items[3]:=
file_Font.Items[3]+'fsItalic ';

if fsUnderline in QuestionLabel.font.fontStyle then file_Font.Items[3]:=
file_Font.Items[3]+'fsUnderline ';

if fsStrikeOut in QuestionLabel.font.fontStyle then file_Font.Items[3]:=
file_Font.Items[3]+'fsStrikeOut';

file_Font.Add(int2str(QuestionLabel.font.FontCharset));//4
//=============================================
//Ini_Obj_Font2.Assign(QuestionCheckList.Font);
file_Font.Add(QuestionCheckList.Font.FontName); //  QuestionLabel.font.Name  5
file_Font.Add(Int2Str(QuestionCheckList.LVTextColor));//6
file_Font.Add(Int2Str(QuestionCheckList.font.FontHeight));//7

if fsBold in QuestionCheckList.font.fontStyle then file_Font.Add('fsBold '); //8
if fsItalic in QuestionCheckList.font.fontStyle then file_Font.Items[8]:=
file_Font.Items[8]+'fsItalic ';

if fsUnderline in QuestionCheckList.font.fontStyle then file_Font.Items[8]:=
file_Font.Items[8]+'fsUnderline ';

if fsStrikeOut in QuestionCheckList.font.fontStyle then file_Font.Items[8]:=
file_Font.Items[8]+'fsStrikeOut';
file_Font.Add(int2str(QuestionCheckList.font.FontCharset));

//.LVTextColor:=cQuestionLabelack;
//----- Save to file ----
file_Font.SaveToFile(GetStartDir +'Obj_Font_Params');  }
file_Font.Free;     
end;
procedure btn_LoadMature_Click(Dummy,Sender: PObj);
var
    file_Font:pstrlist;
//-------------------
begin
file_Font:= NewStrList;
//----- Read params -----
//.LVTextColor:=cQuestionLabelack;
//----- Save to file ----
{file_Font.LoadFromFile(GetStartDir +'Obj_Font_Params');
QuestionLabel.font.FontName:=file_Font.Items[0]; //  QuestionLabel.font.Name
QuestionLabel.font.Color:=Str2int(file_Font.Items[1]);
QuestionLabel.font.FontHeight:=Str2int(file_Font.Items[2]);
if pos('fsBold',file_Font.Items[3])<>0 then QuestionLabel.font.fontStyle:=QuestionLabel.font.fontStyle+[fsBold];
if pos('fsItalic',file_Font.Items[3])<>0 then QuestionLabel.font.fontStyle:=QuestionLabel.font.fontStyle+[fsItalic];
if pos('fsUnderline',file_Font.Items[3])<>0 then QuestionLabel.font.fontStyle:=QuestionLabel.font.fontStyle+[fsUnderline];
if pos('fsStrikeOut',file_Font.Items[3])<>0 then QuestionLabel.font.fontStyle:=QuestionLabel.font.fontStyle+[fsStrikeOut];
QuestionLabel.font.FontCharset:=Str2int(file_Font.Items[4]);
//=============================================
QuestionCheckList.font.FontName:=file_Font.Items[5]; //  QuestionLabel.font.Name
QuestionCheckList.LVTextColor:=Str2int(file_Font.Items[6]);
QuestionCheckList.font.FontHeight:=Str2int(file_Font.Items[7]);
if pos('fsBold',file_Font.Items[8])<>0 then QuestionCheckList.font.fontStyle:=
QuestionCheckList.font.fontStyle+[fsBold];
if pos('fsItalic',file_Font.Items[8])<>0 then QuestionCheckList.font.fontStyle:=
QuestionCheckList.font.fontStyle+[fsItalic];
if pos('fsUnderline',file_Font.Items[8])<>0 then QuestionCheckList.font.fontStyle:=
QuestionCheckList.font.fontStyle+[fsUnderline];
if pos('fsStrikeOut',file_Font.Items[8])<>0 then QuestionCheckList.font.fontStyle:=
QuestionCheckList.font.fontStyle+[fsStrikeOut];
QuestionCheckList.font.FontCharset:=Str2int(file_Font.Items[9]);   }
file_Font.Free;
 Form1_Main.Form.StatusText[1]:= pchar('Настройки шфита изменены');
Win_Options.Close
end;

{Метод для кнопки применить}
procedure UseIt_Click(Dummy,Sender: PObj);
begin
 // Win_Options.Close
end;
procedure WinOptConrols_BtnClick (Sender: PControl);
  var GroupBox: PControl;//котейнер для других контролов
btn_QLabel: PControl; //Кпопка для изменения настройек шрифта -> "Надписи вопроса" в данном тесте
btn_Ansers: PControl; //Кнопка для изменения настройек шрифта -> "Надписей ответов" в данном тесте
btn_Default: PControl; //Сброс настрок до "По умолчанию"
//btn_UseIt:   PControl; //Кнопка применить
btn_SaveMature: PControl; //Кнопка Сохранить настройки
btn_LoadMature: PControl; //Кнопка Загрузить настройки
begin
   Win_Options:= NewForm(Form1_Main.Form,'Окно '+#34+'Опции Контролов'+#34+' в разработке ...');
//   SetClientSize(GetSystemMetrics(SM_CXSCREEN),
//   GetSystemMetrics(SM_CXSCREEN));
//   Win_Options.Font.FontName := 'MS Sans Serif';
//   Win_Options.Font.FontCharset := 0;
   Win_Options.Font.FontName:='Times New Roman';
   Win_Options.Font.FontHeight:=-16;

   Win_Options.OnClose:=TOnEventAccept(MakeMethod(nil,@Win_Options_Close));
//   Win_Options.Margin:=0;
   Win_Options.SetClientSize( 596, 295  ).CenterOnParent;
   GroupBox:= NewGroupBox(Win_Options, ' Настройка надписи '+#34+'Вопрос'+#34 ).
   setalign( caClient );

   Lbl := NewLabel(GroupBox,' Образец "Изменяемой Надписи"  ').AutoSize(True).ResizeParentRight;
   Lbl.Top:= 35;
   btn_QLabel := NewButton(GroupBox,' Изменить -> настройки шрифта для -> "Надпись вопрос" ...').AutoSize(true).PlaceUnder.ResizeParentBottom;
   btn_QLabel.Top:= 70;
   btn_QLabel.OnClick := TOnEvent(MakeMethod(nil, @DoMHFontClick));

   btn_Ansers := NewButton(GroupBox,' Изменить -> настройки шрифта для -> "Надписей ответов" ...').AutoSize(true).PlaceUnder.ResizeParentBottom;
   btn_Ansers.Top:= 110;
   btn_Ansers.OnClick := TOnEvent(MakeMethod(nil, @DoMHFont_Ansers_Click));

   btn_Default := NewButton(GroupBox,' По умолчанию ').AutoSize(true).PlaceUnder.ResizeParentBottom;
   btn_Default.Top:= 150;
   btn_Default.OnClick := TOnEvent(MakeMethod(nil, @Default_Click));

  { btn_UseIt := NewButton(GroupBox,' Применить ').AutoSize(true).PlaceUnder;
   btn_UseIt.left:= GroupBox.Width -135;
   btn_UseIt.Top:= 210; }

   btn_SaveMature:= NewButton(GroupBox,' Сохранить текущие настройки ').AutoSize(true).PlaceUnder.ResizeParentBottom;
   btn_SaveMature.Top:= 190;
   btn_SaveMature.Left:= 5;
   btn_SaveMature.OnClick := TOnEvent(MakeMethod(nil, @btn_SaveMature_Click));

   btn_LoadMature:= NewButton(GroupBox,' Задать из подборки  ').AutoSize(true).PlaceUnder.ResizeParentBottom;
   btn_LoadMature.Top:= 230;
   btn_LoadMature.Left:= 5;
   btn_LoadMature.OnClick := TOnEvent(MakeMethod(nil, @btn_LoadMature_Click));
   //btn_UseIt.PlaceRight;
   //btn_UseIt.OnClick := TOnEvent(MakeMethod(nil, @UseIt_Click));
   Win_Options.Show
end;

{Вызов главной формы}
procedure NewForm1(var Result: PForm1; AParent: PControl);
begin
 New(Result, Create);
 with Result^ do
 begin
   Form := NewForm(AParent, 'Новый редакто'+#39+'р');
   Form.Add2AutoFree(Result);
   Applet := Form;
   Form.SetClientSize(582, 498).CenterOnParent; //Form.SetClientSize( 576, 498 );
  // Form.Font.FontName := 'Times NewRoman';
  // Form.Font.FontHeight := -14;
   Form.Font.FontName := 'MS Sans Serif';
  // Form.Font.FontCharset := 0;
   Form.OnResize := TonEvent(MakeMethod(nil,@Form1_Main_form_ReSize)); //OnMaximize
   Form.OnClose := TOnEventAccept(MakeMethod(nil,@Form1_Main_Form_Close));
   Form.OnDestroy := TonEvent(MakeMethod(nil,@Form1_Main_Form_Destroy));
   //Form.OnClose := TOnEventAccept(MakeMethod(nil,@Unit_Act.Close_Main_form));
   {$R Form1_Toolbar2.res}
   Toolbar2 := NewToolbar( Result.Form, caTop, [], LoadMappedBitmapEx(Toolbar2, hInstance,  'FORM1_IMAGELIST1',
    [ clFuchsia, Color2RGB( clBtnFace ) ] ),
    //[ 'New Q', 'Red Q', 'Del Q', 'Wiz Tst', 'Opn Tst', 'Save Tst', '-', 'Exit','-','Reset' ],
    [ 'Нов В', 'Ред В', 'Удл В', 'Нов', 'Откр', 'Сохр', '-', 'Выход','-','Нач Уст' ],
    [ 0, 1, 2, 3, 4, 5, -2, 6,-2, 7]  ).SetAlign ( caTop );
ToolbarSetTooltips( Toolbar2,Toolbar2.TBIndex2Item( 0 ),
[ 'Новый вопрос',
  'Редактировать вопрос',
  'Удалить вопрос',
  'Задать имя нового теста',
  'Открыть тест',
  'Сохранить тест',
  '',
  'Выход',
  '',
  'Сброс всех настроек'+#13#10+'Выгрузка текущего теста' ] );
  // Toolbar2.OnTBClick:=TonEvent(MakeMethod(nil,@DoWorkToolBar2));
   Toolbar2.TBAssignEvents( 0, [
   TOnToolbarButtonClick(MakeMethod(nil,@Toolbar_Add_NewQClick)), // Добавить новый вопрос
   TOnToolbarButtonClick(MakeMethod(nil,@Toolbar_Edit_QClick)),  // Редактировать вопрос
   TOnToolbarButtonClick(MakeMethod(nil,@Unit_Act.Toolbar_Del_QClick)),  // Удалить вопрос
   TOnToolbarButtonClick(MakeMethod(nil,@Unit_Act.Toolbar_Set_NamePClick)), // Задать имя для Теста
    TOnToolbarButtonClick(MakeMethod(nil,@Unit_Act.Toolbar_OpenTestClick)), // Открыть Тест
    TOnToolbarButtonClick(MakeMethod(nil,@Unit_Act.Toolbar_SaveTestClick)), // Сохранить Тест
    nil,
    TOnToolbarButtonClick(MakeMethod(nil,@Unit_Act.Toolbar_CloseAppClick)),//Закрыть редактор
   nil,
   TOnToolbarButtonClick(MakeMethod(nil,@Unit_Act.Toolbar_ResetClick)) ] ); //Сброс текущего теста
  // Toolbar2.OnClick := TonEvent(MakeMethod(nil,@Hide_Toolbar2));
 //ToolbarSetTooltips( Toolbar2,Toolbar2.TBIndex2Item( 0 ), [ 'Новый', 'редак-ть', 'Удалить', 'Сохранить', '','Выход' ] );
{$R OneToolbar.res}
 ToolbarUnder := NewToolbar( Result.Form, caTop, [tboFlat],0, [ '','' ], [ 0,1] ).SetAlign ( caTop );
 ToolbarUnder.TBAddBitmap( LoadMappedBitmapEx( ToolbarUnder , hInstance, 'ONEBALL', [ clFuchsia, Color2RGB( clBtnFace ) ] ) );
 ToolbarUnder.TBBtnImgWidth := 16;
 ToolbarSetTooltips(  ToolbarUnder, ToolbarUnder.TBIndex2Item( 0 ),
[ 'Кнопка "Вызов формы назначения баллов и интерпритация"']);

 ToolbarUnder.TBAssignEvents( 0, [ TOnToolbarButtonClick(MakeMethod(nil,
 @Unit_Act.ToolbarUnder_BntClick)) ] );

 {$R LangTB.res}
 ToolbarUnder.TBAddBitmap( LoadMappedBitmapEx( ToolbarUnder , hInstance, 'GLOBAL_LANG', [ clFuchsia, Color2RGB( clBtnFace ) ] ) );
 ToolbarUnder.TBBtnImgWidth := 16;
 ToolbarSetTooltips(  ToolbarUnder, ToolbarUnder.TBIndex2Item( 1 ),
[ 'Кнопка "Смена языка"']);

ToolbarUnder.TBAssignEvents( 1, [ TOnToolbarButtonClick(MakeMethod(nil,
 @Unit_Act.ToolbarUnder_LangClick)) ] );

//Кнопка для редактирования опции проекта
   //Точнее Шрифт в проекте!)
   {$R Form1_OptBtn.res}
    OptBtn:= NewBitBtn( ToolbarUnder, '', [ bboNoBorder, bboNoCaption ],
     glyphTop, LoadBmp( hInstance, 'OPTBTN_BITMAP', Result ), 0 ).
    SetAlign ( caRight );//.LikeSpeedButton;
    OptBtn.TextShiftX := 1;
    OptBtn.TextShiftY := 1;

    //OptBtn.OnClick := Result.OptBtnClick;
OptBtn.OnClick:=TonEvent(MakeMethod(nil,@WinOptConrols_BtnClick));

// hHint8  := CreateHint (0, 0, '');
//Hint(hHint8, ToolbarUnder,'Кнопка "Вызов формы назначения баллов и интерпритация"');
//NewToolbar( Result.Form, caTop, [], LoadMappedBitmapEx(ToolbarUnder, hInstance,  'ONEBALL',
//    [ clFuchsia, Color2RGB( clBtnFace ) ] ),
//    //[ 'New Q', 'Red Q', 'Del Q', 'Wiz Tst', 'Opn Tst', 'Save Tst', '-', 'Exit','-','Reset' ],
//    [ 'Нов В', 'Ред В', 'Удл В', 'Нов', 'Откр', 'Сохр', '-', 'Выход','-','Нач Уст' ],
//    [ 0, 1, 2, 3, 4, 5, -2, 6,-2, 7]  ).SetAlign ( caTop );

ImageList3 := NewImageList(  Form );
ImageList3.Colors := ilcColor24;
ImageList3.ImgWidth := 16;
ImageList3.ImgHeight := 16;
      {$R Form1_ImageList3.res}
ImageList3.AddMasked( LoadBmp( hInstance, 'FORM1_IMAGELIST3', ImageList3 ), clFuchsia );
QuestionTreeView := NewTreeView( Form, [tvoLinesRoot,tvoDragDrop ], ImageList3, nil ).SetAlign(caLeft);//SetPosition(2, 34 ).SetSize( 150,246);{.SetAlign ( caLeft )}
QuestionTreeView.Color := TColor(clWindow);
//***********************************************************************************
//QuestionTreeView.OnSelChange:=TonEvent(MakeMethod(nil,@QuestionTreeViewSelChange));
//QuestionTreeView.OnSelChange:= QuestionTreeViewSelChange;
QuestionTreeView.OnSelChange:=TonEvent(MakeMethod(nil,@Unit_Act.QuestionTreeViewSelChange));
//QuestionTreeView.OnClick:=TonEvent(MakeMethod(nil,@QuestionTreeView1Click));
QuestionTreeView.OnMouseDblClk:=TOnMouse(MakeMethod(nil,@QuestionTreeView1MouseDblClk));
//***********************************************************************************
 SendMessage(QuestionTreeView.Handle,TVM_SETTEXTCOLOR,0,LParam(clblue));
  Splitter1 := NewSplitter( Form, 10,10 );
  Splitter1.Color:=clBtnFace;
 ResultView := NewListView( Form, lvsDetail, [lvoGridLines,lvoMultiselect],ImageList3, nil, nil ).SetAlign(caClient);//SetPosition(154, 34 ).SetSize( 248,246 );
    ResultView.LVColAdd( 'Вариант ответа', taLeft, 220);
    ResultView.LVColAdd( 'Верно?', taLeft,160);

     Panel2 := NewPanel( Result.Form, esRaised ).SetAlign ( caTop ).SetSize( 0, 30 );

     Tst_Name := NewEditBox( Panel2, [  ] ).SetAlign ( caClient );
     Tst_Name.Text := 'Имя теста';
     Tst_Name.Color := TColor(clWindow);

     Btn_OK_TstName := NewButton( Panel2, 'Ок' ).SetAlign ( caRight ).SetSize( 80, 0 );

     Tst_Name.Visible:=  False;
     Btn_OK_TstName.Visible:=  False;
   //для работы
   form.StatusText[0]:= pchar('');
   Btn_OK_TstName.OnClick := TonEvent(MakeMethod(nil,@Unit_Act.Btn_OK_TstName_Click));
   //Form.OnClose := Close_Main_form;
   //CreateForm Для инициализации переменных
// Unit_Act.CreateForm;// вместо form.OnShow:=TOnevent(MakeMethod(nil,@FormShow));
 //form.OnDestroy:=TOnevent(MakeMethod(nil,@FormDestroy));
 end;
end;
begin
Applet:=NewForm(Applet,'');
NewForm1(Form1_Main, Applet);
Run(Applet);
 // Run(Form1.Form);
end.