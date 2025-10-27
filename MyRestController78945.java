import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class MyRestController78945 {
    
    @GetMapping("/hello")
    public String sayHello() {
        return "Hello, World!";
    }
}