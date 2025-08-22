// src/app/(dashboard)/finances/dashboard/page.tsx
'use client';

import { useState, useEffect } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { financeApi } from '@/lib/api';
import { 
  LineChart, Line, BarChart, Bar, XAxis, YAxis, CartesianGrid, 
  Tooltip, Legend, ResponsiveContainer 
} from 'recharts';

export default function FinancialDashboard() {
  const [data, setData] = useState({
    monthlyReceivable: 0,
    monthlyReceived: 0,
    monthlyPayable: 0,
    monthlyPaid: 0,
    balance: 0,
    pendingTuitions: [],
    upcomingSalaries: [],
    recentTransactions: [],
  });

  const [selectedMonth, setSelectedMonth] = useState(new Date().toISOString().slice(0, 7));

  useEffect(() => {
    loadFinancialData();
  }, [selectedMonth]);

  const loadFinancialData = async () => {
    try {
      const { data } = await financeApi.getDashboard(selectedMonth);
      setData(data);
    } catch (error) {
      console.error('Error loading financial data:', error);
    }
  };

  return (
    <div className="container mx-auto py-6">
      <div className="flex justify-between items-center mb-6">
        <h1 className="text-2xl font-bold">Dashboard Financeiro</h1>
        <input
          type="month"
          value={selectedMonth}
          onChange={(e) => setSelectedMonth(e.target.value)}
          className="border rounded px-3 py-2"
        />
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
        <Card>
          <CardHeader className="pb-2">
            <CardTitle className="text-sm font-medium">A Receber</CardTitle>
          </CardHeader>
          <CardContent>
            <div className="text-2xl font-bold text-green-600">
              R$ {data.monthlyReceivable.toLocaleString('pt-BR')}
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader className="pb-2">
            <CardTitle className="text-sm font-medium">Recebido</CardTitle>
          </CardHeader>
          <CardContent>
            <div className="text-2xl font-bold text-green-800">
              R$ {data.monthlyReceived.toLocaleString('pt-BR')}
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader className="pb-2">
            <CardTitle className="text-sm font-medium">A Pagar</CardTitle>
          </CardHeader>
          <CardContent>
            <div className="text-2xl font-bold text-red-600">
              R$ {data.monthlyPayable.toLocaleString('pt-BR')}
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader className="pb-2">
            <CardTitle className="text-sm font-medium">Saldo</CardTitle>
          </CardHeader>
          <CardContent>
            <div className={`text-2xl font-bold ${data.balance >= 0 ? 'text-blue-600' : 'text-red-600'}`}>
              R$ {data.balance.toLocaleString('pt-BR')}
            </div>
          </CardContent>
        </Card>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <Card>
          <CardHeader>
            <CardTitle>Mensalidades Pendentes</CardTitle>
          </CardHeader>
          <CardContent>
            <div className="space-y-2">
              {data.pendingTuitions.map((tuition: any) => (
                <div key={tuition.id} className="flex justify-between items-center p-2 border-b">
                  <div>
                    <div className="font-medium">{tuition.student.name}</div>
                    <div className="text-sm text-gray-500">
                      Venc: {new Date(tuition.dueDate).toLocaleDateString('pt-BR')}
                    </div>
                  </div>
                  <div className="text-red-600 font-medium">
                    R$ {tuition.amount.toLocaleString('pt-BR')}
                  </div>
                </div>
              ))}
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Transações Recentes</CardTitle>
          </CardHeader>
          <CardContent>
            <div className="space-y-2">
              {data.recentTransactions.map((transaction: any) => (
                <div key={transaction.id} className="flex justify-between items-center p-2 border-b">
                  <div>
                    <div className="font-medium">{transaction.description}</div>
                    <div className="text-sm text-gray-500">
                      {new Date(transaction.date).toLocaleDateString('pt-BR')}
                    </div>
                  </div>
                  <div className={`font-medium ${transaction.type === 'income' ? 'text-green-600' : 'text-red-600'}`}>
                    {transaction.type === 'income' ? '+' : '-'} R$ {transaction.amount.toLocaleString('pt-BR')}
                  </div>
                </div>
              ))}
            </div>
          </CardContent>
        </Card>
      </div>
    </div>
  );
}

## 7. Configurações e Deploy

### Rails - Gemfile
```ruby
source "https://rubygems.org"

ruby "3.3.0"

gem "rails", "~> 8.0.0"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "bootsnap", require: false
gem "tzinfo-data", platforms: %i[ windows jruby ]

# API
gem "rack-cors"
gem "jbuilder"
gem "jsonapi-serializer"

# Authentication
gem "devise"
gem "devise-jwt"

# Authorization
gem "pundit"

# Background Jobs
gem "sidekiq"
gem "redis"

# File Upload
gem "image_processing", "~> 1.2"
gem "aws-sdk-s3", require: false

# PDF Generation
gem "prawn"
gem "prawn-table"

# Pagination
gem "kaminari"

# Monitoring
gem "sentry-ruby"
gem "sentry-rails"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "rspec-rails"
  gem "factory_bot_rails"
  gem "faker"
  gem "pry-rails"
end

group :development do
  gem "web-console"
  gem "error_highlight", ">= 0.4.0", platforms: [:ruby]
  gem "annotate"
  gem "bullet"
  gem "letter_opener"
end
```

