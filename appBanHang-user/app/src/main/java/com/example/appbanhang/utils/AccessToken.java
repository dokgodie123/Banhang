package com.example.appbanhang.utils;

import android.util.Log;

import com.google.auth.oauth2.GoogleCredentials;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

public class AccessToken {
    private static final String firebaseMessagingScope = "https://www.googleapis.com/auth/firebase.messaging";
    public String getAccessToken() {
        try {
            String jsonString = "{\n" +
                    "  \"type\": \"service_account\",\n" +
                    "  \"project_id\": \"appbanhang-5f4ed\",\n" +
                    "  \"private_key_id\": \"c502202f04997d7e7b125160656f53175ff7948d\",\n" +
                    "  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCKTZZWWDzXTS5J\\nkWUSgqHMj1QmbPOrPMRt2Dj3ogxBRso8Pd5bb2nxYsVXTjXxouICfVDSLSr6FOML\\nxGhs2y/EfkTvbdLspiw4bDL3OzEt9uvW9WPQ0oC1PaHiccM+V+nYT72rbwNGcu9f\\nBEadmd/bsDFFhH2XfAirQnGYoafA135zn4gWs6SLx3leTftThvkF2LnO7lI2G9vN\\nbiXzcb7FZdheGnvKM2MT16hKtEwb0EityUEeWlWn4oYcYUlxxodmZyyu/p2YcI28\\n7CngTaLJ+UyiO4fPqY8hg0Rpi9zPtZjXc5jCUv5YftdATOArb/G8x2y5566NFnKx\\n+MgQVkkrAgMBAAECggEAJn9LWjSMlve+ay8EHd9r71d0Oo/4UdGD8fmOfevHEoKE\\nd7lXBEeii1UNjmxQWrcWx0+fqCl3fY5D1vowgSCQDteBE86TuFjXFUuU8jmxSlSh\\nuD+tLarytcB2p+Q3z0pEZvhnWOl5VWpX1DCKAYOcCvhj9rBXD0ww048WtMBGxEgv\\nAv3hPKUNkW5VUY8nDMUg+KbeTVLL8JqChggJwbtCYZt3JpPI8J34X8u5lm5Uj8LB\\n5qbd00tERP2SwFtAG2/KmI4UfzRduMNAkiayNgLD8tsl1tDlByWqqccu0RNLOdlC\\nVvJjd1a2G6DF85o3x1fZxxdnfIDkB021+VZ6cm9slQKBgQC8841SFA89cIjTgvus\\nGAwY5XAk8VjhDsgOA05G/C1kbql2T3EXARZgddeal+QG4ciCR5jF06ig8N2kROXA\\nj2E1+N/hqh4Hnd/LPHJ109EBTR1vCcJATqBcCc7aJQa9JqUlIdLKw6j+4Oh/rhjj\\n4APMZcCJy39oalGS5vlVMI/ADQKBgQC7YR2RT0tWmoiu8AyFYy1jU2Lgrx5aVkwM\\ne2z3EjJImk7F/KFGd+QAKFvaZBwVrljHd4tuTUSY4GQbnDhxUe7LI78k8W3jBqtg\\nQcyu8BO4LXqZWIdCL1UF/2/Bq2qo8BYZAp/6WbVvico6hGYpq4UNk1pY/I+95i1w\\nPFLGDpIoFwKBgQCMYGEglniQC7gLc6doPmFWaba8K3X9lg64omoYQKe0kqZhmDmL\\nfqpSNZpdZvToy/s8FtcAOfRwxSHVNb5/JcZx45jovYsb24V1J05eDWSck98HLHfd\\ncMygNEUyOgncowZUJOHG9D/sQ8lXek9RlI8d3oaBmObp+vrpqaGZUb+qTQKBgGyz\\nmxaIHJmCDpcFtQ3Qii0b27mifYZEl9uJ4p22VatesSIUO28I8CDTSO35s300ZlZY\\n2G9FrezOB+UojGnY8SGxfBqvYGMapGKz6Uz3A0mOQJgjDlxr3vQayjdc/QRCO1+I\\n8UunrSSml8W4txenZAmLGReUdMLifCunIxG4tDtDAoGAMhssEtUQNkGxkDYK+XoC\\n2RZcJidarcvsZryGwvJJb+nTn4rhf399x54AOxdcqUCuiisKQwP2neV+P0Elvr6Y\\ngUu2N2tiEEZYnZaFn9+KY8f2JNsFxOhtK2CyBD8ANLnP8OzKeLQw6UCAo5zyhxkz\\nxCgSPGbU6ztVqoFTO5Wn/RI=\\n-----END PRIVATE KEY-----\\n\",\n" +
                    "  \"client_email\": \"firebase-adminsdk-fbsvc@appbanhang-5f4ed.iam.gserviceaccount.com\",\n" +
                    "  \"client_id\": \"108349903523673709203\",\n" +
                    "  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n" +
                    "  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n" +
                    "  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n" +
                    "  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40appbanhang-5f4ed.iam.gserviceaccount.com\",\n" +
                    "  \"universe_domain\": \"googleapis.com\"\n" +
                    "}\n";
            InputStream stream = new ByteArrayInputStream(jsonString.getBytes(StandardCharsets.UTF_8));
            GoogleCredentials googleCredentials = GoogleCredentials.fromStream(stream).createScoped(firebaseMessagingScope);
            googleCredentials.refresh();
            return googleCredentials.getAccessToken().getTokenValue();
        } catch (Exception e) {
            Log.e("AccessToken", "getAccessToken: " + e.getLocalizedMessage());
            return null;
        }
    }
}
