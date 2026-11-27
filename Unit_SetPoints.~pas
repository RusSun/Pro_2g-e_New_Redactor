unit Unit_SetPoints;

interface
uses windows,KOL;
type
 PForm1 = ^TForm1;
 TForm1 = object(TObj)
 public
   Form2: PControl;
   GroupBox1: TKOLGroupBox;
   Panel1: TKOLPanel;
    
    Label1: TKOLLabel;
    EditFrom: TKOLEditBox;
    Ball: TKOLEditBox;
    Label3: TKOLLabel;
    Button1: TKOLButton;
    Button3: TKOLButton;
   Panel3: TKOLPanel;
   GroupBox3: TKOLGroupBox;
    BitBtn1: TKOLBitBtn;
    EditTo: TKOLEditBox;
    GroupBox2: TKOLGroupBox;
    Panel4: TKOLPanel;
    Button4: TKOLButton;
    Button5: TKOLButton;
    Button6: TKOLButton;
    GroupBox4: TKOLGroupBox;
    Label4: TKOLLabel;
    ebPoints: TKOLEditBox;
    GroupBox5: TKOLGroupBox;
    lbl_InterPret: TKOLLabel;
    MemoTxt: TKOLMemo;
    ListView2: TKOLListView;
    Label2: TKOLLabel;
     procedure Button5Click(Sender: PObj);
    procedure Button1Click(Sender: PObj);
    procedure Button3Click(Sender: PObj);
    procedure Button6Click(Sender: PObj);
    procedure KOLFormFormCreate(Sender: PObj);
    procedure Button4Click(Sender: PObj);
    procedure BitBtn1Click(Sender: PObj);
    procedure LoadFile(Sender: Pobj);
   // procedure KOLForm2Close(Sender: PObj; var Accept: Boolean);
    procedure KOLForm2Destroy(Sender: PObj);
    procedure KOLForm2Show(Sender: PObj);
 end;
 //Объявим чтобы видеть его из другого модуля

 {Вызов окна Устновка баллов и интерпритеции}
//procedure WinPointsForm(DummySelf,Sender: PControl);
//procedure NewForm2(Sender: PControl;DummySelf);

  PQuestion=^TQuestion;
  TQuestion=record
   Name: String[255];
   ResultCount:Integer;
   ResiltText: array[0..10] of String[255];
   ResiltValue: array[0..10] of boolean;
  end;

// FormSetPoints : PControl; //Форма баллы и интерпритация
procedure NewForm2( var Result: PForm1; AParent: PControl );
var
FormSetPoints: PForm1;//Форма баллы и интерпритация PForm1
  ListView1: TKOLListView;
  LVCount:Integer; //Cчётчик порядковых номеров в Листвью2 Интерпритации
  k:Integer; // Cчётчик Нумерации вопросов в Листвью1 Назначение баллов

implementation
uses Unit_Act;


