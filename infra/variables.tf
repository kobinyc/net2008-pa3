variable "report_port" {
  description = "Host port for the Nginx report server"
  type        = number
  default     = 8800
}

variable "student_id_last4" {
  description = "Last four digits of student ID"
  type        = string
}
