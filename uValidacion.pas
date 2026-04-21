unit uValidacion;

interface

uses
  System.SysUtils,
  System.RegularExpressions;

type
  TValidacion = class
  public
    class function Nombre      (const AValor: string): string;
    class function Apellidos   (const AValor: string): string;
    class function Telefono    (const AValor: string): string;
    class function Contrasenna (const AValor: string): string;
    class function Correo      (const AValor: string): string;
    class function Precio      (const AValor: string): string;
    class function Stock       (const AValor: string; const ACampo: string = 'Stock'): string;

    class function ValidarTodo (const AErrores: array of string): string;
  end;

implementation


//Funcion para validar el nombre
class function TValidacion.Nombre(const AValor: string): string;
var V: string;
begin
  Result := '';
  V := Trim(AValor);
  if V = '' then begin Result := 'El nombre es obligatorio.'; Exit; end;
  if Length(V) < 2 then begin Result := 'El nombre debe tener al menos 2 caracteres.'; Exit; end;
  if Length(V) > 50 then begin Result := 'El nombre no puede superar los 50 caracteres.'; Exit; end;
  if not TRegEx.IsMatch(V, '^[a-zA-ZáéíóúÁÉÍÓÚüÜñÑ\s]+$') then
    Result := 'El nombre solo puede contener letras.';
end;


//Funcion para validar los apellidos
class function TValidacion.Apellidos(const AValor: string): string;
var V: string;
begin
  Result := '';
  V := Trim(AValor);
  if V = '' then begin Result := 'Los apellidos son obligatorios.'; Exit; end;
  if Length(V) < 2 then begin Result := 'Los apellidos deben tener al menos 2 caracteres.'; Exit; end;
  if Length(V) > 100 then begin Result := 'Los apellidos no pueden superar los 100 caracteres.'; Exit; end;
  if not TRegEx.IsMatch(V, '^[a-zA-ZáéíóúÁÉÍÓÚüÜñÑ\s\-]+$') then
    Result := 'Los apellidos solo pueden contener letras y guiones.';
end;


//Funcion para validar el teléfono
class function TValidacion.Telefono(const AValor: string): string;
var V: string;
begin
  Result := '';
  V := Trim(AValor);
  if V = '' then begin Result := 'El teléfono es obligatorio.'; Exit; end;
  if not TRegEx.IsMatch(V, '^(\+?\d[\d\s]{8,14}\d)$') then
    Result := 'El teléfono no tiene un formato válido. Ejemplo: 612345678 o +34 612345678.';
end;


//Funcion para validar la contraseña
class function TValidacion.Contrasenna(const AValor: string): string;
begin
  Result := '';
  if AValor = '' then begin Result := 'La contraseña es obligatoria.'; Exit; end;
  if Length(AValor) < 8 then begin Result := 'La contraseña debe tener al menos 8 caracteres.'; Exit; end;
  if Length(AValor) > 64 then begin Result := 'La contraseña no puede superar los 64 caracteres.'; Exit; end;
  if not TRegEx.IsMatch(AValor, '[A-Z]') then begin Result := 'La contraseña debe contener al menos una letra mayúscula.'; Exit; end;
  if not TRegEx.IsMatch(AValor, '[a-z]') then begin Result := 'La contraseña debe contener al menos una letra minúscula.'; Exit; end;
  if not TRegEx.IsMatch(AValor, '[0-9]') then begin Result := 'La contraseña debe contener al menos un número.'; Exit; end;
  if not TRegEx.IsMatch(AValor, '[^a-zA-Z0-9]') then
    Result := 'La contraseña debe contener al menos un carácter especial (!@#$...).';
end;


//Funcion para validar el correo
class function TValidacion.Correo(const AValor: string): string;
var V: string;
begin
  Result := '';
  V := Trim(AValor);
  if V = '' then begin Result := 'El correo es obligatorio.'; Exit; end;
  if Length(V) > 254 then begin Result := 'El correo no puede superar los 254 caracteres.'; Exit; end;
  if not TRegEx.IsMatch(V, '^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$') then
    Result := 'El correo no tiene un formato válido. Ejemplo: usuario@correo.com.';
end;

// Funcion para validar el Precio: número decimal positivo, mayor que 0, máximo 2 decimales
class function TValidacion.Precio(const AValor: string): string;
var
  V: string;
  N: Double;
begin
  Result := '';
  V := Trim(AValor);

  if V = '' then
  begin
    Result := 'El precio es obligatorio.';
    Exit;
  end;
  // Solo dígitos, punto o coma decimal
  if not TRegEx.IsMatch(V, '^\d+([.,]\d{1,2})?$') then
  begin
    Result := 'El precio solo puede contener números y hasta 2 decimales. Ejemplo: 9.99';
    Exit;
  end;
  // Normalizar coma a punto para convertir
  V := StringReplace(V, ',', '.', []);
  if not TryStrToFloat(V, N) then
  begin
    Result := 'El precio no es un número válido.';
    Exit;
  end;
  if N <= 0 then
    Result := 'El precio debe ser mayor que 0.';
  if N > 99999.99 then
    Result := 'El precio no puede superar 99.999,99.';
end;

//Funcion para validar el Stock: número entero >= 0. ACampo permite reutilizarlo para StockMinimo
class function TValidacion.Stock(const AValor: string; const ACampo: string): string;
var
  V: string;
  N: Integer;
begin
  Result := '';
  V := Trim(AValor);

  if V = '' then
  begin
    Result := ACampo + ' es obligatorio.';
    Exit;
  end;
  if not TRegEx.IsMatch(V, '^\d+$') then
  begin
    Result := ACampo + ' solo puede contener números enteros.';
    Exit;
  end;
  if not TryStrToInt(V, N) then
  begin
    Result := ACampo + ' no es un número válido.';
    Exit;
  end;
  if N < 0 then
    Result := ACampo + ' no puede ser negativo.';
  if N > 999999 then
    Result := ACampo + ' no puede superar 999.999 unidades.';
end;


//Funcion para mostrar todos los errores de las validaciones
class function TValidacion.ValidarTodo(const AErrores: array of string): string;
var
  I     : Integer;
  Lineas: string;
begin
  Lineas := '';
  for I := 0 to High(AErrores) do
    if AErrores[I] <> '' then
      Lineas := Lineas + '- ' + AErrores[I] + sLineBreak;
  Result := Trim(Lineas);
end;

end.
