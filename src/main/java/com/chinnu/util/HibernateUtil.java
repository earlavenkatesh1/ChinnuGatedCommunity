package com.chinnu.util;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;


public class HibernateUtil {

	static SessionFactory sessionFactory = null;
	public static SessionFactory getConnection() {
		if(sessionFactory==null) {
			Configuration cfg = new Configuration();
			cfg.configure("hibernate.cfg.xml");
//			cfg.addAnnotatedClass(TestDb.class);
			

			sessionFactory = cfg.buildSessionFactory();
		}
		return sessionFactory;
	}
}
