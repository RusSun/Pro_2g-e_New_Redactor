unit Unit_Act;
//Для реализации действий используемых в основной программе!
interface
uses Windows,KOL;
type
 PForm1 = ^TForm1;
 TForm1 = object(TObj)
 public
   Form: PControl;
   Panel1: PControl;
   Panel2 : PControl;
   Toolbar2: PControl;//Для кнопок управления
   OptBtn : PControl; //Кнопка опции конкретно для Шрифта!
   ToolbarUnder: PControl;//Дополнительно Для кнопок управления
   Splitter1: PControl;//эл-т управления - "Разделитель"
   ImageList3: PImageList;//Служит для хранения картинок
 //protected
    //procedure Toolbar_SaveTestClick(Sender: PControl; BtnID: Integer);
    //procedure Toolbar_OpenTestClick(Sender: PControl; BtnID: Integer);

 end;
//Объявим чтобы видеть его из другого модуля
procedure Toolbar_CloseAppClick(Sender: Pobj; BtnID: Integer); {Закрыть редактор}
//procedure Toolbar_Add_NewQClick(Sender: Pobj; BtnID: Integer); {Новый вопрос}
//procedure Toolbar_Edit_QClick(Sender: PObj; BtnID: Integer); {Редактировать вопрос}
procedure QuestionTreeViewSelChange(Sender:pobj);{Обновление дерева}
procedure Toolbar_Del_QClick(Sender: Pobj; BtnID: Integer);{Удалить вопрос}
procedure Toolbar_ResetClick(Sender: Pobj; BtnID: Integer);{Сброс текущего теста}
procedure Open(Sender: Pobj);{Открыть файл теста}
procedure Save(Sender: Pobj);{Сохранить файл теста}
procedure Toolbar_Set_NamePClick(Sender: Pobj; BtnID: Integer);{Назвать новый тест}
procedure Btn_OK_TstName_Click(Sender: Pobj);{'Создать новый тест'}
procedure CreateForm;{Для инициализации переменных}
procedure Toolbar_OpenTestClick(Sender: Pobj; BtnID: Integer);{Открыть новый тест}
procedure Toolbar_SaveTestClick(Sender: Pobj; BtnID: Integer);{Сохранить тест}
//--методы для NewRedQForm
procedure EB_Q_text_Change(Sender: PObj);
procedure BtAdd_Otvet_click(Dummy:pointer;Sender:PControl; var mouse:TMouseEventData);
procedure BtOtvetDel_click(Dummy:pointer;Sender:PControl; var mouse:TMouseEventData);
procedure Bt_A_Replace_click(Sender:pcontrol);
procedure Bt_Q_Ready_click(Dummy:pointer;Sender:PControl; var mouse:TMouseEventData);
procedure Bt_Add_Pic_Click(Sender:pcontrol);
procedure Bt_Del_Pic_Click(Sender:pcontrol);
procedure Btn_Change_PicState_Click(Sender:pcontrol);
procedure Btn_OK_Get_Puth_Click(Sender:pcontrol);
procedure QuestionCheckList_MouseDown(Dummy:Pointer; Sender: PControl; var Mouse: TMouseEventData);
//--Метод для панели кнопок "Ниже главной панели"
procedure ToolbarUnder_BntClick (Sender: Pobj; BtnID: Integer);
{Кнопка "Вызов формы назначения баллов и интерпритация ^ "}

procedure ToolbarUnder_LangClick (Sender: Pobj; BtnID: Integer);
{Кнопка смены языка в программе "Ниже главной панели" ^ ''}

type
  PQuestion=^TQuestion;
  TQuestion=record
   Name: String[255];
   ResultCount:Integer;
   ResiltText: array[0..10] of String[255];
   ResiltValue: array[0..10] of boolean;
  end;

var
 //Контрол Main Формы
 Form1_Main: PForm1;//Главная форма
 QuestionTreeView: PControl; //Отбражает Вопросы
 ResultView: PControl;  //Отображает Ответы
 Dialog:pOpenSaveDialog;//Диалог для открытия/сохранения файла теста
 Tst_Name: PControl;//Поле для ввода имени теста
 Btn_OK_TstName: PControl;//Кнопка задания имени теста
 //--------------------------------Main
 // Переменные Main Формы
  j:integer; //Служит для нумерации в дереве теста.
  GlobalCount:Integer; //общее количество вопросов
  index:integer;//используется для проверки на пустые поля
