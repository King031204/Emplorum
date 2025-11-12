// auth.js - Enhanced with registration success handling
import { initializeApp } from "https://www.gstatic.com/firebasejs/10.7.1/firebase-app.js";
import { 
  getAuth, 
  createUserWithEmailAndPassword, 
  signInWithEmailAndPassword,
  signOut,
  onAuthStateChanged
} from "https://www.gstatic.com/firebasejs/10.7.1/firebase-auth.js";
import { 
  getDatabase, 
  ref, 
  set, 
  get, 
  push,
  update,
  remove
} from "https://www.gstatic.com/firebasejs/10.7.1/firebase-database.js";

// Your Firebase configuration
const firebaseConfig = {
  databaseURL: "https://emplorum-618map-default-rtdb.firebaseio.com/"
};

// Initialize Firebase
const app = initializeApp(firebaseConfig);
const auth = getAuth(app);
const database = getDatabase(app);

// User registration function
export async function registerUser(email, password, userData) {
  try {
    // Create user with email and password
    const userCredential = await createUserWithEmailAndPassword(auth, email, password);
    const user = userCredential.user;
    
    // Save additional user data to database
    await set(ref(database, 'users/' + user.uid), {
      email: email,
      firstName: userData.firstName,
      lastName: userData.lastName,
      phone: userData.phone,
      createdAt: new Date().toISOString(),
      role: 'student' // Default role
    });
    
    return { success: true, user: user };
  } catch (error) {
    console.error("Registration error:", error);
    return { success: false, error: error.message };
  }
}

// User login function
export async function loginUser(email, password) {
  try {
    const userCredential = await signInWithEmailAndPassword(auth, email, password);
    return { success: true, user: userCredential.user };
  } catch (error) {
    console.error("Login error:", error);
    return { success: false, error: error.message };
  }
}

// User logout function
export async function logoutUser() {
  try {
    await signOut(auth);
    return { success: true };
  } catch (error) {
    console.error("Logout error:", error);
    return { success: false, error: error.message };
  }
}

// Create registration record
export async function createRegistration(userId, registrationData) {
  try {
    // Generate a unique ID for the registration
    const registrationRef = push(ref(database, 'registrations'));
    const registrationId = registrationRef.key;
    
    // Save registration data
    await set(registrationRef, {
      ...registrationData,
      userId: userId,
      status: 'pending',
      submittedAt: new Date().toISOString(),
      lastUpdated: new Date().toISOString(),
      registrationId: registrationId // Store the ID for easy reference
    });
    
    return { success: true, registrationId: registrationId };
  } catch (error) {
    console.error("Registration creation error:", error);
    return { success: false, error: error.message };
  }
}

// Get user registrations
export async function getUserRegistrations(userId) {
  try {
    const snapshot = await get(ref(database, 'registrations'));
    if (snapshot.exists()) {
      const registrations = [];
      snapshot.forEach((childSnapshot) => {
        const registration = childSnapshot.val();
        if (registration.userId === userId) {
          registrations.push({
            id: childSnapshot.key,
            ...registration
          });
        }
      });
      
      // Sort by submission date (newest first)
      registrations.sort((a, b) => new Date(b.submittedAt) - new Date(a.submittedAt));
      
      return { success: true, registrations: registrations };
    } else {
      return { success: true, registrations: [] };
    }
  } catch (error) {
    console.error("Get registrations error:", error);
    return { success: false, error: error.message };
  }
}

// Get specific registration
export async function getRegistration(registrationId) {
  try {
    const snapshot = await get(ref(database, 'registrations/' + registrationId));
    if (snapshot.exists()) {
      return { 
        success: true, 
        registration: {
          id: registrationId,
          ...snapshot.val()
        }
      };
    } else {
      return { success: false, error: "Registration not found" };
    }
  } catch (error) {
    console.error("Get registration error:", error);
    return { success: false, error: error.message };
  }
}

// Update registration
export async function updateRegistration(registrationId, updates) {
  try {
    await update(ref(database, 'registrations/' + registrationId), {
      ...updates,
      lastUpdated: new Date().toISOString()
    });
    
    return { success: true };
  } catch (error) {
    console.error("Update registration error:", error);
    return { success: false, error: error.message };
  }
}

// Delete registration
export async function deleteRegistration(registrationId) {
  try {
    await remove(ref(database, 'registrations/' + registrationId));
    return { success: true };
  } catch (error) {
    console.error("Delete registration error:", error);
    return { success: false, error: error.message };
  }
}

// Get user data
export async function getUserData(userId) {
  try {
    const snapshot = await get(ref(database, 'users/' + userId));
    if (snapshot.exists()) {
      return { success: true, userData: snapshot.val() };
    } else {
      return { success: false, error: "User data not found" };
    }
  } catch (error) {
    console.error("Get user data error:", error);
    return { success: false, error: error.message };
  }
}

// Get registration statistics for user
export async function getRegistrationStats(userId) {
  try {
    const result = await getUserRegistrations(userId);
    if (result.success) {
      const registrations = result.registrations;
      const stats = {
        total: registrations.length,
        pending: registrations.filter(r => r.status === 'pending').length,
        approved: registrations.filter(r => r.status === 'approved').length,
        rejected: registrations.filter(r => r.status === 'rejected').length,
        underReview: registrations.filter(r => r.status === 'under-review').length
      };
      return { success: true, stats: stats };
    } else {
      return { success: false, error: result.error };
    }
  } catch (error) {
    console.error("Get registration stats error:", error);
    return { success: false, error: error.message };
  }
}

export { auth, onAuthStateChanged, database };