CREATE VIEW base_vendas_megashop AS
SELECT 
    v.data_venda,
    c.nome, 
    c.estado,
    pro.nome_produto, 
    pro.categoria,
    v.quantidade,
    (pro.preco_venda * v.quantidade) AS faturamento,
    ((pro.preco_venda - pro.preco_custo) * v.quantidade) AS lucro -- A ordem certa do dinheiro!
FROM clientes AS c 
JOIN vendas AS v ON c.id_cliente = v.id_cliente
JOIN produtos AS pro ON pro.id_produto = v.id_produto;
