<?php
ob_clean();
require('admin/inc/essentials.php');
require('admin/inc/db_config.php');
require_once __DIR__ . '/vendor/autoload.php';

use Picqer\Barcode\BarcodeGeneratorPNG;
// use TCPDF;

session_start();

if (!(isset($_SESSION['login']) && $_SESSION['login'] == true)) {
    redirect("index.php");
}

if (isset($_GET['gen_pdf']) && isset($_GET['id'])) {
    $frm_data = filteration($_GET);
    $booking_id = mysqli_real_escape_string($con, $frm_data['id']);

    $query = "SELECT bo.*, bd.*, b.*, uc.email, uc.name AS user_name, uc.phonenum 
              FROM `payment` bo
              INNER JOIN `booking` bd ON bo.payment_id = bd.payment_id
              INNER JOIN `users` uc ON bd.user_id = uc.id
              INNER JOIN `buses` b ON bd.bus_id = b.id
              WHERE bd.booking_id='$booking_id'";
    $res = mysqli_query($con, $query);
    if (!$res) die('Query Failed: ' . mysqli_error($con));

    $data = mysqli_fetch_assoc($res);

    // Prepare values
    $date = date("d.m.Y", strtotime($data['datentime']));

    // Generate barcode
    $generator = new BarcodeGeneratorPNG();
    $barcode = $generator->getBarcode($data['order_id'], $generator::TYPE_CODE_128);
    $barcodePath = __DIR__ . '/barcode.png';
    file_put_contents($barcodePath, $barcode);

    // --- PAGE SETUP ---
$pdf = new TCPDF('L', 'mm', array(200, 80), true, 'UTF-8', false);
$pdf->SetMargins(5, 0, 5);
$pdf->AddPage();
$pdf->SetAutoPageBreak(false);

// --- HEADER BAR ---
$pdf->SetFillColor(255, 165, 0);
$pdf->Rect(0, 0, 200, 15, 'F');
$pdf->SetTextColor(255, 255, 255);
$pdf->SetFont('dejavusans', 'B', 14);
$pdf->Text(8, 9, 'MY BUS'); // aligned neatly to left
$pdf->SetFont('dejavusans', 'B', 12);
$pdf->Text(165, 9, 'BUS TICKET'); // stays right side

// --- PASSENGER DETAILS ---
$pdf->SetTextColor(0, 0, 0);
$pdf->SetFont('dejavusans', 'B', 11);
$pdf->Text(10, 25, 'Passenger');
$pdf->SetFont('dejavusans', '', 10);
$pdf->Text(10, 31, 'Name: ' . $data['user_name']);
$pdf->Text(10, 37, 'Email: ' . ($data['email'] ?? 'N/A'));
$pdf->Text(10, 43, 'Phone: ' . $data['phonenum']);

// --- JOURNEY DETAILS ---
$pdf->SetFont('dejavusans', 'B', 11);
$pdf->Text(70, 25, 'Journey');
$pdf->SetFont('dejavusans', '', 10);
$pdf->Text(70, 31, 'From: ' . ucwords($data['source']));
$pdf->Text(70, 37, 'To: ' . ucwords($data['destination']));
$pdf->Text(70, 43, 'Date: ' . $date);
$pdf->Text(70, 49, 'Seat No: ' . $data['seat_number']);

// --- TICKET INFO ---
$pdf->SetFont('dejavusans', 'B', 11);
$pdf->Text(130, 25, 'Ticket Info');
$pdf->SetFont('dejavusans', '', 10);
$pdf->Text(130, 31, 'Ticket No: ' . $data['order_id']);
$pdf->Text(130, 37, 'Bus: ' . $data['bus_name']);
$pdf->Text(130, 43, 'Amount: ₹' . $data['trans_amt']);
$pdf->Text(130, 49, 'Status: ' . ucfirst($data['status']));

// --- SEPARATOR LINE ---
$pdf->SetDrawColor(180, 180, 180);
$pdf->SetLineStyle(['width' => 0.1, 'dash' => 1]);
$pdf->Line(10, 58, 190, 58);
$pdf->SetLineStyle(['dash' => 0]);

// --- BARCODE SECTION ---
$barcodeWidth = 60;
$pageWidth = 200;
$barcodeX = ($pageWidth - $barcodeWidth) / 2;
$barcodeY = 64; // placed lower for spacing

$pdf->SetFont('dejavusans', '', 8);
$pdf->SetTextColor(100, 100, 100);
$pdf->Text($barcodeX + 10, $barcodeY - 4, 'Scan to verify ticket');
$pdf->Image($barcodePath, $barcodeX, $barcodeY, $barcodeWidth, 14, 'PNG');

// --- FOOTER ---
// $pdf->SetFont('dejavusans', 'I', 9);
// $pdf->SetTextColor(80, 80, 80);
// $pdf->Text(28, 78, 'Thank you for booking with MY BUS SERVICE | support@MY BUS.com');

    unlink($barcodePath);
    ob_end_clean();
    $pdf->Output($data['order_id'] . "_ticket.pdf", "D");
} else {
    header('location: index.php');
}