GlobalFlagEdit:Boolean;//Флаг переключатель для изменения поведения формы NewRedQForm
 //Переменные
  k:integer; //Служит для нумерации вопросов при загрузке теста
 //также нумерации при создании теста.
 LVItemCurrent:Integer; //Для замены текущего ответа
  BiletName:String; //ProjectName
 //-------------------------------------
 //Элементы управления "контролы"
 Form1_EditQst: PControl;
 EB_Q: PControl;// Поле вопроса хранит текст вопроса
 EB_Otvet: PControl;// Поле ответа служит для добавления текста ответа
 BtAdd_Otvet: PControl;//Добавление ответа к **Вопросу**
 QuestionCheckList: PControl;//Для хранения и отображения ответов
 BtOtvetDel: PControl;//Удаление ответа из **Вопроса**
 Bt_A_Replace: PControl;//Замена ответ к **Вопросу**
 Bt_Q_Ready: PControl;//Добавление вопроса к *Тесту*
 Bt_Add_Pic: PControl;//Добавить рисунок к вопросу
 Puth_Text: PControl;//Поле отображает путь к файлу
 Info_PicState_Label:PControl;//Информационный Элемент отображения режима
                            //добаления уровня вложенности папок
 Bt_Del_Pic: PControl;//Удалить рисунок из вопроса
 Btn_Change_PicState:PControl;//Управляющий элемент изменяет текущий режим
                            //добавления уровня вложенности папок
 Panel_Puth_Text: PControl;//Панель для размещения текстового поля "Путь к файлу"
 Btn_OK_Puth_Text:PControl;//Открывает диалог и записывает его начение в поле путь к файлу


implementation
uses Unit_SetPoints; //Окно 'Форма назначения  баллов и интерпритация'
//Сюда складываем реализацию процедуры
{Закрыть редактор}
procedure Toolbar_CloseAppClick(Sender: Pobj; BtnID: Integer);
begin
Applet.Close;
//FormSetPoints.Form2.Free
//if FormSetPoints <> nil then FormSetPoints.Form2.Close
end;
// В основной программе цепляю так ->
// -> TOnToolbarButtonClick(MakeMethod(nil,@Toolbar_CloseAppClick)),//Закрыть редактор
{Открыть новый тест}
procedure Toolbar_OpenTestClick(Sender: Pobj; BtnID: Integer);
begin
Unit_Act.Open(Sender);
Form1_Main.form.Caption:= Unit_Act.BiletName; //Выводим название теста
Form1_Main.form.Show;
end;
{Сохранить тест}
procedure Toolbar_SaveTestClick(Sender: Pobj; BtnID: Integer);
begin
Unit_Act.Save(Sender)
end;
{Спрятать поле и кнопку для ввода нового имени теста}
procedure Hide_Toolbar2(Sender: Pobj);
begin
 Form1_Main.Toolbar2.Visible :=  false
end;
{Для инициализации переменных}
procedure CreateForm;
Begin
 k:=1; //Нумерация вопросов в тесте
end;
{'Создать новый тест'}
procedure Btn_OK_TstName_Click(Sender: Pobj);
begin
  Tst_Name.Visible:=  False;
  Btn_OK_TstName.Visible:=  False;
  //***************************************************
  if (Tst_Name.Text='')then exit;

BiletName:=Tst_Name.Text;//ProjectName
Applet.Caption := BiletName;//Отображает имя Теста в заголовке
Applet.StatusText[0]:= ' Создан новый тест '+pchar(BiletName);//В поле статуса
end;
{Назвать новый тест}
procedure Toolbar_Set_NamePClick(Sender: Pobj; BtnID: Integer);
begin
 if not Tst_Name.Visible then
                 begin
     Tst_Name.Visible:=  True;
     Btn_OK_TstName.Visible:=  True;
                 end
                 else
                 begin
      Tst_Name.Visible:=  False;
     Btn_OK_TstName.Visible:=  False;
                 end;
