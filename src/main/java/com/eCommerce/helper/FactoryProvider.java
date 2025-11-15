package com.eCommerce.helper;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

public class FactoryProvider {
    public static  SessionFactory factory; ;

   public static SessionFactory getFactory() {
        if (FactoryProvider.factory == null) {
            FactoryProvider.factory = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
        }
        return FactoryProvider.factory;
    }

    public static void closeFactory() {
        if (FactoryProvider.factory != null) {
            FactoryProvider.factory.close();
        }
    }

}
