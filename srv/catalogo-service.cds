using catalogo from '../db/schema';
service CatalogoService @(path: '/catalogo') {
@readonly
entity Productos as projection on
    catalogo.Productos;
 
entity Categorías as select from
    catalogo.Categorias { ID, nombre };
}