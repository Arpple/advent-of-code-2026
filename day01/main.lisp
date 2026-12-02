(defun solve ()
  (let* ((ids (mapcar #'parse-integer (uiop:read-file-lines "input.txt")))
         (count-table (reduce #'count-id ids
                              :initial-value (make-hash-table :test #'equal)))
         (keys (loop for k being the hash-keys of count-table collect k))
         (sorted (sort keys (lambda (a b)
                              (let* ((count-a (gethash a count-table))
                                     (count-b (gethash b count-table)))
                                (> count-a count-b))))))

    (reduce #'* (subseq sorted 0 3))))


(defun count-id (dict id)
  (incf (gethash id dict 0))
  dict)