{Вызов окна вывод результата теста}
procedure NewForm2( var Result: PForm1; AParent: PControl );
begin

  {$IFDEF KOLCLASSES}
  Result := PForm1.Create;
  {$ELSE OBJECTS}
  New( Result, Create );
  {$ENDIF KOL CLASSES/OBJECTS}
  Result.Form2 := NewForm( AParent, 'Форма назначения  баллов и интерпритация' ).SetPosition( 8, 8 );
  //Applet :=  Result.Form2;
  Result.Form2.Add2AutoFree( Result );
    Result.Form2.SetClientSize( 672, 777 );
    Result.Form2.Font.FontHeight := -14;
    Result.Form2.Font.FontName := 'TimesNewRoman';
    Result.Panel3 := NewPanel( Result.Form2, esRaised ).SetAlign ( caBottom ).SetSize( 0, 80 );
      Result.GroupBox3 := NewGroupBox( Result.Panel3, '' ).SetAlign ( caClient );
    Result.GroupBox3.TabStop := FALSE;
        //{$R Form21_BitBtn1.res}
        Result.BitBtn1 := NewBitBtn( Result.GroupBox3, ' Готово', [  ], glyphLeft, LoadBmp( hInstance, 'BITBTN1_BITMAP', Result ), 1 ).SetPosition( 284, 32 ).SetSize( 89, 25 );
        Result.BitBtn1.TextShiftX := 1;
        Result.BitBtn1.TextShiftY := 1;
    Result.GroupBox2 := NewGroupBox( Result.Form2, 'Назначение интерпритации набранных баллов теста' ).SetAlign ( caBottom ).SetSize( 0, 360 );
    Result.GroupBox2.TabStop := FALSE;
    Result.GroupBox2.Font.FontHeight := -16;
      Result.Panel4 := NewPanel( Result.GroupBox2, esRaised ).SetAlign ( caTop ).SetSize( 0, 145 );
        Result.GroupBox4 := NewGroupBox( Result.Panel4, '' ).SetAlign ( caLeft ).SetSize( 140, 0 );
    Result.GroupBox4.TabStop := FALSE;
          Result.Label4 := NewLabel( Result.GroupBox4, 'Cумма баллов' ).SetPosition( 5, 10 ).AutoSize( TRUE );
    Result.Label4.Font.Color := TColor(clBlue);
    Result.Label4.Font.FontHeight := -18;
          Result.ebPoints := NewEditBox( Result.GroupBox4, [  ] ).SetPosition( 27, 56 ).SetSize( 84, 24 );
          Result.ebPoints.Text := '1';
        Result.Button4 := NewButton( Result.Panel4, 'Добавить' ).SetPosition( 549, 24 ).AutoSize( TRUE );
    Result.Button4.Font.FontHeight := -14;
        Result.Button5 := NewButton( Result.Panel4, 'Удалить' ).SetPosition( 549, 50 ).AutoSize( TRUE );
    Result.Button5.Font.FontHeight := -14;
        Result.Button6 := NewButton( Result.Panel4, 'Удалить всё' ).SetPosition( 549, 75 ).AutoSize( TRUE );
    Result.Button6.Font.FontHeight := -14;
        Result.GroupBox5 := NewGroupBox( Result.Panel4, '' ).SetAlign ( caLeft ).SetSize( 399, 0 );
    Result.GroupBox5.TabStop := FALSE;
          Result.lbl_InterPret := NewLabel( Result.GroupBox5, 'Интерпритация' ).SetPosition( 100, 10 ).AutoSize( TRUE );
    Result.lbl_InterPret.Font.Color := TColor(clBlue);
    Result.lbl_InterPret.Font.FontHeight := -18;
    Result.lbl_InterPret.TextAlign := KOL.taCenter;
    Result.lbl_InterPret.VerticalAlign := KOL.vaCenter;
          Result.MemoTxt := NewEditBox( Result.GroupBox5, [ eoMultiline, eoNoHScroll ] ).SetPosition( 16, 34 ).SetSize( 369, 90 );
          Result.MemoTxt.Text := 'Описание:'+#13+#10;
      Result.ListView2 := NewListView( Result.GroupBox2, lvsDetail, [ lvoGridLines, lvoRowSelect ], nil, nil, nil ).SetAlign ( caClient );
    Result.ListView2.Color := TColor(clWindow);
      Result.ListView2.LVColAdd( 'Сумма Баллов', taLeft, 180);
      Result.ListView2.LVColAdd( 'Интерпритация', taLeft, 400);
    Result.GroupBox1 := NewGroupBox( Result.Form2, 'Назначение баллов теста' ).SetAlign ( caTop ).SetSize( 0, 320 );
    Result.GroupBox1.TabStop := FALSE;
    Result.GroupBox1.Font.FontHeight := -16;
      Result.Panel1 := NewPanel( Result.GroupBox1, esRaised ).SetAlign ( caTop ).SetSize( 0, 80 );
        Result.Label1 := NewLabel( Result.Panel1, 'C' ).SetPosition( 29, 29 ).AutoSize( TRUE );
    Result.Label1.Font.Color := TColor(clBlue);
    Result.Label1.Font.FontHeight := -18;
        Result.Label2 := NewLabel( Result.Panel1, 'До' ).SetPosition( 103, 29 ).AutoSize( TRUE );
    Result.Label2.Font.Color := TColor(clBlue);
    Result.Label2.Font.FontHeight := -18;
        Result.Label3 := NewLabel( Result.Panel1, 'Балл' ).SetPosition( 182, 29 ).AutoSize( TRUE );
    Result.Label3.Font.Color := TColor(clBlue);
    Result.Label3.Font.FontHeight := -18;
        Result.Ball := NewEditBox( Result.Panel1, [  ] ).SetPosition( 229, 29 ).SetSize( 41, 24 );
        Result.Ball.Text := '0,5';
        Result.EditFrom := NewEditBox( Result.Panel1, [  ] ).SetPosition( 53, 29 ).SetSize( 33, 24 );
        Result.EditFrom.Text := '1';
        Result.EditTo := NewEditBox( Result.Panel1, [  ] ).SetPosition( 132, 29 ).SetSize( 41, 24 );
        Result.EditTo.Text := '20';
        Result.Button1 := NewButton( Result.Panel1, 'Назначить' ).SetPosition( 316, 29 ).AutoSize( TRUE );
    Result.Button1.Font.FontHeight := -14;
        Result.Button3 := NewButton( Result.Panel1, 'Очистить всё баллы' ).SetPosition( 413, 29 ).AutoSize( TRUE );
    Result.Button3.Font.FontHeight := -14;
      ListView1 := NewListView( Result.GroupBox1, lvsDetail, [ lvoGridLines ], nil, nil, nil ).SetAlign ( caClient );
      ListView1.Color := TColor(clWindow);
      ListView1.LVColAdd( 'Вопросы теста', taLeft, 350);
      ListView1.LVColAdd( 'Назначенные баллы', taCenter, 200);
    Result.Ball.Color := TColor(clWindow);
      Result.BitBtn1.OnClick := Result.BitBtn1Click;
    Result.ebPoints.Color := TColor(clWindow);
    Result.EditFrom.Color := TColor(clWindow);
    Result.EditTo.Color := TColor(clWindow);
    Result.MemoTxt.Color := TColor(clWindow);
      Result.Button1.OnClick := Result.Button1Click;
      Result.Button4.OnClick := Result.Button4Click;
      Result.Button5.OnClick := Result.Button5Click;
      Result.Button3.OnClick := Result.Button3Click;
      Result.Button6.OnClick := Result.Button6Click;
    Result.Form2.CenterOnParent;
    Result.KOLFormFormCreate( Result );
 //   Result.Form2.OnClose := Result.KOLForm2Close;
