
package com.chinnu.dao;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.chinnu.entity.Complaint;
import com.chinnu.enums.ComplaintStatus;
import com.chinnu.util.HibernateUtil;

public class ComplaintDAO {

	public boolean saveComplaint(Complaint complaint) {

		Transaction ts = null;

		try (Session session = HibernateUtil.getConnection().openSession()) {

			ts = session.beginTransaction();

			session.persist(complaint);

			ts.commit();

			return true;

		} catch (Exception e) {

			if (ts != null && ts.isActive()) {
				ts.rollback();
			}

			e.printStackTrace();
			return false;
		}
	}

	public java.util.List<Complaint> getComplaintsByResident(String email) {

		try (Session session = HibernateUtil.getConnection().openSession()) {

			return session.createQuery("FROM Complaint c WHERE c.resident.email = :email ORDER BY c.createdAt DESC",
					Complaint.class).setParameter("email", email).list();

		} catch (Exception e) {
			e.printStackTrace();
			return new java.util.ArrayList<>();
		}
	}

	public java.util.List<Complaint> getAllComplaints() {

		try (Session session = HibernateUtil.getConnection().openSession()) {

			return session
					.createQuery("SELECT c FROM Complaint c " + "JOIN FETCH c.resident " + "ORDER BY c.createdAt DESC",
							Complaint.class)
					.list();

		} catch (Exception e) {
			e.printStackTrace();
			return new java.util.ArrayList<>();
		}
	}

	public boolean updateComplaintStatus(Long complaintId, ComplaintStatus status) {

		Transaction ts = null;

		try (Session session = HibernateUtil.getConnection().openSession()) {

			ts = session.beginTransaction();

			Complaint complaint = session.get(Complaint.class, complaintId);

			if (complaint == null) {
				ts.rollback();
				return false;
			}

			complaint.setStatus(status);

			ts.commit();

			return true;

		} catch (Exception e) {

			if (ts != null && ts.isActive()) {
				ts.rollback();
			}

			e.printStackTrace();
			return false;
		}
	}
}