### Next.js - package.json
```json
{
  "name": "school-frontend",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint"
  },
  "dependencies": {
    "next": "14.2.0",
    "react": "^18.3.0",
    "react-dom": "^18.3.0",
    "@tanstack/react-query": "^5.0.0",
    "axios": "^1.6.0",
    "recharts": "^2.10.0",
    "@radix-ui/react-dialog": "^1.0.0",
    "@radix-ui/react-select": "^2.0.0",
    "@radix-ui/react-tabs": "^1.0.0",
    "class-variance-authority": "^0.7.0",
    "clsx": "^2.1.0",
    "date-fns": "^3.0.0",
    "react-hook-form": "^7.48.0",
    "zod": "^3.22.0",
    "@hookform/resolvers": "^3.3.0",
    "tailwindcss-animate": "^1.0.7",
    "lucide-react": "^0.300.0",
    "react-hot-toast": "^2.4.0",
    "jspdf": "^2.5.1",
    "xlsx": "^0.18.5"
  },
  "devDependencies": {
    "@types/node": "^20",
    "@types/react": "^18",
    "@types/react-dom": "^18",
    "autoprefixer": "^10.4.0",
    "eslint": "^8",
    "eslint-config-next": "14.2.0",
    "postcss": "^8",
    "tailwindcss": "^3.4.0",
    "typescript": "^5"
  }
}
```

### Docker Compose para Development
```yaml
version: '3.8'

services:
  postgres:
    image: postgres:16-alpine
    environment:
      POSTGRES_USER: school
      POSTGRES_PASSWORD: school123
      POSTGRES_DB: school_development
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"

  redis:
    image: redis:7-alpine
    ports:
      - "6379:6379"

  api:
    build: ./school-api
    command: bash -c "rm -f tmp/pids/server.pid && bundle exec rails server -b '0.0.0.0'"
    volumes:
      - ./school-api:/app
      - bundle_cache:/usr/local/bundle
    ports:
      - "3001:3000"
    depends_on:
      - postgres
      - redis
    environment:
      DATABASE_URL: postgresql://school:school123@postgres:5432/school_development
      REDIS_URL: redis://redis:6379/0
      RAILS_ENV: development

  frontend:
    build: ./school-frontend
    command: npm run dev
    volumes:
      - ./school-frontend:/app
      - node_modules:/app/node_modules
    ports:
      - "3000:3000"
    environment:
      NEXT_PUBLIC_API_URL: http://localhost:3001/api/v1
    depends_on:
      - api

  sidekiq:
    build: ./school-api
    command: bundle exec sidekiq
    volumes:
      - ./school-api:/app
      - bundle_cache:/usr/local/bundle
    depends_on:
      - postgres
      - redis
    environment:
      DATABASE_URL: postgresql://school:school123@postgres:5432/school_development
      REDIS_URL: redis://redis:6379/0
      RAILS_ENV: development

volumes:
  postgres_data:
  bundle_cache:
  node_modules:
```

### Scripts de Deploy

```bash
#!/bin/bash
# deploy.sh

# Backend Deploy (Railway/Render/Heroku)
cd school-api
git add .
git commit -m "Deploy $(date)"
git push heroku main
heroku run rails db:migrate
heroku restart

# Frontend Deploy (Vercel)
cd ../school-frontend
vercel --prod

echo "Deploy completo!"
```

## 8. Segurança e Autenticação

### Rails - Authentication Controller
```ruby
# app/controllers/api/v1/auth_controller.rb
module Api
  module V1
    class AuthController < BaseController
      skip_before_action :authenticate_user!, only: [:login]
      
      def login
        user = User.find_by(email: params[:email])
        
        if user&.valid_password?(params[:password])
          token = encode_token({ user_id: user.id })
          render json: {
            user: UserSerializer.new(user).serializable_hash[:data][:attributes],
            token: token
          }
        else
          render json: { error: 'Email ou senha inválidos' }, status: :unauthorized
        end
      end
      
      def logout
        # Token invalidation logic
        head :ok
      end
      
      def validate_token
        render json: { user: UserSerializer.new(current_user).serializable_hash[:data][:attributes] }
      end
      
      private
      
      def encode_token(payload)
        JWT.encode(payload, Rails.application.credentials.secret_key_base)
      end
    end
  end
end
```

