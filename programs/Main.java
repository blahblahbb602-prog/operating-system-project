/* Main.java - Java example (Section 5.1, compiled to bytecode).
 * Compile:  javac Main.java     (produces Main.class - bytecode)
 * Run:      java Main           (the JVM interprets/JIT-compiles it)
 * Java is compiled, but not to native code: javac makes .class
 * bytecode, and the Java Virtual Machine (JVM) runs that bytecode.
 * The class name (Main) must match the file name (Main.java).
 */
public class Main {
    public static void main(String[] args) {
        String name = args.length > 0 ? args[0] : "student";
        int total = 0;
        System.out.println("Hello from Java, " + name + "!");
        for (int i = 1; i <= 5; i++) {
            total += i;
            System.out.println("  count so far: " + total);
        }
        System.out.println("Java program finished successfully.");
    }
}
