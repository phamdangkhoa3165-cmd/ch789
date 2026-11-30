package org.example.model.data;

import jakarta.servlet.ServletContext;
import org.example.model.business.Product;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public final class ProductIO {
    private static final String PRODUCT_FILE = "/WEB-INF/products.txt";

    private ProductIO() {
    }

    public static List<Product> getProducts(ServletContext context) throws IOException {
        InputStream input = context.getResourceAsStream(PRODUCT_FILE);
        if (input == null) {
            throw new IOException("Product catalog was not found at " + PRODUCT_FILE);
        }

        List<Product> products = new ArrayList<>();
        Set<String> productCodes = new HashSet<>();
        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(input, StandardCharsets.UTF_8))) {
            String line;
            int lineNumber = 0;
            while ((line = reader.readLine()) != null) {
                lineNumber++;
                if (line.isBlank() || line.startsWith("#")) {
                    continue;
                }

                String[] fields = line.split("\\|", 3);
                if (fields.length != 3 || fields[0].isBlank() || fields[1].isBlank()) {
                    throw new IOException("Invalid product record on line " + lineNumber
                            + " of " + PRODUCT_FILE);
                }

                String code = fields[0].trim();
                String description = fields[1].trim();
                double price;
                try {
                    price = Double.parseDouble(fields[2].trim());
                } catch (NumberFormatException exception) {
                    throw new IOException("Invalid product price on line " + lineNumber
                            + " of " + PRODUCT_FILE, exception);
                }
                if (!Double.isFinite(price) || price < 0 || !productCodes.add(code)) {
                    throw new IOException("Invalid or duplicate product on line " + lineNumber
                            + " of " + PRODUCT_FILE);
                }

                products.add(new Product(code, description, price));
            }
        }
        return List.copyOf(products);
    }

    public static Product getProduct(String productCode, ServletContext context) throws IOException {
        if (productCode == null || productCode.isBlank()) {
            return null;
        }

        for (Product product : getProducts(context)) {
            if (product.getCode().equals(productCode.trim())) {
                return product;
            }
        }
        return null;
    }
}