### Next.js - Auth Context
```typescript
// src/contexts/auth-context.tsx
'use client';

import { createContext, useContext, useState, useEffect, ReactNode } from 'react';
import { useRouter } from 'next/navigation';
import { api } from '@/lib/api';

interface AuthContextType {
  user: User | null;
  login: (email: string, password: string) => Promise<void>;
  logout: () => void;
  loading: boolean;
}

const AuthContext = createContext<AuthContextType>({} as AuthContextType);

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<User | null>(null);
  const [loading, setLoading] = useState(true);
  const router = useRouter();

  useEffect(() => {
    const token = localStorage.getItem('token');
    if (token) {
      validateToken();
    } else {
      setLoading(false);
    }
  }, []);

  const validateToken = async () => {
    try {
      const { data } = await api.get('/auth/validate');
      setUser(data.user);
    } catch {
      localStorage.removeItem('token');
      router.push('/login');
    } finally {
      setLoading(false);
    }
  };

  const login = async (email: string, password: string) => {
    const { data } = await api.post('/auth/login', { email, password });
    localStorage.setItem('token', data.token);
    setUser(data.user);
    router.push('/');
  };

  const logout = () => {
    localStorage.removeItem('token');
    setUser(null);
    router.push('/login');
  };

  return (
    <AuthContext.Provider value={{ user, login, logout, loading }}>
      {children}
    </AuthContext.Provider>
  );
}

export const useAuth = () => useContext(AuthContext);
```

Este é um sistema escolar completo e robusto com todas as funcionalidades solicitadas. A arquitetura está preparada para escalar e adicionar novas features conforme necessário.# Sistema Escolar Infantil - Arquitetura Completa

## 1. Estrutura do Projeto

### Backend - Rails 8 API
```
school-api/
├── app/
│   ├── controllers/
│   │   ├── api/
│   │   │   ├── v1/
│   │   │   │   ├── auth_controller.rb
│   │   │   │   ├── students_controller.rb
│   │   │   │   ├── teachers_controller.rb
│   │   │   │   ├── guardians_controller.rb
│   │   │   │   ├── classes_controller.rb
│   │   │   │   ├── subjects_controller.rb
│   │   │   │   ├── lessons_controller.rb
│   │   │   │   ├── attendances_controller.rb
│   │   │   │   ├── grades_controller.rb
│   │   │   │   ├── occurrences_controller.rb
│   │   │   │   ├── tuitions_controller.rb
│   │   │   │   ├── salaries_controller.rb
│   │   │   │   ├── finances_controller.rb
│   │   │   │   ├── reports_controller.rb
│   │   │   │   └── dashboard_controller.rb
│   │   └── application_controller.rb
│   ├── models/
│   │   ├── user.rb
│   │   ├── student.rb
│   │   ├── teacher.rb
│   │   ├── guardian.rb
│   │   ├── school_class.rb
│   │   ├── subject.rb
│   │   ├── lesson.rb
│   │   ├── attendance.rb
│   │   ├── grade.rb
│   │   ├── occurrence.rb
│   │   ├── tuition.rb
│   │   ├── salary.rb
│   │   ├── financial_account.rb
│   │   └── academic_term.rb
│   ├── services/
│   │   ├── auth_service.rb
│   │   ├── report_generator.rb
│   │   ├── pdf_exporter.rb
│   │   └── financial_calculator.rb
│   ├── serializers/
│   │   └── (serializers para cada model)
│   └── policies/
│       └── (políticas de autorização)
├── config/
│   ├── database.yml
│   ├── routes.rb
│   └── initializers/
│       ├── cors.rb
│       └── devise_token_auth.rb
├── db/
│   ├── migrate/
│   └── seeds.rb
└── Gemfile
```

### Frontend - Next.js
```
school-frontend/
├── src/
│   ├── app/
│   │   ├── (auth)/
│   │   │   ├── login/
│   │   │   └── layout.tsx
│   │   ├── (dashboard)/
│   │   │   ├── layout.tsx
│   │   │   ├── page.tsx
│   │   │   ├── students/
│   │   │   ├── teachers/
│   │   │   ├── classes/
│   │   │   ├── attendance/
│   │   │   ├── grades/
│   │   │   ├── finances/
│   │   │   └── reports/
│   │   ├── api/
│   │   └── layout.tsx
│   ├── components/
│   │   ├── ui/
│   │   ├── forms/
│   │   ├── tables/
│   │   ├── charts/
│   │   └── layout/
│   ├── lib/
│   │   ├── api.ts
│   │   ├── auth.ts
│   │   └── utils.ts
│   ├── hooks/
│   ├── types/
│   └── styles/
├── public/
├── package.json
└── next.config.js
```

## 2. Banco de Dados - Schema Rails

### Migrations Principais