end;
{Сохранить файл метод}
procedure SaveFile(Sender: Pobj);
var
 fs:PStream;
 Str:String[5];
 ProjectName:String[255];

 j: Cardinal;
begin
//showmessage('save something')
//Создаю новый файл. Если он уже существовал, то его
 //содержимое будет уничтожено

 fs:=NewWriteFileStream( Dialog.Filename );
 //Сохраняю в начале файла текст "Тест", чтобы по нему потом
 //определить к чему относиться данный файл.
 Str:='Тест';
 fs.write(Str, SizeOf(Str));
   //Записать имя проекта
   ProjectName:= BiletName;
   fs.write(ProjectName, sizeof(ProjectName));
   try
    //Записать количество вопросов
    fs.write(GlobalCount, sizeof( GlobalCount));
  // for i:=0 to Count-1 do showmessage(string(QuestionList.Items[i]));
  //Запускаю цикл, в котором сохраняються все вопросы.
    j := QuestionTreeView.TVItemChild[0];
    while j <> 0 do  begin
              fs.Write(QuestionTreeView.TVItemData[j]^, sizeof(TQuestion));
              j := QuestionTreeView.TVItemNext[j]
                      end;
  (*for i:=0 to Count-1 do
   fs.Write(QuestionList.Items[i]^, sizeof(TQuestion)); *)
   finally
    //Закрываю файл
    fs.Free;
    Dialog.Free
   end;//finally end
   //Показываем что файл теста сохранен
 Applet.StatusText[0]:= ' Тест был сохранен '+pchar(BiletName);
end;
{Сохранить файл вызов Диалога}
procedure Save(Sender: Pobj);
var f:file;//Файловая переменная
begin
   Dialog:=NewOpenSaveDialog('',FileFullPath('Project1.exe'),[]) ;
   Dialog.Filter := 'Файлы тестов|*.tst';
        Dialog.title := 'Сохранить';
        Dialog.OpenDialog := false;
          if Dialog.Execute then begin
                       assign(f,Dialog.Filename);
                             SaveFile(Sender);
                                 end else exit;
//'All files|*.*|Text files*.txt;*.1st;*.diz'
end;
{Получение текста вопроса}
function GetText(S1:String):String;
var r,r1 :Integer;
begin
r1:=length(s1);
r:=pos(' ',s1);
Result:=copy(s1,r,r1);
end;
{Загрузить файл метод}
procedure LoadFile(Sender: Pobj);
var
 fs:PStream;
 i, Count:Integer; //Count количество вопросов i для пепебора вопросов
 Str:String[5];
 ProjectName:String[255];
 NewQuest:PQuestion;
begin
 //Открыть файл для чтения
 fs:=NewReadFileStream( Dialog.Filename );

 //Перейти в начало файла и прочитать заголовок
 fs.Seek( 0, spBegin );
 fs.read(Str, SizeOf(Str));

 //Если заголовок равен тексу "Тест", значит это "вопрос-
 //варианты ответов".
 if Str='Тест' then
  begin // B Str='Тест'
   //Прочитать имя проекта
   fs.Read(ProjectName, sizeof(ProjectName));

   BiletName:=ProjectName;//Запоминаем название теста в BiletName гп
   try
   k:=1; // Для нумерации с 1 цы Измение 2026 года
    //Прочитать количество вопросов
    fs.Read(Count, sizeof(Count));
     GlobalCount:=Count;
      //Запустить цикл чтения вопросов
    for i:=0 to Count-1 do
     begin
      //Создаю новую структуру в памяти для вопроса
      NewQuest:=New(PQuestion);
      //Читаю структуру
      fs.Read(NewQuest^, sizeof(TQuestion));

   NewQuest.Name:=(int2str(k)+GetText(NewQuest.Name));

      //Создаю новый элемент в дереве
 with QuestionTreeView^ do begin
 j:=TVInsert( 0, 0,NewQuest.Name);

 TVItemData[j]:=NewQuest;
  Font.FontStyle:=[fsunderline];
                           end;
                           k:=k+1;

     end;
 ///     NewQuest:=nil;
   finally
    //Закрываю файл
    fs.Free;
    
    Dialog.Free
   end;//End of finally
  end; // E Str='Тест'
   //Показываем что файл загружен
   Applet.StatusText[0]:= ' Тест загружен: '+pchar(BiletName);
