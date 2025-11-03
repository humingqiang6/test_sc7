import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExcecaoAleatoria {
    public static void main(String[] args) {
        // Gerar um nome de arquivo aleatório
        String caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder nomeArquivo = new StringBuilder("arquivo_");
        Random random = new Random();
        
        for (int i = 0; i < 10; i++) {
            nomeArquivo.append(caracteres.charAt(random.nextInt(caracteres.length())));
        }
        nomeArquivo.append(".txt");
        
        String nomeCompleto = nomeArquivo.toString();
        
        try {
            // Forçar uma exceção
            int[] array = new int[5];
            int valor = array[10]; // Isso causará uma ArrayIndexOutOfBoundsException
            
        } catch (ArrayIndexOutOfBoundsException e) {
            System.out.println("Exceção capturada: " + e.getClass().getSimpleName() + " - " + e.getMessage());
            
            // Salvar informações da exceção em um arquivo com nome aleatório
            try (FileWriter writer = new FileWriter(nomeCompleto)) {
                writer.write("Exceção lançada e capturada:\n");
                writer.write("Tipo: " + e.getClass().getSimpleName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                
                System.out.println("Exceção salva no arquivo: " + nomeCompleto);
                
            } catch (IOException ioException) {
                System.out.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
}