package com.example.tp.ex1;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class VisitorsBean implements Serializable {
    private List<String> visitors = new ArrayList<>();

    public List<String> getVisitors() {
        return visitors;
    }

    public void setNewName(String nom) {
        if (nom != null && !nom.trim().isEmpty()) {
            visitors.add(nom.trim());
        }
    }
}