end;
{Загрузить файл вызов Диалога}
procedure Open(Sender: Pobj);
var f:file;//Файловая переменная
begin
   Dialog:=NewOpenSaveDialog('',FileFullPath('Project1.exe'),[]) ;
   Dialog.Filter := 'Файлы тестов|*.tst';
        Dialog.title := 'Открыть';
        Dialog.OpenDialog := true;
          if Dialog.Execute then begin
                       assign(f,Dialog.Filename);
                       LoadFile(Sender);
                                 end else exit;
//'All files|*.*|Text files*.txt;*.1st;*.diz'
end;
{Сброс текущего теста}
procedure Toolbar_ResetClick(Sender: Pobj; BtnID: Integer);
begin//Msgok('my test of reset')
  QuestionTreeView.Clear;  // Очистка дерева вопросов 1
  ResultView.Clear; //Очистка ответов                 2
  GlobalCount:=0; // В новом тесте ещё нет вопросов   3
  k:=1; //нумерация вопросов должна начасться заново  4
  Applet.Caption:= 'Новый редакто'+#39+'р';// Основной заголовок при "начальном запуске" 5
  Applet.StatusText[0]:= ''; // Информационная строка состояния в начале пуста 6
  BiletName:=''// Имя проекта не задана 7
end;
{Обновление дерева}
procedure QuestionTreeViewSelChange(Sender:pobj);
var i:integer;
index:integer;//используется для проверки на пустые поля
begin
ResultView.Clear;
{for i:=0 to PQuestion(QuestionList.Items[ QuestionList.Count-1]).ResultCount-1 do
 ResultView.LVItemAdd(PQuestion(QuestionList.Items[QuestionList.Count-1]).ResiltText[i]); }
QuestionTreeView.Cursor:=LoadCursor(0,IDC_HAND);
SendMessage(ResultView.Handle,lVM_SETTEXTCOLOR,0,LParam(clblue));
//провека на пустые поля
       index:=QuestionTreeView.TVSelected;//showmessage(int2str(index));
       for i:=0 to PQuestion(QuestionTreeView.TVItemData[index]).ResultCount-1 do
            begin
 if  PQuestion(QuestionTreeView.TVItemData[index]).ResiltValue[i]=true then begin
 ResultView.LVItemAdd(PQuestion(QuestionTreeView.TVItemData[index]).ResiltText[i]);
 ResultView.LVItems[i,1]:='Да';
 //ResultView.LVSetItem(i,0,PQuestion(QuestionTreeView.TVItemData[index]).ResiltText[i],2, [], 0, 0, 0);
  ResultView.LVItemImageIndex [i]:=2;
            end else begin
            ResultView.LVItemAdd(PQuestion(QuestionTreeView.TVItemData[index]).ResiltText[i]);
 ResultView.LVItems[i,1]:='Нет';
 ResultView.LVItemImageIndex [i]:=1;
// ResultView.LVSetItem(i,0,PQuestion(QuestionTreeView.TVItemData[index]).ResiltText[i],1, [], 0, 0, 0);
                      end;
            end;
end;
{Обновление нумерации вопросов}
procedure Update_Numeric(Sender: Pobj);
   var Item: Cardinal;
begin
 //Было Item:=0;
Item:=0;//что не жаловался что не инициализированна переменная
Item := QuestionTreeView.TVItemChild[Item];k:=1;//!!!!!
     while Item <> 0 do  begin
   QuestionTreeView.TVItemText[Item]:=(int2str(k)+GetText(QuestionTreeView.TVItemText[Item]));
                             k:=k+1;
   Item := QuestionTreeView.TVItemNext[Item];
                         end;
