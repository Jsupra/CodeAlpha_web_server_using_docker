import io.javalin.Javalin;

public class Main {
    public static void main(String[] args) {
        Javalin app = Javalin.create(config -> {
            config.routes.get("/", ctx -> {
                ctx.result("Hello World!");
            });
            config.routes.get("/home", ctx -> {
                ctx.html("<h1>Hello World!</h1>");
            });
            config.routes.get("/health", ctx -> {
                ctx.json("server okay");
                ctx.status(200);
            });
        }).start(8080);

    }
}