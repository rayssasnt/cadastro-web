<%-- 
    Document   : cliente
    Created on : 28 de set. de 2025, 19:43:23
    Author     : rayss
--%>

<%@page import="modelDAO.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Cliente"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Cadastro de Clientes</h1>
        <%
            //criando obj cliente
            Cliente cliente = new Cliente();
            
            cliente.setCpf_cnpj(request.getParameter("cpf_cnpj"));
            cliente.setNome(request.getParameter("nome"));
            cliente.setReferencia(request.getParameter("referencia"));
            
            cliente.setCep(Integer.parseInt(request.getParameter("cep")));
            cliente.setCaixa_postal(request.getParameter("caixa_postal"));
            cliente.setEndereco(request.getParameter("endereco"));         
            cliente.setNumCasa(Integer.parseInt(request.getParameter("num_casa")));
            cliente.setComplemento(request.getParameter("comple"));
            cliente.setBairro(request.getParameter("bairro"));
            cliente.setCidade(request.getParameter("cidade"));
            cliente.setEstado(request.getParameter("estado"));
                
            cliente.setNum_tel(Integer.parseInt(request.getParameter("num_tel")));
            cliente.setTel_opcional(Integer.parseInt(request.getParameter("tel_op")));
            cliente.setFax(request.getParameter("fax"));
            cliente.setCelular(Integer.parseInt(request.getParameter("celular")));
            cliente.setEmail(request.getParameter("email"));  
            cliente.setSite(request.getParameter("site"));  
           
            // criando obj DAO e gravando com o método cadastrar
            ClienteDAO cDao = new ClienteDAO();
            
           //condição onde se a class DAO gravar o cliente mostrar na tela
           //caso não retornar não cadastrado
            if(cDao.cadastrar(cliente)){ 
                out.println("Cliente inserido com sucesso!");
                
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
            else{
                out.println("Cliente NÃO inserido !");
            }
    
        %>
    </body>
</html>
