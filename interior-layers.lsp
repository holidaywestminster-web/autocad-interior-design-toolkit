
(defun c:IDLAYERS (/ acad doc layers data item lay)
  (vl-load-com)

  (setq acad (vlax-get-acad-object))
  (setq doc (vla-get-ActiveDocument acad))
  (setq layers (vla-get-Layers doc))

  ;; Interior design layer standards
  ;; Format: Layer name, ACI color, lineweight

  (setq data
    '(
      ("A-WALL"   1 35)
      ("A-DOOR"   2 25)
      ("A-WIND"   4 25)
      ("A-FURN"   3 18)
      ("A-FIXT"   6 18)
      ("A-DIMS"   7 18)
      ("A-TEXT"   7 18)
      ("A-HATCH"  8 13)
      ("A-CEIL"   5 25)
      ("A-ELEC"   30 18)
      ("A-LIGHT"  40 18)
      ("A-PLUMB"  140 18)
      ("A-DETAIL" 9 25)
    )
  )

  (foreach item data
    (setq lay
      (if (tblsearch "LAYER" (car item))
        (vla-Item layers (car item))
        (vla-Add layers (car item))
      )
    )

    (vla-put-Color lay (cadr item))
    (vla-put-Lineweight lay (caddr item))
  )

  (princ "\n13 interior design layers created/updated successfully.")
  (princ)
)

(princ "\nType IDLAYERS to create interior design layers.")
(princ)
