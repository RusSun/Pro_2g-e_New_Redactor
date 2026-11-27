unit _Hint;
{======================================================================}
                               INTERFACE
{======================================================================}
uses Windows, Messages, KOL;
{const
  TOOLTIPS_CLASS = 'tooltips_class32';

  WM_USER             = $0400;

  TTS_ALWAYSTIP           = $01;
  TTS_BALLOON             = $40;
  TTF_TRACK               = $0020;

  TTM_ACTIVATE            = WM_USER + 1;
  TTM_ADDTOOL             = WM_USER + 50;
  TTM_TRACKACTIVATE       = WM_USER + 17;
  TTM_TRACKPOSITION       = WM_USER + 18;
  TTM_SETTITLE            = WM_USER + 32;
}
var
    ti: TToolInfo;
    buffer: array[0..1024] of char;

Function CreateHint({hWndParent, hInstance :HWND;} ToolTipForm:Byte; IconType: Integer; Title:PChar) :HWND;
Procedure DestroyHint(TThwnd :HWND);
Function Hint (fTThwnd:HWND; Control:PControl; {IconType: Integer; Title,} Text: PChar) :boolean;
Function HintTrack (fTThwnd:HWND; Control:PControl; Text: PChar; PosX, PosY:Integer) :boolean;
{======================================================================}
                            IMPLEMENTATION
{======================================================================}
Function CreateHint({hWndParent, hInstance :HWND;} ToolTipForm:Byte; IconType: Integer; Title:PChar) :HWND;
begin
    if ToolTipForm = 0 Then ToolTipForm := 0    // Если 0, то будет классический Hint
                     else ToolTipForm := $40; // Если не 0, то Hint будет в виде облака
    Result := CreateWindowEx(WS_EX_TOPMOST {0}, TOOLTIPS_CLASS, nil, TTS_ALWAYSTIP or ToolTipForm,
                             CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT,
                             {hWndParent}0, 0, hInstance, nil);

    SetWindowPos(Result, HWND_TOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
    
    
    SendMessage(Result, TTM_SETMAXTIPWIDTH, 0, 400);
    // Разрешает перенос строк. 400 - это максимальная длина Хинта при привышении
    // которой текст переносится на следующую строку автоматически. 0 - перенос 
    // осуществляет программист.
    
    FillChar(buffer, SizeOf(buffer), #0);
    lstrcpy(buffer, Title);
    if (IconType > 3) or (IconType < 0) then IconType := 0;

    SendMessage(Result, (WM_USER + 32), IconType, Integer(@buffer));

end;
{----------------------------------------------------------------------}
Procedure DestroyHint(TThwnd :HWND);
begin
     DestroyWindow(TThwnd);
end;
{----------------------------------------------------------------------}
Function Hint (fTThwnd:HWND; Control:PControl; {IconType: Integer; Title,} Text: PChar) :boolean;
var //ti :TTOOLINFO;
    hwndTool:HWND;
begin
    hwndTool := Control.GetWindowHandle;
    if (Text = ''){and(Title = '')} then begin 
                                       SendMessage(fTThwnd, TTM_DELTOOL, 0, Longint{LPARAM}(@ti));
                                       Result:=False;
                                       EXIT;
                                       end;

    Result:=(fTThwnd <> 0) and (hwndTool <> 0);
    if not Result then EXIT;
    // Инициируем структуру TOOLINFO
    ti.cbSize   := sizeof(TTOOLINFO);
    ti.uFlags   := TTF_SUBCLASS or TTF_IDISHWND or TTF_TRANSPARENT;
    ti.hwnd     := hwndTool;
    ti.hinst    := 0;
    ti.uId      := hwndTool;
    ti.lpszText := PChar(Text);
    //ti.Rect     := Rect;

    SendMessage(fTThwnd, TTM_ADDTOOL, 0, LPARAM(@ti));
end;
{----------------------------------------------------------------------}
Function HintTrack (fTThwnd:HWND; Control:PControl; Text: PChar; PosX, PosY:Integer) :boolean;
var hwndTool:HWND;
begin
    hwndTool := Control.GetWindowHandle;
    if (Text = '') then begin 
                             SendMessage(fTThwnd, TTM_DELTOOL, 0, Longint{LPARAM}(@ti));
                             Result:=False;
                             EXIT;
                        end;

    Result:=(fTThwnd <> 0) and (hwndTool <> 0);
    if not Result then EXIT;
    // Инициируем структуру TOOLINFO
    ti.cbSize   := sizeof(TTOOLINFO);
    ti.uFlags   := TTF_IDISHWND OR TTF_TRACK OR TTF_ABSOLUTE; //TTF_TRACK;
    ti.hwnd     := hwndTool;
    ti.hinst    := 0;
    ti.uId      := hwndTool;
    ti.lpszText := PChar(Text);
    //ti.Rect     := Rect;
    Windows.GetClientRect(hwndTool, ti.rect);

    SendMessage(fTThwnd, TTM_ADDTOOL, 1, LPARAM(@ti));
    SendMessage(fTThwnd, TTM_TRACKPOSITION, 0, MakelParam(PosX,PosY)); // Глобальные координаты
    SendMessage(fTThwnd, TTM_UPDATETIPTEXT, 0, LongInt(@TI));
    SendMessage(fTThwnd, TTM_TRACKACTIVATE, 1, Integer(@ti));
end;
{----------------------------------------------------------------------}
END.