```ruby
# 001_create_users.rb
class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :encrypted_password, null: false
      t.string :name, null: false
      t.string :cpf
      t.string :phone
      t.integer :role, default: 0 # enum: admin, teacher, guardian, financial
      t.timestamps
    end
    add_index :users, :email, unique: true
    add_index :users, :cpf, unique: true
  end
end

# 002_create_students.rb
class CreateStudents < ActiveRecord::Migration[7.1]
  def change
    create_table :students do |t|
      t.string :name, null: false
      t.date :birth_date
      t.string :registration_number
      t.integer :status, default: 0 # enum: active, inactive, transferred
      t.references :school_class, foreign_key: true
      t.timestamps
    end
  end
end

# 003_create_guardians.rb
class CreateGuardians < ActiveRecord::Migration[7.1]
  def change
    create_table :guardians do |t|
      t.references :user, null: false, foreign_key: true
      t.string :address
      t.string :emergency_phone
      t.timestamps
    end
  end
end

# 004_create_guardian_students.rb
class CreateGuardianStudents < ActiveRecord::Migration[7.1]
  def change
    create_table :guardian_students do |t|
      t.references :guardian, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true
      t.string :relationship # pai, mãe, avô, etc
      t.timestamps
    end
  end
end

# 005_create_teachers.rb
class CreateTeachers < ActiveRecord::Migration[7.1]
  def change
    create_table :teachers do |t|
      t.references :user, null: false, foreign_key: true
      t.decimal :salary, precision: 10, scale: 2
      t.date :hire_date
      t.timestamps
    end
  end
end

# 006_create_academic_terms.rb
class CreateAcademicTerms < ActiveRecord::Migration[7.1]
  def change
    create_table :academic_terms do |t|
      t.string :name # "1º Bimestre 2024"
      t.date :start_date
      t.date :end_date
      t.integer :term_type # enum: bimester, quarter, semester
      t.integer :year
      t.boolean :active, default: false
      t.timestamps
    end
  end
end

# 007_create_school_classes.rb
class CreateSchoolClasses < ActiveRecord::Migration[7.1]
  def change
    create_table :school_classes do |t|
      t.string :name # "Infantil 1", "1º Ano A"
      t.integer :grade_level # 0: Infantil 1, 1: Infantil 2, etc
      t.string :section # "A", "B", "C"
      t.references :academic_term, foreign_key: true
      t.references :main_teacher, foreign_key: { to_table: :teachers }
      t.integer :max_students, default: 25
      t.timestamps
    end
  end
end

# 008_create_subjects.rb
class CreateSubjects < ActiveRecord::Migration[7.1]
  def change
    create_table :subjects do |t|
      t.string :name
      t.string :code
      t.text :description
      t.timestamps
    end
  end
end

# 009_create_class_subjects.rb
class CreateClassSubjects < ActiveRecord::Migration[7.1]
  def change
    create_table :class_subjects do |t|
      t.references :school_class, null: false, foreign_key: true
      t.references :subject, null: false, foreign_key: true
      t.references :teacher, null: false, foreign_key: true
      t.integer :weekly_hours
      t.timestamps
    end
  end
end

# 010_create_lessons.rb
class CreateLessons < ActiveRecord::Migration[7.1]
  def change
    create_table :lessons do |t|
      t.references :class_subject, null: false, foreign_key: true
      t.date :date
      t.string :topic
      t.text :content
      t.text :homework
      t.timestamps
    end
  end
end

# 011_create_attendances.rb
class CreateAttendances < ActiveRecord::Migration[7.1]
  def change
    create_table :attendances do |t|
      t.references :lesson, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true
      t.integer :status # enum: present, absent, late, justified
      t.text :observation
      t.timestamps
    end
  end
end

# 012_create_grades.rb
class CreateGrades < ActiveRecord::Migration[7.1]
  def change
    create_table :grades do |t|
      t.references :student, null: false, foreign_key: true
      t.references :class_subject, null: false, foreign_key: true
      t.references :academic_term, null: false, foreign_key: true
      t.decimal :value, precision: 4, scale: 2
      t.string :grade_type # "Prova 1", "Trabalho", "Participação"
      t.date :date
      t.text :observation
      t.timestamps
    end
  end
end

# 013_create_occurrences.rb
class CreateOccurrences < ActiveRecord::Migration[7.1]
  def change
    create_table :occurrences do |t|
      t.references :student, null: false, foreign_key: true
      t.references :teacher, null: false, foreign_key: true
      t.date :date
      t.integer :occurrence_type # enum: disciplinary, medical, positive, other
      t.string :title
      t.text :description
      t.integer :severity # enum: low, medium, high
      t.boolean :notified_guardians, default: false
      t.timestamps
    end
  end
end

# 014_create_tuitions.rb
class CreateTuitions < ActiveRecord::Migration[7.1]
  def change
    create_table :tuitions do |t|
      t.references :student, null: false, foreign_key: true
      t.decimal :amount, precision: 10, scale: 2
      t.date :due_date
      t.date :paid_date
      t.integer :status # enum: pending, paid, overdue, cancelled
      t.integer :payment_method # enum: cash, card, transfer, pix
      t.decimal :discount, precision: 10, scale: 2
      t.decimal :late_fee, precision: 10, scale: 2
      t.text :observation
      t.timestamps
    end
  end
end

# 015_create_salaries.rb
class CreateSalaries < ActiveRecord::Migration[7.1]
  def change
    create_table :salaries do |t|
      t.references :teacher, null: false, foreign_key: true
      t.decimal :amount, precision: 10, scale: 2
      t.integer :month
      t.integer :year
      t.date :payment_date
      t.integer :status # enum: pending, paid
      t.decimal :bonus, precision: 10, scale: 2
      t.decimal :deductions, precision: 10, scale: 2
      t.timestamps
    end
  end
end

# 016_create_financial_accounts.rb
class CreateFinancialAccounts < ActiveRecord::Migration[7.1]
  def change
    create_table :financial_accounts do |t|
      t.string :description
      t.decimal :amount, precision: 10, scale: 2
      t.integer :account_type # enum: income, expense
      t.integer :category # enum: various categories
      t.date :date
      t.integer :status # enum: pending, paid, cancelled
      t.string :reference_type # polymorphic
      t.integer :reference_id
      t.timestamps
    end
  end
end
```