end;
{Удалить вопрос}
procedure Toolbar_Del_QClick(Sender: Pobj; BtnID: Integer);
begin
 //msgok('Удалить вопрос'+#13#10+'Демо')
     if QuestionTreeView.TVSelected=0 then exit; //если не выбран, то выход
 if MessageBoxA(0,pchar('Вы действительно хотите удалить - '+QuestionTreeView.TVItemText[QuestionTreeView.TVSelected]),'Внимание!!!',MB_OKCANCEL+MB_ICONQUESTION)=IDCANCEL then exit;
         QuestionTreeView.TVDelete(QuestionTreeView.TVSelected );//удаление выбранного элемента в дереве
        dec(GlobalCount);//Стало на 1 вопрос меньше =)
       ResultView.Clear;
      if QuestionTreeView.TVRoot=0 then exit;
          Update_Numeric(Sender);
       QuestionTreeViewSelChange(Sender)
end;
{'Если текст вопроса слишком велик'}
procedure EB_Q_text_Change(Sender: PObj);

var LenOfEB:integer;  //Длина вопроса 254 символов
    LeftPartOfQ:String; //Левая часть вопроса 106 символов
    RightPartOfQ:String;  //Правая часть вопроса 106 символов
begin
if CopyTail( AnsiLowerCase(EB_Q.text),3)='jpg' then exit;

LenOfEB:= length(EB_Q.text);
if LenOfEB>219 then Begin

LeftPartOfQ:=Copy(EB_Q.text,1,106);
//Form.Caption:=LeftPartOfQ;
RightPartOfQ:= CopyEnd(EB_Q.text,LenOfEB-106);
//Form.Caption:=RightPartOfQ;
EB_Q.text:=LeftPartOfQ+' ... '+RightPartOfQ;
                      End
end;
{'Добавить Ответ'}
procedure BtAdd_Otvet_click(Dummy:pointer;Sender:PControl; var mouse:TMouseEventData);
begin
if EB_Otvet.text<>'' then
      begin
      QuestionCheckList.LVColAdd('colum1',taleft,(QuestionCheckList.Width+350));
      QuestionCheckList.LVItemAdd(EB_Otvet.text);
      EB_Otvet.Clear
      end;
end;
{'Удалить Ответ'}
procedure BtOtvetDel_click(Dummy:pointer;Sender:PControl; var mouse:TMouseEventData);
begin
 if QuestionCheckList.LVCurItem<>-1 then
  QuestionCheckList.LVDelete(QuestionCheckList.LVCurItem);
end;
{Кнопка "Заменить" замена текущего редактируемого ответа}
{Примечание работает только в режиме редактирования}
Procedure Bt_A_Replace_click(Sender:pcontrol);
begin //Msgok('')
  QuestionCheckList.LVItems[LVItemCurrent,0]:=EB_Otvet.Text
end;
 {'Да Создать новый вопрос'}
procedure Bt_Q_Ready_click(Dummy:pointer;Sender:PControl; var mouse:TMouseEventData);
var
 i:Integer;
 NewQuest:PQuestion;
begin
if not GlobalFlagEdit Then
Begin //Создание нового вопроса
 NewQuest:=New(PQuestion);
 NewQuest.Name:=int2str(k)+' '+EB_Q.text;  k:=k+1;
 NewQuest.ResultCount:=QuestionCheckList.LVCount;
for i:= 0 to NewQuest.ResultCount-1 do
  begin
   NewQuest.ResiltText[i]:=QuestionCheckList.LVItems[i,0];
   if QuestionCheckList.LVItemStateImgIdx[i]=2 then
   NewQuest.ResiltValue[i]:=true
   else
   NewQuest.ResiltValue[i]:=false;
  end;

  //Создаю новый элемент в дереве    //tvinsert(0,0,NewQuest.name);
 with QuestionTreeView^ do begin
 j:=TVInsert( 0, 0,NewQuest.Name);
 TVItemData[j]:=NewQuest;
  Font.FontStyle:=[fsunderline];
                           end;
 inc(GlobalCount);//Стало на 1 вопрос больше =)
Form1_EditQst.Close;
//  toolbar2.TBButtonEnabled[0]:=True //Велючение кнопки новый вопрос
End
Else
Begin //Редактура существующего вопроса ! При загруженном тесте!! 
 //Передаём текущий отредактированный вопрос отбратно в Элемент Тревью