//    .OnDestroy:=TOnevent(MakeMethod(nil,@NewWizardDestroy));
    Result.Form2.OnDestroy := Result.KOLForm2Destroy;
    Result.Form2.OnShow := Result.KOLForm2Show;
end;

 {Событие кнопки "Готово" Пока  здесь только закрытие формы}
 {-> Нужно будет добавить заполнение соответвующих структур}
procedure TForm1.BitBtn1Click(Sender: PObj);
begin
Form2.Close
end;

{Кнопка -> 'цикл' -> Назначение "Баллов к Вопросам"}
procedure TForm1.Button1Click(Sender: PObj);
var Q_from:integer;   //начальный номер вопроса
    Q_To:integer;    //конечный номер вопроса
    //Назначаемый балл тип double  Ball.text
     i:Integer;//для итерации списка
begin
// Получаем необходимые значения
Q_from := Str2Int( EditFrom.Text );
Q_from:=Q_from-1;//Коррекция так как нумерация в ListView1 идёт с 0
Q_To := Str2Int( EditTo.Text );
Q_To:= Q_To-1;//Коррекция так как нумерация в ListView1 идёт с 0

// Всё получено в цикле назначаем значения
for I := Q_from to Q_To do
ListView1.LVItems[i,1]:= Ball.Text;

end;

{Кнопка -> отчистить значение всех баллов}
procedure TForm1.Button3Click(Sender: PObj);
var i:Integer;//для итерации списка
begin
for I := 0 to ListView1.Count - 1 do ListView1.LVItems[i,1]:='';

