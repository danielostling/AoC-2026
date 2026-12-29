;;;; day-1.lisp

(in-package #:day-1)

(defun read-input (path)
  "Read and return puzzle input."
  (uiop:read-file-lines path))

(defun parse-input (lines)
  "Parse input lines into solution-friendly format.
  Return input as list of integers."
  (loop :for line :in lines
        :collect (parse-integer line)))

(defun product-of-first-three (input sort-fun)
  "Sort `input` according to `sort-fun` and return product of first
  three elements."
  (let ((container-ids (make-hash-table)))
    (loop :for container-id :in input
          :do (incf (gethash container-id container-ids 0)))
    (let* ((id-count-pairs-sorted
             (sort 
              (loop :for id :being :the :hash-key
                      :using (hash-value count) :of container-ids
                    :collect (cons count id))
              sort-fun
              :key #'car))
           (first-three
             (subseq
              (loop :for elt :in id-count-pairs-sorted
                    :collect (cdr elt))
              0 3)))
      (reduce #'* first-three))))

(defun solve-part-1 (input)
  "Solve part 1 of puzzle."
  (product-of-first-three input #'>))

(defun solve-part-2 (input)
  "Solve part 2 of puzzle."
    (product-of-first-three input #'<))

(defun main (&optional (mode :full))
  "AoC 2026 day 1 solution.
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
