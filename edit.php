<?php

require_once 'config.php';

$id = (int)$_GET['id'];

$product = $conn->query(
"SELECT * FROM products WHERE product_id = $id"
)->fetch_assoc();

if($_SERVER['REQUEST_METHOD'] == 'POST'){

    $name = $conn->real_escape_string($_POST['name']);
    $description = $conn->real_escape_string($_POST['description']);
    $price = (float)$_POST['price'];
    $stock = (int)$_POST['stock'];
    $category_id = (int)$_POST['category_id'];
    $supplier_id = (int)$_POST['supplier_id'];

    $sql = "
    UPDATE products
    SET
        name='$name',
        description='$description',
        price='$price',
        stock='$stock',
        category_id='$category_id',
        supplier_id='$supplier_id'
    WHERE product_id='$id'
    ";

    if($conn->query($sql)){
        header("Location:index.php");
        exit();
    }
}

$categories = $conn->query(
"SELECT * FROM categories ORDER BY name"
);

$suppliers = $conn->query(
"SELECT * FROM suppliers ORDER BY contact_person"
);

?>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Product</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

<h1>Edit Product</h1>

<form method="POST">

<label>Product Name</label>
<input
type="text"
name="name"
value="<?php echo htmlspecialchars($product['name']); ?>"
required
>

<label>Description</label>

<textarea
name="description"
required><?php echo htmlspecialchars($product['description']); ?></textarea>

<label>Price</label>
<input
type="number"
step="0.01"
name="price"
value="<?php echo $product['price']; ?>"
required
>

<label>Stock</label>
<input
type="number"
name="stock"
value="<?php echo $product['stock']; ?>"
required
>

<label>Category</label>

<select name="category_id">

<?php while($cat = $categories->fetch_assoc()): ?>

<option
value="<?php echo $cat['category_id']; ?>"
<?php echo ($cat['category_id'] == $product['category_id']) ? 'selected' : ''; ?>
>

<?php echo $cat['name']; ?>

</option>

<?php endwhile; ?>

</select>

<label>Supplier</label>

<select name="supplier_id">

<?php while($sup = $suppliers->fetch_assoc()): ?>

<option
value="<?php echo $sup['supplier_id']; ?>"
<?php echo ($sup['supplier_id'] == $product['supplier_id']) ? 'selected' : ''; ?>
>

<?php echo $sup['contact_person']; ?>

</option>

<?php endwhile; ?>

</select>

<button type="submit" class="btn">
    Update Product
</button>

<a href="index.php" class="btn back-btn">
    Back
</a>

</form>

</div>

</body>
</html>

