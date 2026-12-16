package com.chinnu.dao;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.chinnu.entity.Resident;
import com.chinnu.enums.ResidentRole;
import com.chinnu.util.HibernateUtil;

public class ResidentDAO {

	public Resident isValid(String username, String password) {
		try (Session session = HibernateUtil.getConnection().openSession()) {
			Resident resident = session
					.createQuery("From Resident Where username=:username And password=:password", Resident.class)
					.setParameter("username", username).setParameter("password", password).uniqueResult();
			if (resident != null) {
				return resident;
			} else {
				return null;
			}
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	public void saveResident(Resident resident) {
		Transaction ts = null;
		try (Session session = HibernateUtil.getConnection().openSession()) {
			ts = session.beginTransaction();
			session.persist(resident);
			ts.commit();
		} catch (Exception e) {
			if (ts != null && ts.isActive()) {
				ts.rollback();
			}
			e.printStackTrace();
		}
	}

	public Resident getResident(String email) {
		try (Session session = HibernateUtil.getConnection().openSession()) {
			Resident resident = session.createQuery("From Resident Where email=:email", Resident.class)
					.setParameter("email", email).uniqueResult();
			return resident;
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	public java.util.List<Resident> getAllResidents() {
		try (Session session = HibernateUtil.getConnection().openSession()) {
			return session.createQuery("From Resident", Resident.class).list();
		} catch (Exception e) {
			e.printStackTrace();
			return new java.util.ArrayList<>();
		}
	}

	public Resident getResidentById(int id) {
		try (Session session = HibernateUtil.getConnection().openSession()) {
			return session.get(Resident.class, id);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	public boolean promoteToOwner(String email) {

		Transaction tx = null;

		try (Session session = HibernateUtil.getConnection().openSession()) {

			tx = session.beginTransaction();

			Resident resident = session.createQuery("FROM Resident WHERE email = :email", Resident.class)
					.setParameter("email", email).uniqueResult();

			if (resident == null) {
				tx.rollback();
				return false;
			}

			resident.setRole(ResidentRole.OWNER);

			tx.commit();

			return true;

		} catch (Exception e) {

			if (tx != null && tx.isActive()) {
				tx.rollback();
			}

			e.printStackTrace();
			return false;
		}
	}

	public boolean removeOwner(String email) {

		Transaction tx = null;

		try (Session session = HibernateUtil.getConnection().openSession()) {

			tx = session.beginTransaction();

			Resident resident = session.createQuery("FROM Resident WHERE email = :email", Resident.class)
					.setParameter("email", email).uniqueResult();

			if (resident == null || resident.getRole() != ResidentRole.OWNER) {

				tx.rollback();
				return false;
			}

			resident.setRole(ResidentRole.RESIDENT);

			tx.commit();

			return true;

		} catch (Exception e) {

			if (tx != null && tx.isActive()) {
				tx.rollback();
			}

			e.printStackTrace();
			return false;
		}
	}

}
