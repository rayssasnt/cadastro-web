package modelDAO;
import model.Cliente;
import config.ConectaBanco;
import java.sql.*;

public class ClienteDAO {
    public boolean cadastrar (Cliente cliente)throws ClassNotFoundException {
        
        Connection conn = null;
        try{
            conn = ConectaBanco.conectar();
            
            Statement stmt = conn.createStatement();
            
            //ação para inserir os dados na tebela 
            
            String sql = "INSERT INTO dados_cliente (Nome, Email, complemento, CPF_CNPJ, caixa_postal, fax, referencia, bairro, endereco, site, cidade, estado, Telefone, num_casa, Celular, CEP, Telefone_2) VALUES ('"
            + cliente.getNome() + "','"
            + cliente.getEmail() + "','"
            + cliente.getComplemento() + "','"
            + cliente.getCpf_cnpj() + "','"
            + cliente.getCaixa_postal() + "','"
            + cliente.getFax() + "','"
            + cliente.getReferencia() + "','"
            + cliente.getBairro() + "','"
            + cliente.getEndereco() + "','"
            + cliente.getSite() + "','"
            + cliente.getCidade() + "','"
            + cliente.getEstado() + "','"
            + cliente.getNum_tel() + "','"
            + cliente.getNumCasa() + "','"
            + cliente.getCelular() + "','"
            + cliente.getCep() + "','"
            + cliente.getTel_opcional() + "')";

            stmt.executeUpdate(sql); //  INSERT
            conn.close(); //fecha a Connection
                    
        }catch(SQLException ex){ // caso houver algum erro no banco
            System.out.println("Erro SQL: " + ex);
            return false;      
        }
        return true;
    }
    
    // método para consultar nome
    public Cliente consult_nome(Cliente c_cliente) throws ClassNotFoundException{
        Connection conn = null;
        try{
            conn = ConectaBanco.conectar();
            Statement stmt = conn.createStatement();        
            
            String sql = "SELECT * FROM dados_cliente WHERE Nome like '" + c_cliente.getNome() + "%'";
            ResultSet rs = stmt.executeQuery(sql); // SELECT
            
            if(rs.next()){ 

                Cliente cliente = new Cliente();
            
                cliente.setCpf_cnpj(rs.getString("CPF_CNPJ"));
                cliente.setNome(rs.getString("Nome"));
                cliente.setReferencia(rs.getString("referencia"));
                cliente.setCep(Integer.parseInt(rs.getString("CEP")));
                cliente.setCaixa_postal(rs.getString("caixa_postal"));
                cliente.setEndereco(rs.getString("endereco"));         
                cliente.setNumCasa(Integer.parseInt(rs.getString("num_casa")));
                cliente.setComplemento(rs.getString("complemento"));
                cliente.setBairro(rs.getString("bairro"));
                cliente.setCidade(rs.getString("cidade"));
                cliente.setEstado(rs.getString("estado"));
                cliente.setNum_tel(Integer.parseInt(rs.getString("Telefone")));
                cliente.setTel_opcional(Integer.parseInt(rs.getString("Telefone_2")));
                cliente.setFax(rs.getString("fax"));
                cliente.setCelular(Integer.parseInt(rs.getString("celular")));
                cliente.setEmail(rs.getString("Email"));  
                cliente.setSite(rs.getString("site")); 
                
                conn.close();
                return cliente;
            } else {
                conn.close();
                return null;                               
            }
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex);
            return null;
        }  
    }
}