package com.gestionstock.exceptions;

public class StockInsuffisantException extends Exception {

    public StockInsuffisantException(String message) {
        super(message);
    }
}