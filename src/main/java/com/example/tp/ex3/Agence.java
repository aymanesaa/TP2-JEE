package com.example.tp.ex3;

import java.io.Serializable;

public class Agence implements Serializable {
    private String nom;
    private String ville;
    private String codePostal;

    public Agence() {}

    public Agence(String nom, String ville, String codePostal) {
        this.nom = nom;
        this.ville = ville;
        this.codePostal = codePostal;
    }
    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getVille() {
        return ville;
    }

    public void setVille(String ville) {
        this.ville = ville;
    }

    public String getCodePostal() {
        return codePostal;
    }

    public void setCodePostal(String codePostal) {
        this.codePostal = codePostal;
    }
}