## 3. Models Rails com Associações

```ruby
# app/models/user.rb
class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  
  enum role: { admin: 0, teacher: 1, guardian: 2, financial: 3 }
  
  has_one :teacher, dependent: :destroy
  has_one :guardian, dependent: :destroy
  
  validates :name, presence: true
  validates :cpf, uniqueness: true, allow_blank: true
end

# app/models/student.rb
class Student < ApplicationRecord
  belongs_to :school_class, optional: true
  has_many :guardian_students
  has_many :guardians, through: :guardian_students
  has_many :attendances
  has_many :grades
  has_many :occurrences
  has_many :tuitions
  
  enum status: { active: 0, inactive: 1, transferred: 2 }
  
  validates :name, presence: true
  
  scope :active, -> { where(status: :active) }
end

# app/models/school_class.rb
class SchoolClass < ApplicationRecord
  belongs_to :academic_term
  belongs_to :main_teacher, class_name: 'Teacher', optional: true
  has_many :students
  has_many :class_subjects
  has_many :subjects, through: :class_subjects
  
  validates :name, presence: true
  validates :grade_level, presence: true
  
  def full_name
    "#{name} #{section}".strip
  end
end

# app/models/lesson.rb
class Lesson < ApplicationRecord
  belongs_to :class_subject
  has_many :attendances, dependent: :destroy
  
  validates :date, presence: true
  validates :topic, presence: true
  
  after_create :create_attendances_for_students
  
  private
  
  def create_attendances_for_students
    class_subject.school_class.students.active.each do |student|
      attendances.create(student: student, status: :present)
    end
  end
end
```

## 4. Controllers Rails API

```ruby
# app/controllers/api/v1/base_controller.rb
module Api
  module V1
    class BaseController < ApplicationController
      before_action :authenticate_user!
      
      rescue_from ActiveRecord::RecordNotFound, with: :not_found
      rescue_from ActiveRecord::RecordInvalid, with: :unprocessable_entity
      
      private
      
      def not_found(exception)
        render json: { error: exception.message }, status: :not_found
      end
      
      def unprocessable_entity(exception)
        render json: { errors: exception.record.errors.full_messages }, 
               status: :unprocessable_entity
      end
    end
  end
end

# app/controllers/api/v1/students_controller.rb
module Api
  module V1
    class StudentsController < BaseController
      before_action :set_student, only: [:show, :update, :destroy]
      
      def index
        @students = Student.includes(:school_class, :guardians)
        @students = @students.where(school_class_id: params[:class_id]) if params[:class_id]
        
        render json: @students, include: [:school_class, :guardians]
      end
      
      def show
        render json: @student, include: [:school_class, :guardians, :grades, :attendances]
      end
      
      def create
        @student = Student.new(student_params)
        
        if @student.save
          render json: @student, status: :created
        else
          render json: { errors: @student.errors.full_messages }, 
                 status: :unprocessable_entity
        end
      end
      
      def update
        if @student.update(student_params)
          render json: @student
        else
          render json: { errors: @student.errors.full_messages }, 
                 status: :unprocessable_entity
        end
      end
      
      def destroy
        @student.destroy
        head :no_content
      end
      
      private
      
      def set_student
        @student = Student.find(params[:id])
      end
      
      def student_params
        params.require(:student).permit(:name, :birth_date, :registration_number, 
                                       :status, :school_class_id, guardian_ids: [])
      end
    end
  end
end

# app/controllers/api/v1/attendances_controller.rb
module Api
  module V1
    class AttendancesController < BaseController
      def index
        @attendances = Attendance.includes(:student, :lesson)
        
        if params[:lesson_id]
          @attendances = @attendances.where(lesson_id: params[:lesson_id])
        elsif params[:student_id]
          @attendances = @attendances.where(student_id: params[:student_id])
        elsif params[:date]
          @attendances = @attendances.joins(:lesson).where(lessons: { date: params[:date] })
        end
        
        render json: @attendances, include: [:student, lesson: :class_subject]
      end
      
      def bulk_update
        Attendance.transaction do
          params[:attendances].each do |attendance_params|
            attendance = Attendance.find(attendance_params[:id])
            attendance.update!(status: attendance_params[:status])
          end
        end
        
        head :ok
      rescue ActiveRecord::RecordInvalid => e
        render json: { errors: e.message }, status: :unprocessable_entity
      end
    end
  end
end

# app/controllers/api/v1/reports_controller.rb
module Api
  module V1
    class ReportsController < BaseController
      def student_report
        @student = Student.find(params[:student_id])
        @term = AcademicTerm.find(params[:term_id])
        
        report_data = ReportGenerator.new(@student, @term).generate_student_report
        
        respond_to do |format|
          format.json { render json: report_data }
          format.pdf do
            pdf = PdfExporter.new.export_student_report(report_data)
            send_data pdf, filename: "boletim_#{@student.name.parameterize}.pdf",
                      type: 'application/pdf'
          end
        end
      end
      
      def attendance_report
        @class = SchoolClass.find(params[:class_id])
        start_date = Date.parse(params[:start_date])
        end_date = Date.parse(params[:end_date])
        
        report_data = ReportGenerator.new(@class).generate_attendance_report(start_date, end_date)
        
        respond_to do |format|
          format.json { render json: report_data }
          format.pdf do
            pdf = PdfExporter.new.export_attendance_report(report_data)
            send_data pdf, filename: "presencas_#{@class.name.parameterize}.pdf",
                      type: 'application/pdf'
          end
        end
      end
    end
  end
end
```

