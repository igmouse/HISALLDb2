select * from cht_doctor1 where year(op_vt_date) = 2019 and pb_cmp_cd = '50'

select * from CHK_DISEASE where year(op_vt_date) = 2019 and pb_cmp_cd = '50'

SELECT
    PB_CMP_CD,
    OP_VT_DATE,
    OP_VT_NO,
    OP_HN,
    CASE
        WHEN OP_HEARTDISEASE = 0
        THEN 'False'
        WHEN OP_HEARTDISEASE = 1
        THEN 'True'
    END
    OP_HEARTDISEASE,
    CASE
        WHEN OP_HYPERTENSION = 0
        THEN 'False'
        WHEN OP_HYPERTENSION = 1
        THEN 'True'
    END
    OP_HYPERTENSION,
    CASE
        WHEN OP_THYROIDDISEASE = 0
        THEN 'False'
        WHEN OP_THYROIDDISEASE = 1
        THEN 'True'
    END
    OP_THYROIDDISEASE,
    CASE
        WHEN OP_HIGHFATDISEASE = 0
        THEN 'False'
        WHEN OP_HIGHFATDISEASE = 1
        THEN 'True'
    END
    OP_HIGHFATDISEASE,
    CASE
        WHEN OP_DIABETESDISEASE = 0
        THEN 'False'
        WHEN OP_DIABETESDISEASE = 1
        THEN 'True'
    END
    OP_DIABETESDISEASE,
    CASE
        WHEN OP_MIGRAIDISEASE = 0
        THEN 'False'
        WHEN OP_MIGRAIDISEASE = 1
        THEN 'True'
    END
    OP_MIGRAIDISEASE,
    CASE
        WHEN OP_GASTRITISDISEASE = 0
        THEN 'False'
        WHEN OP_GASTRITISDISEASE = 1
        THEN 'True'
    END
    OP_GASTRITISDISEASE,
    CASE
        WHEN OP_ASTHMADISEASE = 0
        THEN 'False'
        WHEN OP_ASTHMADISEASE = 1
        THEN 'True'
    END
    OP_ASTHMADISEASE,
    CASE
        WHEN OP_ALLERGYDISEASE = 0
        THEN 'False'
        WHEN OP_ALLERGYDISEASE = 1
        THEN 'True'
    END
    OP_ALLERGYDISEASE,
    CASE
        WHEN OP_SMOKING = 1
        THEN 'สูบ'
        WHEN OP_SMOKING = 2
        THEN 'บางครั้ง'
        WHEN OP_SMOKING = 3
        THEN 'ไม่สูบ'
    END
    OP_SMOKING,
    CASE
        WHEN OP_HANDFORCEMEASUREMENT = 0
        THEN 'False'
        WHEN OP_HANDFORCEMEASUREMENT = 1
        THEN 'True'
    END
    OP_HANDFORCEMEASUREMENT,
    CASE
        WHEN OP_DRINKSPIRITS = 1
        THEN 'ไม่ดื่ม'
        WHEN OP_DRINKSPIRITS = 2
        THEN 'บางครั้ง'
        WHEN OP_DRINKSPIRITS = 3
        THEN 'ดื่ม'
    END
    OP_DRINKSPIRITS,
    CASE
        WHEN OP_PREGNANT = 1
        THEN 'ไม่ตั้งครรภ์'
        WHEN OP_PREGNANT = 2
        THEN 'ตั้งครรภ์'
    END
    OP_PREGNANT,
    OP_PREGNANT_VALUE,
    CASE
        WHEN OP_PRERIOD = 0
        THEN 'False'
        WHEN OP_PRERIOD = 1
        THEN 'True'
    END
    OP_PRERIOD,
    CASE
        WHEN OP_BLOODCOLLECTION = 0
        THEN 'False'
        WHEN OP_BLOODCOLLECTION = 1
        THEN 'True'
    END
    OP_BLOODCOLLECTION,
    CASE
        WHEN OP_NOXRAY = 0
        THEN 'False'
        WHEN OP_NOXRAY = 1
        THEN 'True'
    END
    OP_NOXRAY
FROM CHT_DOCTOR1
WHERE PB_CMP_CD = '50'
    AND OP_VT_DATE = '2019-01-14'
    AND OP_VT_NO = 4