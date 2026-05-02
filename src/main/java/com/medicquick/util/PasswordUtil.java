package com.medicquick.util;

import java.math.BigInteger;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class PasswordUtil {

    public static String hash(String plainText) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] bytes = md.digest(plainText.getBytes());
            BigInteger bi = new BigInteger(1, bytes);
            String hex = bi.toString(16);
            // Pad to 64 characters
            while (hex.length() < 64) hex = "0" + hex;
            return hex;
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 not available", e);
        }
    }

    public static boolean verify(String plainText, String hashedPassword) {
        return hash(plainText).equals(hashedPassword);
    }
}
