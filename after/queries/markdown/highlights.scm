; extends

(list_item
  [
    (list_marker_minus)
    (list_marker_star)
    (list_marker_plus)
  ] @markup.list.level1
  (#set! priority 110))

(list_item
  (list
    (list_item
      [
        (list_marker_minus)
        (list_marker_star)
        (list_marker_plus)
      ] @markup.list.level2))
  (#set! priority 120))

(list_item
  (list
    (list_item
      (list
        (list_item
          [
            (list_marker_minus)
            (list_marker_star)
            (list_marker_plus)
          ] @markup.list.level3))))
  (#set! priority 130))

(list_item
  (list
    (list_item
      (list
        (list_item
          (list
            (list_item
              [
                (list_marker_minus)
                (list_marker_star)
                (list_marker_plus)
              ] @markup.list.level4))))))
  (#set! priority 140))
