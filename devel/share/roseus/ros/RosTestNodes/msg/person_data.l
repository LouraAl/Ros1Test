;; Auto-generated. Do not edit!


(when (boundp 'RosTestNodes::person_data)
  (if (not (find-package "ROSTESTNODES"))
    (make-package "ROSTESTNODES"))
  (shadow 'person_data (find-package "ROSTESTNODES")))
(unless (find-package "ROSTESTNODES::PERSON_DATA")
  (make-package "ROSTESTNODES::PERSON_DATA"))

(in-package "ROS")
;;//! \htmlinclude person_data.msg.html


(defclass RosTestNodes::person_data
  :super ros::object
  :slots (_names _age _color ))

(defmethod RosTestNodes::person_data
  (:init
   (&key
    ((:names __names) "")
    ((:age __age) 0)
    ((:color __color) "")
    )
   (send-super :init)
   (setq _names (string __names))
   (setq _age (round __age))
   (setq _color (string __color))
   self)
  (:names
   (&optional __names)
   (if __names (setq _names __names)) _names)
  (:age
   (&optional __age)
   (if __age (setq _age __age)) _age)
  (:color
   (&optional __color)
   (if __color (setq _color __color)) _color)
  (:serialization-length
   ()
   (+
    ;; string _names
    4 (length _names)
    ;; uint8 _age
    1
    ;; string _color
    4 (length _color)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _names
       (write-long (length _names) s) (princ _names s)
     ;; uint8 _age
       (write-byte _age s)
     ;; string _color
       (write-long (length _color) s) (princ _color s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _names
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _names (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; uint8 _age
     (setq _age (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; string _color
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _color (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get RosTestNodes::person_data :md5sum-) "7ca3d2f5c32df7b7f0e7a00a5d9775b9")
(setf (get RosTestNodes::person_data :datatype-) "RosTestNodes/person_data")
(setf (get RosTestNodes::person_data :definition-)
      "string names
uint8 age 
string color
")



(provide :RosTestNodes/person_data "7ca3d2f5c32df7b7f0e7a00a5d9775b9")


