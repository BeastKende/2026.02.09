##  `frontend/app/types.ts` (Login válasz típusai)

```ts
export interface User {
  id: number;
  username: string;
  role: string;
}

export interface LoginResponse {
  success: boolean;
  message: string;
  user?: User;
  error?: string;
}
```


***



##  `frontend/app/page.module.css` Csili vili AI-s belépési stílus

```css
.container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f3f4f6;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.card {
  background: white;
  padding: 2.5rem;
  border-radius: 12px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
  text-align: center;
  animation: fadeIn 0.5s ease-out;
}

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(-20px); }
  to { opacity: 1; transform: translateY(0); }
}

.title {
  margin-bottom: 1.5rem;
  color: #1f2937;
  font-size: 1.8rem;
}

.successTitle {
  color: #10b981;
  margin-bottom: 1rem;
}

.welcomeText {
  font-size: 1.1rem;
  color: #4b5563;
  margin-bottom: 1rem;
}

.roleTag {
  display: inline-block;
  background-color: #e5e7eb;
  padding: 0.5rem 1rem;
  border-radius: 9999px;
  font-size: 0.9rem;
  font-weight: bold;
  color: #374151;
  margin-bottom: 2rem;
}

.form {
  display: flex;
  flex-direction: column;
  gap: 1.2rem;
}

.inputGroup {
  text-align: left;
}

.inputGroup label {
  display: block;
  margin-bottom: 0.5rem;
  color: #6b7280;
  font-size: 0.9rem;
  font-weight: 500;
}

.inputGroup input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #d1d5db;
  border-radius: 6px;
  font-size: 1rem;
  transition: border-color 0.2s;
  box-sizing: border-box; /* FONTOS */
  color: #000;
}

.inputGroup input:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.loginBtn {
  background-color: #2563eb;
  color: white;
  padding: 0.8rem;
  border: none;
  border-radius: 6px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: background-color 0.2s;
}

.loginBtn:hover {
  background-color: #1d4ed8;
}

.loginBtn:disabled {
  background-color: #93c5fd;
  cursor: not-allowed;
}

.logoutBtn {
  background-color: #ef4444;
  color: white;
  padding: 0.8rem 1.5rem;
  border: none;
  border-radius: 6px;
  font-size: 1rem;
  cursor: pointer;
  font-weight: 600;
  transition: background-color 0.2s;
  width: 100%;
}

.logoutBtn:hover {
  background-color: #dc2626;
}

.errorBox {
  background-color: #fee2e2;
  color: #b91c1c;
  padding: 0.75rem;
  border-radius: 6px;
  font-size: 0.9rem;
  text-align: left;
  border: 1px solid #fecaca;
}
```


***

## `frontend/app/globals.css` 

```css
* {
  box-sizing: border-box;
  padding: 0;
  margin: 0;
}

html,
body {
  max-width: 100vw;
  overflow-x: hidden;
  font-family: -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, Oxygen,
    Ubuntu, Cantarell, Fira Sans, Droid Sans, Helvetica Neue, sans-serif;
}
```



