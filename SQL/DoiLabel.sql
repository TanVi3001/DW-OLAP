UPDATE dbo.DIM_SEVERITY
SET SEVERITY_DESC = CASE ID_SEVERITY
    WHEN 1 THEN N'Mức 1: Ảnh hưởng nhẹ'
    WHEN 2 THEN N'Mức 2: Tắc nghẽn trung bình'
    WHEN 3 THEN N'Mức 3: Tắc nghẽn nghiêm trọng'
    WHEN 4 THEN N'Mức 4: Cực kỳ nghiêm trọng'
END;
