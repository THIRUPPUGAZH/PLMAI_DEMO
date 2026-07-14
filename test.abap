DATA: ls_ext      TYPE bapie1parex,
      ltab        TYPE TABLE OF bapie1parex,
      ls_prd_incl TYPE bapie1mltx,
      ls_ext_val  TYPE string.

ls_ext-valuepart1 = 'Inspection process requires verification of material quality against defined standards including visual checks dimensional accuracy and compliance with specifications ensure no defects damages or inconsistencies are present before p'.
ls_ext-valuepart2 = '                                                                                                                                                                                                                                        '.
ls_ext-valuepart3 = 'Inspection process requires verification of material quality against defined standards including visual checks dimensional accuracy and compliance with specifications ensure no defects damages or inconsistencies are present before a'.
ls_ext-valuepart4 = 'All relevant stakeholders must be informed about any changes updates or issues related to the material or process documentation should be maintained accurately and approvals must be obtained as per defined procedures'.
APPEND ls_ext TO ltab.

DATA lv_ext_combined TYPE string.
DATA lv_vp1          TYPE c LENGTH 240.
DATA lv_vp2          TYPE c LENGTH 240.
DATA lv_vp3          TYPE c LENGTH 240.
DATA lv_vp4          TYPE c LENGTH 229.

LOOP AT ltab INTO DATA(iss).

  lv_vp1 = iss-valuepart1.
  lv_vp2 = iss-valuepart2.
  lv_vp3 = iss-valuepart3.
  lv_vp4 = iss-valuepart4.

  CONCATENATE lv_ext_combined
              lv_vp1
              lv_vp2
              lv_vp3
              lv_vp4
         INTO lv_ext_combined
         RESPECTING BLANKS.

  DATA(lv_len) = strlen( lv_ext_combined ).

ENDLOOP.