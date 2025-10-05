
<%@page import="modelDAO.ClienteDAO"%>
<%@page import="model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h2>Consulta por Nomes</h2>        
        <%                     
            // Instância do Objeto           
            Cliente cliente = new Cliente();
            cliente.setNome(request.getParameter("nome"));            
            
            //Consultar nome...
            ClienteDAO cDAO = new ClienteDAO();            
            cliente = cDAO.consult_nome(cliente);
            
            // se não existir o cliente (null) , retorna não encontrado
            // se existir retorna os resultados
            if (cliente == null){
                out.println("Cliente não encontrado!");
            }else{
               //
                out.println("Cliente Encontrado!");
                out.println("<br> <b>NOME...: </b>" + cliente.getNome());
                out.println("<br> <b>EMAIL: </b>" + cliente.getEmail());             
                out.println("<br> <b>COMPLEMENTO: </b>" + cliente.getComplemento());
                out.println("<br> <b>CPF/CNPJ: </b>" + cliente.getCpf_cnpj());
                out.println("<br> <b>CAIXA POSTAL: </b>" + cliente.getCaixa_postal());
                out.println("<br> <b>FAX: </b>" + cliente.getFax());
                out.println("<br> <b>REFERÊNCIA: </b>" + cliente.getReferencia());
                out.println("<br> <b>BAIRRO: </b>" + cliente.getBairro());
                out.println("<br> <b>ENDEREÇO: </b>" + cliente.getEndereco());
                out.println("<br> <b>SITE: </b>" + cliente.getSite());
                out.println("<br> <b>CIDADE: </b>" + cliente.getCidade());
                out.println("<br> <b>ESTADO: </b>" + cliente.getEstado());
                out.println("<br> <b>TELEFONE: </b>" + cliente.getNum_tel());
                out.println("<br> <b>NÚMERO CASA: </b>" + cliente.getNumCasa());
                out.println("<br> <b>CELULAR: </b>" + cliente.getCelular());
                out.println("<br> <b>CEP: </b>" + cliente.getCep());
                out.println("<br> <b>TELEFONE OPCIONAL: </b>" + cliente.getTel_opcional());
            }
          

        %>
    </body>
</html>
