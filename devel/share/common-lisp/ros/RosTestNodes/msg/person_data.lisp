; Auto-generated. Do not edit!


(cl:in-package RosTestNodes-msg)


;//! \htmlinclude person_data.msg.html

(cl:defclass <person_data> (roslisp-msg-protocol:ros-message)
  ((names
    :reader names
    :initarg :names
    :type cl:string
    :initform "")
   (age
    :reader age
    :initarg :age
    :type cl:fixnum
    :initform 0)
   (color
    :reader color
    :initarg :color
    :type cl:string
    :initform ""))
)

(cl:defclass person_data (<person_data>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <person_data>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'person_data)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name RosTestNodes-msg:<person_data> is deprecated: use RosTestNodes-msg:person_data instead.")))

(cl:ensure-generic-function 'names-val :lambda-list '(m))
(cl:defmethod names-val ((m <person_data>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader RosTestNodes-msg:names-val is deprecated.  Use RosTestNodes-msg:names instead.")
  (names m))

(cl:ensure-generic-function 'age-val :lambda-list '(m))
(cl:defmethod age-val ((m <person_data>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader RosTestNodes-msg:age-val is deprecated.  Use RosTestNodes-msg:age instead.")
  (age m))

(cl:ensure-generic-function 'color-val :lambda-list '(m))
(cl:defmethod color-val ((m <person_data>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader RosTestNodes-msg:color-val is deprecated.  Use RosTestNodes-msg:color instead.")
  (color m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <person_data>) ostream)
  "Serializes a message object of type '<person_data>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'names))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'names))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'age)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'color))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'color))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <person_data>) istream)
  "Deserializes a message object of type '<person_data>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'names) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'names) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'age)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'color) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'color) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<person_data>)))
  "Returns string type for a message object of type '<person_data>"
  "RosTestNodes/person_data")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'person_data)))
  "Returns string type for a message object of type 'person_data"
  "RosTestNodes/person_data")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<person_data>)))
  "Returns md5sum for a message object of type '<person_data>"
  "7ca3d2f5c32df7b7f0e7a00a5d9775b9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'person_data)))
  "Returns md5sum for a message object of type 'person_data"
  "7ca3d2f5c32df7b7f0e7a00a5d9775b9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<person_data>)))
  "Returns full string definition for message of type '<person_data>"
  (cl:format cl:nil "string names~%uint8 age ~%string color~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'person_data)))
  "Returns full string definition for message of type 'person_data"
  (cl:format cl:nil "string names~%uint8 age ~%string color~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <person_data>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'names))
     1
     4 (cl:length (cl:slot-value msg 'color))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <person_data>))
  "Converts a ROS message object to a list"
  (cl:list 'person_data
    (cl:cons ':names (names msg))
    (cl:cons ':age (age msg))
    (cl:cons ':color (color msg))
))