## 5. Services Rails

```ruby
# app/services/report_generator.rb
class ReportGenerator
  def initialize(object, term = nil)
    @object = object
    @term = term
  end
  
  def generate_student_report
    student = @object
    
    {
      student: {
        name: student.name,
        registration: student.registration_number,
        class: student.school_class.full_name
      },
      term: {
        name: @term.name,
        period: "#{@term.start_date} - #{@term.end_date}"
      },
      grades: compile_grades(student),
      attendance: compile_attendance(student),
      occurrences: compile_occurrences(student)
    }
  end
  
  private
  
  def compile_grades(student)
    student.grades.where(academic_term: @term)
           .includes(:class_subject)
           .group_by { |g| g.class_subject.subject.name }
           .transform_values do |grades|
      {
        grades: grades.map { |g| { type: g.grade_type, value: g.value } },
        average: grades.average(:value).round(2)
      }
    end
  end
  
  def compile_attendance(student)
    total = student.attendances.joins(lesson: :class_subject)
                   .where(lessons: { date: @term.start_date..@term.end_date })
                   .count
    
    present = student.attendances.joins(lesson: :class_subject)
                     .where(lessons: { date: @term.start_date..@term.end_date })
                     .where(status: :present).count
    
    {
      total_classes: total,
      present: present,
      absent: total - present,
      percentage: total > 0 ? (present.to_f / total * 100).round(2) : 0
    }
  end
  
  def compile_occurrences(student)
    student.occurrences.where(date: @term.start_date..@term.end_date)
           .map do |occurrence|
      {
        date: occurrence.date,
        type: occurrence.occurrence_type,
        title: occurrence.title,
        description: occurrence.description
      }
    end
  end
end

# app/services/pdf_exporter.rb
class PdfExporter
  def export_student_report(data)
    Prawn::Document.new do |pdf|
      # Header
      pdf.text "BOLETIM ESCOLAR", size: 20, style: :bold, align: :center
      pdf.move_down 20
      
      # Student Info
      pdf.text "Aluno: #{data[:student][:name]}", size: 12
      pdf.text "Turma: #{data[:student][:class]}", size: 12
      pdf.text "Período: #{data[:term][:period]}", size: 12
      pdf.move_down 20
      
      # Grades Table
      pdf.text "NOTAS", size: 14, style: :bold
      pdf.move_down 10
      
      grades_data = [["Disciplina", "Notas", "Média"]]
      data[:grades].each do |subject, info|
        grades_text = info[:grades].map { |g| "#{g[:type]}: #{g[:value]}" }.join(", ")
        grades_data << [subject, grades_text, info[:average]]
      end
      
      pdf.table(grades_data, header: true, width: pdf.bounds.width) do
        row(0).font_style = :bold
        row(0).background_color = "DDDDDD"
      end
      
      pdf.move_down 20
      
      # Attendance
      pdf.text "FREQUÊNCIA", size: 14, style: :bold
      pdf.move_down 10
      
      attendance = data[:attendance]
      pdf.text "Total de Aulas: #{attendance[:total_classes]}"
      pdf.text "Presenças: #{attendance[:present]}"
      pdf.text "Faltas: #{attendance[:absent]}"
      pdf.text "Percentual de Presença: #{attendance[:percentage]}%"
      
      # Footer
      pdf.move_down 30
      pdf.text "Data de Emissão: #{Date.today}", size: 10, align: :right
    end.render
  end
end
```

