import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
  token: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario en localStorage al inicializar
    const storedUser = localStorage.getItem('currentUser');
    if (storedUser) {
      this.currentUserSubject.next(JSON.parse(storedUser));
    }
  }

  login(username: string, password: string): Observable<any> {
    // Simulación de llamada a API de autenticación
    return new Observable(observer => {
      // Simulación de autenticación exitosa
      setTimeout(() => {
        const mockUser: User = {
          id: 1,
          username: username,
          email: `${username}@example.com`,
          token: 'mock-jwt-token-' + Math.random().toString(36)
        };
        
        // Guardar usuario en localStorage
        localStorage.setItem('currentUser', JSON.stringify(mockUser));
        this.currentUserSubject.next(mockUser);
        
        observer.next({ success: true, user: mockUser });
        observer.complete();
      }, 1000);
    });
  }

  logout(): void {
    // Eliminar usuario de localStorage
    localStorage.removeItem('currentUser');
    this.currentUserSubject.next(null);
  }

  register(username: string, email: string, password: string): Observable<any> {
    // Simulación de registro
    return new Observable(observer => {
      setTimeout(() => {
        const mockUser: User = {
          id: Date.now(),
          username: username,
          email: email,
          token: 'mock-jwt-token-' + Math.random().toString(36)
        };
        
        localStorage.setItem('currentUser', JSON.stringify(mockUser));
        this.currentUserSubject.next(mockUser);
        
        observer.next({ success: true, user: mockUser });
        observer.complete();
      }, 1000);
    });
  }

  isAuthenticated(): boolean {
    return this.currentUserSubject.value !== null;
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  getToken(): string | null {
    const user = this.currentUserSubject.value;
    return user ? user.token : null;
  }
}