// with QuestionTreeView^ do
// PQuestion(QuestionTreeView.TVItemData[index]).Name:=EB_Q.text; Current_Edit_num_Q+' '
NewQuest:=New(PQuestion);
NewQuest.Name:=EB_Q.text;
QuestionTreeView.TVItemText[QuestionTreeView.TVSelected]:=NewQuest.Name;

NewQuest.ResultCount:=QuestionCheckList.LVCount;
for i:= 0 to NewQuest.ResultCount-1 do
  begin
   NewQuest.ResiltText[i]:=QuestionCheckList.LVItems[i,0];
   if QuestionCheckList.LVItemStateImgIdx[i]=2 then
   NewQuest.ResiltValue[i]:=true
   else
   NewQuest.ResiltValue[i]:=false;
  end;
 QuestionTreeView.TVItemData[index]:=NewQuest;
{Udate  ResultView}
 ResultView.Clear;
for i:=0 to PQuestion(QuestionTreeView.TVItemData[index]).ResultCount-1 do
            begin
 if  PQuestion(QuestionTreeView.TVItemData[index]).ResiltValue[i]=true then begin
 ResultView.LVItemAdd(PQuestion(QuestionTreeView.TVItemData[index]).ResiltText[i]);
 ResultView.LVItems[i,1]:='Да';
 //ResultView.LVSetItem(i,0,PQuestion(QuestionTreeView.TVItemData[index]).ResiltText[i],2, [], 0, 0, 0);
  ResultView.LVItemImageIndex [i]:=2;
            end else begin
            ResultView.LVItemAdd(PQuestion(QuestionTreeView.TVItemData[index]).ResiltText[i]);
 ResultView.LVItems[i,1]:='Нет';
 ResultView.LVItemImageIndex [i]:=1;
// ResultView.LVSetItem(i,0,PQuestion(QuestionTreeView.TVItemData[index]).ResiltText[i],1, [], 0, 0, 0);
                      end;
            end;
{End of Update}
Form1_EditQst.Close;
End;
end;
{Функция разворота строки}
function ReverseString(s: string): string;
var
  i: integer;
begin
  Result := '';
  if Trim(s) <> '' then
    for i := Length(s) downto 1 do
      Result := Result + s[i];
end;
{Парсинг в двух вариантах
1- одна "папка->с файлом рисунком"
2- две папки, уровень вложенности 2 папка->папка->"файл рисунок"}
function Parse(var S: string; const Separators: string;n:byte): string;
var
  P0:Integer;
  P1:Integer;
  P: Integer;
begin
case n of
1:
      begin
         P0 := Pos(Separators, S);
          S[P0]:=#32;
          //Первый пропускаем
          //Ищем следующий
         P := Pos(Separators, S);
         //Возврат первого найденного
          S[P0]:='/';
          //Далее как обычно
          if P <= 0 then
             P := Length( S )+1;
          Result := Copy( S, 1, P-1 );
          Delete( S, 1, P );
        end;
2:
      begin
           P0 := Pos(Separators, S);
            S[P0]:=#32;
            //Первый пропускаем
           P1 := Pos(Separators, S);
            S[P1]:=#32;
            //Второй пропускаем
            //Ищем следующий
           P := Pos(Separators, S);
           //Возврат первого,второго найденного
            S[P0]:='/';
            S[P1]:='/';
            //Далее как обычно
            if P <= 0 then
               P := Length( S )+1;
            Result := Copy( S, 1, P-1 );
            Delete( S, 1, P );
        end;
end;//End of Case

