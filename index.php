<?php
require_once 'config.php';

$sql = "
SELECT
    p.product_id,
    p.name,
    p.description,
    p.price,
    p.stock,
    c.name AS category,
    s.contact_person AS supplier,
    p.created_at
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
ORDER BY p.product_id ASC
";

$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html>
<head>
    <title>Product Inventory System</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

    <h1>Product Inventory System</h1>

    <a href="add.php" class="btn">Add Product</a>

    <table>

        <tr>
            <th>ID</th>
            <th>Product</th>
            <th>Description</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Category</th>
            <th>Supplier</th>
            <th>Created At</th>
            <th>Actions</th>
        </tr>

        <?php while($row = $result->fetch_assoc()): ?>

        <tr>
            <td><?php echo $row['product_id']; ?></td>
            <td><?php echo htmlspecialchars($row['name']); ?></td>
            <td><?php echo htmlspecialchars($row['description']); ?></td>
            <td>₱<?php echo number_format($row['price'],2); ?></td>
            <td><?php echo $row['stock']; ?></td>
            <td><?php echo htmlspecialchars($row['category']); ?></td>
            <td><?php echo htmlspecialchars($row['supplier']); ?></td>
            <td><?php echo $row['created_at']; ?></td>

            <td>
                <a href="edit.php?id=<?php echo $row['product_id']; ?>" class="edit-btn">
                    Edit
                </a>
            </td>
        </tr>

        <?php endwhile; ?>

    </table>

</div>

</body>
</html>
