<?php

require_once 'config.php';

if($_SERVER['REQUEST_METHOD'] == 'POST'){

    $name = $conn->real_escape_string($_POST['name']);
    $description = $conn->real_escape_string($_POST['description']);
    $price = (float)$_POST['price'];
    $stock = (int)$_POST['stock'];
    $category_id = (int)$_POST['category_id'];
    $supplier_id = (int)$_POST['supplier_id'];

    $sql = "INSERT INTO products
    (name,description,price,stock,category_id,supplier_id)
    VALUES
    ('$name','$description','$price','$stock','$category_id','$supplier_id')";

    if($conn->query($sql)){
        header("Location:index.php");
        exit();
    }
}

$categories = $conn->query("SELECT * FROM categories ORDER BY name");
$suppliers = $conn->query("SELECT * FROM suppliers ORDER BY contact_person");

?>

<!DOCTYPE html>
<html>
<head>
    <title>Add Product</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

<h1>Add Product</h1>

<form method="POST">

<label>Product Name</label>
<input type="text" name="name" required>

<label>Description</label>
<textarea name="description" required></textarea>

<label>Price</label>
<input type="number" step="0.01" name="price" required>

<label>Stock</label>
<input type="number" name="stock" required>

<label>Category</label>

<select name="category_id" required>

<option value="">Select Category</option>

<?php while($cat = $categories->fetch_assoc()): ?>

<option value="<?php echo $cat['category_id']; ?>">
    <?php echo $cat['name']; ?>
</option>

<?php endwhile; ?>

</select>

<label>Supplier</label>

<select name="supplier_id" required>

<option value="">Select Supplier</option>

<?php while($sup = $suppliers->fetch_assoc()): ?>

<option value="<?php echo $sup['supplier_id']; ?>">
    <?php echo $sup['contact_person']; ?>
</option>

<?php endwhile; ?>

</select>

<button type="submit" class="btn">
    Save Product
</button>

<a href="index.php" class="btn back-btn">
    Back
</a>

</form>

</div>

</body>
</html>