//Form1.ListView1.Clear
end;

{Кнопка -> Добаление сумм баллов и описание к ним}
procedure TForm1.Button4Click(Sender: PObj);
begin
ListView2.LVItemAdd(ebPoints.Text);
inc(LVCount);
ListView2.LVItems[LVCount,1]:= MemoTxt.Text;
end;

{Кнопка -> Удаление выбранного единочного "сумма баллов-описание"}
procedure TForm1.Button5Click(Sender: PObj);
begin
 if ListView2.LVCurItem<>-1 then
  ListView2.LVDelete(ListView2.LVCurItem);
end;
{Кнопка -> Удаление всех "сумм баллов и описаний к ним"}
procedure TForm1.Button6Click(Sender: PObj);
begin
LVCount:=-1;
ListView2.Clear
end;

{Получение текста вопроса}
function GetText(S1:String):String;
var r,r1 :Integer;
begin
r1:=length(s1);
r:=pos(' ',s1);
Result:=copy(s1,r,r1);
end;

{Загрузить файл метод -> Переделан под ListView2}
procedure TForm1.LoadFile(Sender: Pobj);
var
 fs:PStream;
 i, Count:Integer; //Count количество вопросов i для пепебора вопросов
 Str:String[5];
 ProjectName:String[255];
 NewQuest:PQuestion;
begin
 //Открыть файл для чтения
 fs:=NewReadFileStream( '1 Билет ABMWPic.tst' ); // Dialog.Filename

 //Перейти в начало файла и прочитать заголовок
 fs.Seek( 0, spBegin );
 fs.read(Str, SizeOf(Str));

 //Если заголовок равен тексу "Тест", значит это "вопрос-
 //варианты ответов".
 if Str='Тест' then
  begin // B Str='Тест'
   //Прочитать имя проекта
   fs.Read(ProjectName, sizeof(ProjectName));

   //BiletName:=ProjectName;//Запоминаем название теста в BiletName гп
   try
    //Прочитать количество вопросов
    fs.Read(Count, sizeof(Count));
     //GlobalCount:=Count;
      //Запустить цикл чтения вопросов
    for i:=0 to Count-1 do
     begin
      //Создаю новую структуру в памяти для вопроса
      NewQuest:=New(PQuestion);
      //Читаю структуру
      fs.Read(NewQuest^, sizeof(TQuestion));

   NewQuest.Name:=(int2str(k)+GetText(NewQuest.Name));

      //Создаю новый элемент в дереве
 with ListView1^ do ListView1.LVItemAdd(NewQuest.Name);
                           k:=k+1;
     end;

   finally
    //Закрываю файл
    fs.Free;
   end;//End of finally
  end; // E Str='Тест'
   //Показываем что файл загружен
    Form2.StatusText[0]:=  ' Тест загружен: '+ProjectName;
end;
{ Событие -> автоматическая подгрузка "пробного" файла теста}
procedure TForm1.KOLFormFormCreate(Sender: PObj);
begin   //Msgok('LoadFromFile')
LVCount:=-1;
k:=1;
LoadFile(Sender);
end;
procedure TForm1.KOLForm2Destroy(Sender: PObj);
begin
  Form2 := nil;
  FormSetPoints := nil;
//if Form1_EditQst <> nil then Form1_EditQst.Free;

  if Form1_EditQst <> nil then ListView1.Free;
end;
procedure TForm1.KOLForm2Show(Sender: PObj);
begin
//Msgok('Test')
end;
//procedure TForm1.KOLForm2Close(Sender: PObj; var Accept: Boolean);
//begin
 // FormSetPoints.Form2.Close;
  //FormSetPoints.ModalResult := -1;
  //Applet.Close
  //Form2.free;
  //FormSetPoints.Free
//end;
// // Accept := False;
//  Form2.Hide;
//  Form1_Main.Form.show;
////
//// Form2.Hide;
// //Accept := true;
//end;
 {Событие закрытие формы}
//procedure BtnCloseClick(Sender: PObj);
//begin
//FormAnalizePoints.Close
//end;
end.
