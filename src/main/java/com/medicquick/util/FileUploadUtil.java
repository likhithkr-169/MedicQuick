package com.medicquick.util;

import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

public class FileUploadUtil {

    private static final long MAX_FILE_SIZE = 5 * 1024 * 1024; // 5 MB
    private static final String[] ALLOWED_TYPES = {"image/jpeg", "image/png", "image/gif", "application/pdf"};

    public static String savePrescription(Part filePart, String uploadDir) throws IOException {
        if (filePart == null || filePart.getSize() == 0) {
            throw new IOException("No file selected");
        }
        if (filePart.getSize() > MAX_FILE_SIZE) {
            throw new IOException("File size exceeds 5 MB limit");
        }
        if (!isAllowedType(filePart.getContentType())) {
            throw new IOException("Only JPG, PNG, GIF and PDF files are allowed");
        }

        String originalName = getFileName(filePart);
        String extension    = getExtension(originalName);
        String uniqueName   = UUID.randomUUID().toString() + "." + extension;

        File dir = new File(uploadDir);
        if (!dir.exists()) dir.mkdirs();

        filePart.write(uploadDir + File.separator + uniqueName);
        return uniqueName;
    }

    public static String saveMedicineImage(Part filePart, String uploadDir) throws IOException {
        if (filePart == null || filePart.getSize() == 0) {
            return null; // image is optional
        }
        if (!filePart.getContentType().startsWith("image/")) {
            throw new IOException("Only image files are allowed");
        }
        if (filePart.getSize() > MAX_FILE_SIZE) {
            throw new IOException("Image size exceeds 5 MB limit");
        }

        String originalName = getFileName(filePart);
        String extension    = getExtension(originalName);
        String uniqueName   = UUID.randomUUID().toString() + "." + extension;

        File dir = new File(uploadDir);
        if (!dir.exists()) dir.mkdirs();

        filePart.write(uploadDir + File.separator + uniqueName);
        return uniqueName;
    }

    public static String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        if (contentDisposition == null) return "file";
        for (String token : contentDisposition.split(";")) {
            if (token.trim().startsWith("filename")) {
                String name = token.substring(token.indexOf('=') + 1).trim().replace("\"", "");
                return new File(name).getName(); // strip path for security
            }
        }
        return "file";
    }

    private static String getExtension(String filename) {
        int dot = filename.lastIndexOf('.');
        return (dot >= 0) ? filename.substring(dot + 1).toLowerCase() : "bin";
    }

    private static boolean isAllowedType(String contentType) {
        if (contentType == null) return false;
        for (String allowed : ALLOWED_TYPES) {
            if (allowed.equalsIgnoreCase(contentType)) return true;
        }
        return false;
    }
}
