namespace catalogo;

entity Productos {
key ID       : Integer;
nombre       : String(100) @mandatory;
descripcion  : String(500);
precio       : Decimal(10,2) @mandatory;
stock        : Integer default 0;
categoria    : Association to Categorias;
createdAt    : Timestamp @cds.on.insert: $now;
}

entity Categorias {
key ID    : Integer;
nombre    : String(50) @mandatory;
productos : Association to many
Productos on productos.categoria = $self;
}