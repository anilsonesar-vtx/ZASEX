CLASS zcl_as_ex01 DEFINITION
  INHERITING FROM CL_DEMO_CLASSRUN
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  METHODS main REDEFINITION.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_AS_EX01 IMPLEMENTATION.


METHOD main.

    DATA: lv_islm_scenario TYPE aic_islm_scenario_id=>type,
          lv_prompt        TYPE string,
          lv_answer        TYPE string,
          lv_system_prompt TYPE string,
          lv_error         TYPE string.

    lv_islm_scenario = 'ZAICORE1'.

    TRY.
        FINAL(lref_api) = cl_aic_islm_compl_api_factory=>get(  )->create_instance( lv_islm_scenario  ).
      CATCH cx_aic_api_islm_instantiation INTO DATA(lref_instance_error).

        lv_error = |Error occurred: | && lref_instance_error->get_text( ).

        out->write( lv_error  ).

        EXIT.

    ENDTRY.

    lv_prompt = `Suggest some good coding languages for beginners?`.


    TRY.

        lv_answer = lref_api->execute_for_string( lv_prompt )->get_completion( ).

        out->write( lv_answer ).

      CATCH cx_aic_completion_api INTO DATA(lref_exec_error).

        lv_error = |Error occurred: | && lref_exec_error->get_text( ).

        out->write( lv_error  ).

    ENDTRY.


ENDMETHOD.
ENDCLASS.
