<?php
include '../includes/db.php';

header('Content-Type: application/json');
$data = json_decode(file_get_contents('php://input'), true);

if (!isset($data['cart']) || empty($data['cart'])) {
    echo json_encode(['success' => false, 'message' => 'Cart is empty.']);
    exit;
}

$customer_name = trim($data['customer_name'] ?? '');
$cart = $data['cart'];
$discountType = $data['discount'] ?? ''; // 'pwd', 'senior', or ''

$total = 0;

// ------------------------------
// CALCULATE TOTAL
// ------------------------------
foreach ($cart as $item) {
    $total += $item['price'] * $item['qty'];
}

// Apply 20% discount if PWD or Senior
if ($discountType === 'pwd' || $discountType === 'senior') {
    $total *= 0.8;
}

// ------------------------------
// INSERT ORDER
// ------------------------------
$stmt = $conn->prepare("INSERT INTO orders (customer_name, total_amount, status, discount_type) VALUES (?, ?, 'Completed', ?)");
$stmt->bind_param("sds", $customer_name, $total, $discountType);

if (!$stmt->execute()) {
    echo json_encode([
        'success' => false,
        'message' => 'Failed to insert order.',
        'error' => $stmt->error
    ]);
    exit;
}

$order_id = $stmt->insert_id;
$stmt->close();

// ------------------------------
// INSERT ORDER ITEMS
// ------------------------------
$stmt = $conn->prepare("INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)");
foreach ($cart as $item) {
    $stmt->bind_param("iiid", $order_id, $item['id'], $item['qty'], $item['price']);
    $stmt->execute();
}
$stmt->close();

// ====================================================================
// DEDUCT INGREDIENTS & MATERIALS AND LOG USAGE
// ====================================================================
foreach ($cart as $item) {
    $product_id = $item['id'];
    $qty_ordered = $item['qty'];

    // ------------------------------
    // Ingredients
    // ------------------------------
    $sql_ing = "SELECT ingredient_id, quantity FROM product_ingredients WHERE product_id = ?";
    $stmt_ing = $conn->prepare($sql_ing);
    $stmt_ing->bind_param("i", $product_id);
    $stmt_ing->execute();
    $result_ing = $stmt_ing->get_result();

    while ($row = $result_ing->fetch_assoc()) {
        $ingredient_id = $row['ingredient_id'];
        $used_qty = $row['quantity'] * $qty_ordered;

        // Deduct stock
        $update = $conn->prepare("UPDATE ingredients SET stock_quantity = stock_quantity - ? WHERE id = ?");
        $update->bind_param("di", $used_qty, $ingredient_id);
        $update->execute();
        $update->close();

        // Log usage
        $log = $conn->prepare("INSERT INTO inventory_log (item_type, item_id, product_id, order_id, quantity_used, created_at) VALUES ('ingredient', ?, ?, ?, ?, NOW())");
        $log->bind_param("iiid", $ingredient_id, $product_id, $order_id, $used_qty);
        $log->execute();
        $log->close();
    }
    $stmt_ing->close();

    // ------------------------------
    // Materials
    // ------------------------------
    $sql_mat = "SELECT material_id, quantity FROM product_materials WHERE product_id = ?";
    $stmt_mat = $conn->prepare($sql_mat);
    $stmt_mat->bind_param("i", $product_id);
    $stmt_mat->execute();
    $result_mat = $stmt_mat->get_result();

    while ($row = $result_mat->fetch_assoc()) {
        $material_id = $row['material_id'];
        $used_qty = $row['quantity'] * $qty_ordered;

        // Deduct stock
        $update = $conn->prepare("UPDATE materials SET stock_quantity = stock_quantity - ? WHERE id = ?");
        $update->bind_param("di", $used_qty, $material_id);
        $update->execute();
        $update->close();

        // Log usage
        $log = $conn->prepare("INSERT INTO inventory_log (item_type, item_id, product_id, order_id, quantity_used, created_at) VALUES ('material', ?, ?, ?, ?, NOW())");
        $log->bind_param("iiid", $material_id, $product_id, $order_id, $used_qty);
        $log->execute();
        $log->close();
    }
    $stmt_mat->close();
}

// ====================================================================
// DONE — RETURN SUCCESS
// ====================================================================
echo json_encode([
    'success' => true,
    'message' => 'Order placed, ingredients and materials updated and logged successfully.',
    'order_id' => $order_id
]);
?>
