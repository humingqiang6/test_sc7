import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T> {
  data: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class AngularHttpServiceFj7n76qp {
  private baseUrl: string = '';

  constructor(private http: HttpClient) {}

  /**
   * Set base URL for API requests
   */
  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }

  /**
   * GET request with optional parameters
   */
  get<T>(endpoint: string, params?: any, headers?: HttpHeaders): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    let options: any = {};
    if (params) {
      options.params = new HttpParams({ fromObject: params });
    }
    if (headers) {
      options.headers = headers;
    }

    return this.http.get<ApiResponse<T>>(url, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      );
  }

  /**
   * POST request
   */
  post<T>(endpoint: string, body: any, headers?: HttpHeaders): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    let options: any = {};
    if (headers) {
      options.headers = headers;
    }

    return this.http.post<ApiResponse<T>>(url, body, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      );
  }

  /**
   * PUT request
   */
  put<T>(endpoint: string, body: any, headers?: HttpHeaders): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    let options: any = {};
    if (headers) {
      options.headers = headers;
    }

    return this.http.put<ApiResponse<T>>(url, body, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      );
  }

  /**
   * DELETE request
   */
  delete<T>(endpoint: string, headers?: HttpHeaders): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    let options: any = {};
    if (headers) {
      options.headers = headers;
    }

    return this.http.delete<ApiResponse<T>>(url, options)
      .pipe(
        retry(1),
        catchError(this.handleError)
      );
  }

  /**
   * Error handling method
   */
  private handleError(error: any) {
    let errorMessage = '';
    if (error.error instanceof ErrorEvent) {
      // Client-side errors
      errorMessage = `Error: ${error.error.message}`;
    } else {
      // Server-side errors
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }
    console.error(errorMessage);
    return throwError(() => errorMessage);
  }
}