import { Component, OnInit } from '@angular/core';
import { HttpDataService, ApiResponse } from './http-data.service';

interface User {
  id: number;
  name: string;
  email: string;
  phone: string;
}

@Component({
  selector: 'app-data',
  template: `
    <div>
      <h2>Users Data</h2>
      <button (click)="loadUsers()">Load Users</button>
      <div *ngIf="loading">Loading...</div>
      <ul *ngIf="users.length > 0">
        <li *ngFor="let user of users">
          {{user.name}} - {{user.email}}
        </li>
      </ul>
      <div *ngIf="error" class="error">{{error}}</div>
    </div>
  `,
  styles: [`
    .error { color: red; }
    button { padding: 8px 16px; margin: 10px 0; }
  `]
})
export class DataComponent implements OnInit {
  users: User[] = [];
  loading = false;
  error: string | null = null;

  constructor(private httpDataService: HttpDataService) { }

  ngOnInit(): void {
    this.loadUsers();
  }

  loadUsers(): void {
    this.loading = true;
    this.error = null;
    
    this.httpDataService.get<User[]>('users').subscribe({
      next: (response: ApiResponse<User[]>) => {
        this.users = response as unknown as User[];
        this.loading = false;
      },
      error: (err) => {
        this.error = `Error loading users: ${err}`;
        this.loading = false;
      }
    });
  }

  addUser(userData: Partial<User>): void {
    this.httpDataService.post<User>('users', userData).subscribe({
      next: (response: ApiResponse<User>) => {
        console.log('User added:', response);
        this.loadUsers(); // Refresh the list
      },
      error: (err) => {
        this.error = `Error adding user: ${err}`;
      }
    });
  }
}