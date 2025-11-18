console.log("Add to cart");

function addToCart(pid, pName, pPrice) {
    let cart = localStorage.getItem("cart");
    if (cart == null) {
        let products = [];
        let product = {
            productId: pid,
            productName: pName,
            productQuantity: 1,
            productPrice: pPrice
        };
        products.push(product);
        localStorage.setItem("cart", JSON.stringify(products));
    }
    else {
        let pCart = JSON.parse(cart);
        let oldProduct = pCart.find((item) => item.productId == pid);
        if (oldProduct) {
            oldProduct.productQuantity = oldProduct.productQuantity + 1;
            localStorage.setItem("cart", JSON.stringify(pCart));
        }
        else {
            let product = {
                productId: pid,
                productName: pName,
                productQuantity: 1,
                productPrice: pPrice
            };
            pCart.push(product);
            localStorage.setItem("cart", JSON.stringify(pCart));
        }
    }
}

function updateCart(){
 let cartString = localStorage.getItem("cart");
}