end;
{Функция получения папок из "полного пути к файлу" в зависимости от номера кода
будет вести по разному}
function GetPuthNum(n:byte):String;
var S:String;
begin
S:= ReverseString(Puth_Text.Text);
  case n of
   // 0:Puth_Text.Text;
    1:Result:= ReverseString(Parse(S, #92,1));
    2:Result:= ReverseString(Parse(S, #92,2));
   // else exit;
  end; //End of Case
end;
{Кнопка добаления "папки с файлом рисунком" в текст вопроса}
procedure Bt_Add_Pic_Click(Sender:pcontrol);
begin
//  FolderStr:=ReverseString(OpenDD1.Path);
//  FolderStr:= ReverseString(Parse(FolderStr, #92));

if (Puth_Text.Text <>'Путь к рисунку')  then
if (Pos(';',EB_Otvet.Text)= 0)  // В ответе нет добаленного пути
      and (Puth_Text.Text <>'')  //текст пути не пуст
        and (Pos('\',Puth_Text.Text)<> 0) // текст пути содержит -> '\'
            then
EB_Q.Text:=EB_Q.Text+';'+GetPuthNum(Str2Int(Info_PicState_Label.Caption)); //trim() Puth_Text.Text
end;
{Кнопка удаления пути к файлу из текста вопроса}
procedure Bt_Del_Pic_Click(Sender:pcontrol);
var s :String;
begin // Msgok('Удаление пути')
S:=EB_Q.Text;
EB_Q.Text:= kol.Parse(s,#59) //';'
//Msgok(' '+#59+' '+int2str(ord(';')))
end;
{Кнопка изменяет режим добавления папок}
procedure Btn_Change_PicState_Click(Sender:pcontrol);
begin
with Info_PicState_Label^ do
if Caption = '1'
    then
        Caption:='2'
    else
        Caption:='1'
end;
{Кнопка получения пути к картинке }
procedure Btn_OK_Get_Puth_Click(Sender:pcontrol);
var Dialog:pOpenSaveDialog;//Диалог для открытия файла теста
begin
   Dialog:=NewOpenSaveDialog('',FileFullPath('Project1.exe'),[]) ;
   Dialog.Filter := 'Файлы картинок|*.*';
        Dialog.title := 'Открыть';
        Dialog.OpenDialog := true;
          if Dialog.Execute then begin
Puth_Text.Text:=Dialog.Filename;
Btn_OK_Puth_Text.Add2AutoFree( Dialog )
                                  end;
end;
{'Для того чтобы галочку можно было поствить щелккнув на поле текста QuestionCheckList'a'}
//Изменения в 13 ого июля 2026 года
procedure QuestionCheckList_MouseDown(Dummy:Pointer; Sender: PControl; var Mouse: TMouseEventData);
 var Item: Integer;
 Where: TWherePosLVItem;
begin
 if (Mouse.Button = mbRight) then
 Unit_Act.Bt_Q_Ready_click(nil,Sender,Mouse)
  //Msgok('мой правый клик')
  Else
 Begin
      if not GlobalFlagEdit Then
      Begin
        Item := Sender.LVItemAtPosEx(Mouse.X, Mouse.Y, Where);
       if (Item >= 0) and (Where <> lvwpOnStateIcon) then
         Sender.LVItemStateImgIdx[Item] := Sender.LVItemStateImgIdx[Item] xor 3;
      End
      Else
      begin //Если включен режим редактирования
        Item := Sender.LVItemAtPosEx(Mouse.X, Mouse.Y, Where); LVItemCurrent:=Item;
        EB_Otvet.Text:=QuestionCheckList.LVItems[Item,0]
      end;
 end;
end;
//--Метод для панели кнопок "Ниже главной панели"
procedure ToolbarUnder_BntClick (Sender: Pobj; BtnID: Integer);
begin
// Msgok('Событие века!!! :) '+#13#10
// +'Кнопка "Вызов формы назначения баллов и интерпритация');
{Вызов формы назначения баллов и интерпритация}
//WinPointsForm(nil,Form1_Main.form);
//NewForm2(FormSetPoints, Applet);  //-> Не будет правильной поддержки языка!
//NewForm2(FormSetPoints, Form1_Main.Form); //-> Не будет правильной поддержки языка!
NewForm2(FormSetPoints, nil);
FormSetPoints.Form2.Show;
//FormSetPoints.Form2.Show; //->Workable =)
//FormSetPoints.Form2.CreateWindow; //Дает фантомное окно ! если без destoy form2 = nil
// и метод show рулит!
end;
//UNICODE_CTRLS
//--Кнопка смены языка в программе "Ниже главной панели"
procedure ToolbarUnder_LangClick (Sender: Pobj; BtnID: Integer);
begin
 Msgok(
        'Будет вызов "не большой формы" '+#13#10
        +'    Смена языка в программе'
        );
end;
end.

