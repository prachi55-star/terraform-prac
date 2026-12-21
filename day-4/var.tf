variable "ami"  {
    default = "ami-01db8f4b2075bac3c"
}

variable "instance_type" {
    default = "t3.micro"
}

variable "key_name" {
    default  = "new"
}

variable "desired" {
    default = 2
}

variable "min" {
    default = 2
}

variable "max" {
    default = 5
}
 variable "lb_type" {
    default = "application"
 }

variable "internal" {
    default = false

}

variable "lb_name" {
    default = "alb"

}
variable "tg_port" {
    default = 80
}