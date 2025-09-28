package lk.jiat.app.core.interceptor;

import jakarta.interceptor.AroundInvoke;
import jakarta.interceptor.Interceptor;
import jakarta.interceptor.InvocationContext;

@Logging
@Interceptor
public class LoggingInterceptor {
    @AroundInvoke
    public Object logMethodCall(InvocationContext ctx) throws Exception {
        long start = System.currentTimeMillis();

        System.out.println("Calling: " + ctx.getMethod().getName());
        System.out.println("Params: " + java.util.Arrays.toString(ctx.getParameters()));

        try {
            return ctx.proceed();
        } finally {
            long duration = System.currentTimeMillis() - start;
            System.out.println("Completed: " + ctx.getMethod().getName() + " | Duration: " + duration + " ms");
        }
    }
}
