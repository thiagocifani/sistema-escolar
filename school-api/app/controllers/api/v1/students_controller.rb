module Api
  module V1
    class StudentsController < BaseController
      before_action :set_student, only: [:show, :update, :destroy]

      def index
        @students = Student.includes(:school_class, :guardians)
        @students = @students.where(school_class_id: params[:class_id]) if params[:class_id]
        @students = @students.where("name ILIKE ?", "%#{params[:search]}%") if params[:search]

        render json: @students.map { |student| student_data(student) }
      end

      def show
        render json: student_data(@student, include_details: true)
      end

      def create
        @student = Student.new(student_params)

        if @student.save
          render json: student_data(@student), status: :created
        else
          render json: {errors: @student.errors.full_messages},
            status: :unprocessable_entity
        end
      end

      def update
        if @student.update(student_params)
          render json: student_data(@student)
        else
          render json: {errors: @student.errors.full_messages},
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
          :status, :school_class_id)
      end

      def student_data(student, include_details: false)
        data = {
          id: student.id,
          name: student.name,
          birth_date: student.birth_date,
          registration_number: student.registration_number,
          status: student.status,
          age: student.age,
          school_class: student.school_class ? {
            id: student.school_class.id,
            name: student.school_class.full_name
          } : nil,
          guardians: student.guardians.map do |guardian|
            {
              id: guardian.id,
              name: guardian.name,
              email: guardian.email,
              phone: guardian.phone,
              relationship: guardian.guardian_students.find_by(student: student)&.relationship
            }
          end
        }

        if include_details
          data.merge!(
            recent_grades: student.grades.includes(:class_subject, :academic_term)
                                 .order(created_at: :desc).limit(10)
                                 .map { |grade| grade_data(grade) },
            attendance_summary: attendance_summary(student),
            recent_occurrences: student.occurrences.includes(:teacher)
                                      .order(created_at: :desc).limit(5)
                                      .map { |occurrence| occurrence_data(occurrence) }
          )
        end

        data
      end

      def grade_data(grade)
        {
          id: grade.id,
          value: grade.value,
          grade_type: grade.grade_type,
          date: grade.date,
          subject: grade.subject.name,
          term: grade.academic_term.name
        }
      end

      def occurrence_data(occurrence)
        {
          id: occurrence.id,
          date: occurrence.date,
          type: occurrence.occurrence_type,
          title: occurrence.title,
          severity: occurrence.severity,
          teacher: occurrence.teacher.name
        }
      end

      def attendance_summary(student)
        current_term = AcademicTerm.active.first
        return {} unless current_term

        attendances = student.attendances.for_period(current_term.start_date, current_term.end_date)
        total = attendances.count
        present = attendances.present.count

        {
          total_classes: total,
          present: present,
          absent: total - present,
          percentage: (total > 0) ? (present.to_f / total * 100).round(2) : 0
        }
      end
    end
  end
end

