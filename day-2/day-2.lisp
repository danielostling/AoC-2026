;;;; day-2.lisp

(in-package #:day-2)

(defun read-input (path)
  "Read and return puzzle input."
  (uiop:read-file-lines path))

(defun parse-input (lines)
  "Parse input lines into solution-friendly format.
  Return input as list of characters."
  (coerce (first lines) 'list))

(defun solve-part-1 (input)
  "Solve part 1 of puzzle. "
  
  ;; Let pattern start at the O instead of the R as this avoids mismatch if
  ;; first program waypoint is an R but still preserves the cyclic pattern.
  (let ((pattern '(#\o #\y #\g #\b #\v #\r))
        (program input))
    ;; Loop across a repeating set of waypoints matching up program colors.
    (loop :named run-program
          :with next-waypoint = (pop program)
          :for idx :from 0
          :for color = (nth (mod idx (length pattern)) pattern)
          :while next-waypoint
          :do (when (char-equal color next-waypoint)
                (setf next-waypoint (pop program)))
          :finally (return-from run-program idx))))

(defun best-move (waypoint-color instructions)
  "Calculate the best move given current `waypoint-color` and `instructions` hash.
  Return value pair (`instructions` )"
  
  )

(defun solve-part-2 (input)
  "Solve part 2 of puzzle."
  (let ((pattern '(#\o #\y #\g #\b #\v #\r))
        (instructions (make-hash-table))
        (remaining-instructions (length input)))
    ;; Count number of instructions, per instruction
    (loop :for instruction :in input
          :do (incf (gethash instruction instructions 0)))

    (loop :named run-program
          :with next-waypoint = :init
          :for idx :from 0
          :for color = (nth (mod idx (length pattern)) pattern)
          :while next-waypoint
          :do (multiple-value-bind 
                
                )

             (when (char-equal color next-waypoint)
                (setf next-waypoint (pop program)))
          :finally (return-from run-program idx))
    )
  )

(defun main (&optional (mode :full))
  "AoC 2026 day 2 solution.
   Mode is one of
   :full - use full puzzle input
   :test - use test puzzle input"
  (let* ((path-input-full #P"./input-full")
         (path-input-test #P"./input-test")
         (path-input (if (equal mode :full)
                         path-input-full
                         path-input-test))
         (input (parse-input (read-input path-input))))
    (format t "Part 1: ~a~%" (solve-part-1 input))
    (format t "Part 2: ~a~%" (solve-part-2 input))))