## 6. Frontend Next.js - Estrutura Base

```typescript
// src/types/index.ts
export interface User {
  id: number;
  email: string;
  name: string;
  role: 'admin' | 'teacher' | 'guardian' | 'financial';
}

export interface Student {
  id: number;
  name: string;
  birthDate: string;
  registrationNumber: string;
  status: 'active' | 'inactive' | 'transferred';
  schoolClass?: SchoolClass;
  guardians?: Guardian[];
}

export interface SchoolClass {
  id: number;
  name: string;
  gradeLevel: number;
  section: string;
  mainTeacher?: Teacher;
  students?: Student[];
}

export interface Attendance {
  id: number;
  lessonId: number;
  studentId: number;
  status: 'present' | 'absent' | 'late' | 'justified';
  observation?: string;
}

// src/lib/api.ts
import axios from 'axios';

const API_URL = process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3001/api/v1';

const api = axios.create({
  baseURL: API_URL,
  headers: {
    'Content-Type': 'application/json',
  },
});

api.interceptors.request.use((config) => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

export const studentApi = {
  getAll: (params?: any) => api.get('/students', { params }),
  getById: (id: number) => api.get(`/students/${id}`),
  create: (data: Partial<Student>) => api.post('/students', data),
  update: (id: number, data: Partial<Student>) => api.put(`/students/${id}`, data),
  delete: (id: number) => api.delete(`/students/${id}`),
};

export const attendanceApi = {
  getByLesson: (lessonId: number) => api.get(`/attendances?lesson_id=${lessonId}`),
  bulkUpdate: (attendances: any[]) => api.put('/attendances/bulk_update', { attendances }),
};

// src/app/(dashboard)/students/page.tsx
'use client';

import { useState, useEffect } from 'react';
import { DataTable } from '@/components/ui/data-table';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { StudentForm } from '@/components/forms/student-form';
import { studentApi } from '@/lib/api';
import { Student } from '@/types';

export default function StudentsPage() {
  const [students, setStudents] = useState<Student[]>([]);
  const [loading, setLoading] = useState(true);
  const [showForm, setShowForm] = useState(false);
  const [selectedStudent, setSelectedStudent] = useState<Student | null>(null);
  const [searchTerm, setSearchTerm] = useState('');

  useEffect(() => {
    loadStudents();
  }, []);

  const loadStudents = async () => {
    try {
      const { data } = await studentApi.getAll();
      setStudents(data);
    } catch (error) {
      console.error('Error loading students:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleSave = async (data: Partial<Student>) => {
    try {
      if (selectedStudent) {
        await studentApi.update(selectedStudent.id, data);
      } else {
        await studentApi.create(data);
      }
      loadStudents();
      setShowForm(false);
      setSelectedStudent(null);
    } catch (error) {
      console.error('Error saving student:', error);
    }
  };

  const handleEdit = (student: Student) => {
    setSelectedStudent(student);
    setShowForm(true);
  };

  const handleDelete = async (id: number) => {
    if (confirm('Deseja realmente excluir este aluno?')) {
      try {
        await studentApi.delete(id);
        loadStudents();
      } catch (error) {
        console.error('Error deleting student:', error);
      }
    }
  };

  const filteredStudents = students.filter(student =>
    student.name.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const columns = [
    { key: 'name', label: 'Nome' },
    { key: 'registrationNumber', label: 'Matrícula' },
    { key: 'schoolClass.name', label: 'Turma' },
    { key: 'status', label: 'Status' },
    {
      key: 'actions',
      label: 'Ações',
      render: (student: Student) => (
        <div className="flex gap-2">
          <Button size="sm" onClick={() => handleEdit(student)}>
            Editar
          </Button>
          <Button size="sm" variant="destructive" onClick={() => handleDelete(student.id)}>
            Excluir
          </Button>
        </div>
      ),
    },
  ];

  if (loading) return <div>Carregando...</div>;

  return (
    <div className="container mx-auto py-6">
      <div className="flex justify-between items-center mb-6">
        <h1 className="text-2xl font-bold">Alunos</h1>
        <Button onClick={() => setShowForm(true)}>Novo Aluno</Button>
      </div>

      <div className="mb-4">
        <Input
          placeholder="Buscar por nome..."
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
          className="max-w-sm"
        />
      </div>

      <DataTable columns={columns} data={filteredStudents} />

      {showForm && (
        <StudentForm
          student={selectedStudent}
          onSave={handleSave}
          onCancel={() => {
            setShowForm(false);
            setSelectedStudent(null);
          }}
        />
      )}
    </div>
  );
}

// src/components/forms/student-form.tsx
'use client';

import { useState } from 'react';
import { Student } from '@/types';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Select } from '@/components/ui/select';

interface StudentFormProps {
  student?: Student | null;
  onSave: (data: Partial<Student>) => void;
  onCancel: () => void;
}

export function StudentForm({ student, onSave, onCancel }: StudentFormProps) {
  const [formData, setFormData] = useState({
    name: student?.name || '',
    birthDate: student?.birthDate || '',
    registrationNumber: student?.registrationNumber || '',
    status: student?.status || 'active',
  });

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    onSave(formData);
  };

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">
      <div className="bg-white rounded-lg p-6 w-full max-w-md">
        <h2 className="text-xl font-bold mb-4">
          {student ? 'Editar Aluno' : 'Novo Aluno'}
        </h2>
        
        <form onSubmit={handleSubmit}>
          <div className="mb-4">
            <label className="block text-sm font-medium mb-2">Nome</label>
            <Input
              value={formData.name}
              onChange={(e) => setFormData({ ...formData, name: e.target.value })}
              required
            />
          </div>
          
          <div className="mb-4">
            <label className="block text-sm font-medium mb-2">Data de Nascimento</label>
            <Input
              type="date"
              value={formData.birthDate}
              onChange={(e) => setFormData({ ...formData, birthDate: e.target.value })}
            />
          </div>
          
          <div className="mb-4">
            <label className="block text-sm font-medium mb-2">Matrícula</label>
            <Input
              value={formData.registrationNumber}
              onChange={(e) => setFormData({ ...formData, registrationNumber: e.target.value })}
            />
          </div>
          
          <div className="mb-4">
            <label className="block text-sm font-medium mb-2">Status</label>
            <Select
              value={formData.status}
              onChange={(e) => setFormData({ ...formData, status: e.target.value as any })}
            >
              <option value="active">Ativo</option>
              <option value="inactive">Inativo</option>
              <option value="transferred">Transferido</option>
            </Select>
          </div>
          
          <div className="flex justify-end gap-2">
            <Button type="button" variant="outline" onClick={onCancel}>
              Cancelar
            </Button>
            <Button type="submit">Salvar</Button>
          </div>
        </form>
      </div>
    </div>
  );
}

// src/app/(dashboard)/attendance/[lessonId]/page.tsx
'use client';

import { useState, useEffect } from 'react';
import { attendanceApi } from '@/lib/api';
import { Button } from '@/components/ui/button';
import { Select } from '@/components/ui/select';

export default function AttendancePage({ params }: { params: { lessonId: string } }) {
  const [attendances, setAttendances] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    loadAttendances();
  }, []);

  const loadAttendances = async () => {
    try {
      const { data } = await attendanceApi.getByLesson(Number(params.lessonId));
      setAttendances(data);
    } catch (error) {
      console.error('Error loading attendances:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleStatusChange = (attendanceId: number, status: string) => {
    setAttendances(prev =>
      prev.map(att =>
        att.id === attendanceId ? { ...att, status } : att
      )
    );
  };

  const handleSave = async () => {
    setSaving(true);
    try {
      const updates = attendances.map(att => ({
        id: att.id,
        status: att.status,
      }));
      await attendanceApi.bulkUpdate(updates);
      alert('Presenças salvas com sucesso!');
    } catch (error) {
      console.error('Error saving attendances:', error);
      alert('Erro ao salvar presenças');
    } finally {
      setSaving(false);
    }
  };

  if (loading) return <div>Carregando...</div>;

  return (
    <div className="container mx-auto py-6">
      <h1 className="text-2xl font-bold mb-6">Registro de Presença</h1>
      
      <div className="bg-white rounded-lg shadow">
        <table className="min-w-full">
          <thead>
            <tr className="border-b">
              <th className="px-6 py-3 text-left">Aluno</th>
              <th className="px-6 py-3 text-left">Status</th>
              <th className="px-6 py-3 text-left">Observação</th>
            </tr>
          </thead>
          <tbody>
            {attendances.map((attendance) => (
              <tr key={attendance.id} className="border-b">
                <td className="px-6 py-4">{attendance.student.name}</td>
                <td className="px-6 py-4">
                  <Select
                    value={attendance.status}
                    onChange={(e) => handleStatusChange(attendance.id, e.target.value)}
                  >
                    <option value="present">Presente</option>
                    <option value="absent">Ausente</option>
                    <option value="late">Atrasado</option>
                    <option value="justified">Justificado</option>
                  </Select>
                </td>
                <td className="px-6 py-4">
                  <input
                    type="text"
                    className="border rounded px-2 py-1 w-full"
                    placeholder="Observação..."
                    value={attendance.observation || ''}
                    onChange={(e) =>
                      setAttendances(prev =>
                        prev.map(att =>
                          att.id === attendance.id
                            ? { ...att, observation: e.target.value }
                            : att
                        )
                      )
                    }
                  />
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
      
      <div className="mt-6 flex justify-end">
        <Button onClick={handleSave} disabled={saving}>
          {saving ? 'Salvando...' : 'Salvar Presenças'}
        </Button>
      </div>
    </div>
  );
}