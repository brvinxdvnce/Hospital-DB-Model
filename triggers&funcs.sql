
CREATE OR REPLACE FUNCTION check_bed_number()
RETURNS TRIGGER AS $$
    BEGIN
        IF NEW.bed_id > (
            SELECT beds_count 
            FROM ward 
            WHERE hospital_id = NEW.hospital_id AND ward_id = NEW.ward_id
            ) THEN
            RAISE EXCEPTION 'Bed number exceeds the number of beds in the ward';
        END IF;
        RETURN NEW;
    END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION update_beds_count()
RETURNS TRIGGER AS $$
DECLARE
    h_id INT;
BEGIN
    IF TG_OP = 'DELETE' THEN
        h_id := OLD.hospital_id;
    ELSE
        h_id := NEW.hospital_id;
    END IF;

    UPDATE hospital
    SET beds_count = (
        SELECT COALESCE(SUM(beds_count), 0)
        FROM ward
        WHERE hospital_id = h_id
    )
    WHERE hospital_id = h_id;

    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    ELSE
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_hospital_beds_count
AFTER INSERT OR UPDATE OR DELETE ON ward
FOR EACH ROW
EXECUTE FUNCTION update_beds_count();   

CREATE TRIGGER check_placement_bed_number
BEFORE INSERT OR UPDATE ON placement
FOR EACH ROW
EXECUTE FUNCTION check_bed_number();