// Tipo TypeScript para una respuesta de API genérica

export interface ApiResponse<T = unknown> {
  success: boolean;
  data?: T;
  error?: ApiError;
  meta?: {
    timestamp: string;
    requestId: string;
    version: string;
  };
}

export interface ApiError {
  code: string;
  message: string;
  details?: Record<string, unknown>;
}

// Ejemplo de uso con un tipo específico
export interface UserData {
  id: number;
  name: string;
  email: string;
}

// Tipo de respuesta específica para usuarios
export type UserApiResponse = ApiResponse<UserData>;
