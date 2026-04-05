<?php

require_once 'db.php';

function create_loan($data) {
    $conn = get_db_connection();
    $sql = "INSERT INTO loan_accounts (client_id, principal, annual_rate, term_months) 
            VALUES (:cid, :pri, :rate, :term) RETURNING loan_id INTO :lid";
    
    $stmt = oci_parse($conn, $sql);
    oci_bind_by_name($stmt, ':cid', $data['client_id']);
    oci_bind_by_name($stmt, ':pri', $data['principal']);
    oci_bind_by_name($stmt, ':rate', $data['annual_rate']);
    oci_bind_by_name($stmt, ':term', $data['term_months']);
    $loan_id = null; 

    oci_bind_by_name($stmt, ':lid', $loan_id, -1, SQLT_INT);
    oci_bind_by_name($stmt, ':lid', $loan_id, -1, SQLT_INT);
    
    if (oci_execute($stmt)) {
        // Automatically trigger the PL/SQL procedure [cite: 60]
        $proc = oci_parse($conn, "BEGIN generate_payment_schedule(:lid); END;");
        oci_bind_by_name($proc, ':lid', $loan_id);
        oci_execute($proc);
        return $loan_id;
    }
    return false;
}