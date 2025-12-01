window.addEventListener("scroll", function () {
    const header = document.getElementById("main-header");
    header.classList.toggle("sticky", window.scrollY > 10);
});
function openLogin() {
    document.getElementById('login-overlay').style.display = 'flex';
    history.pushState(null, null, '?login');
}

function closeLogin() {
    document.getElementById('login-overlay').style.display = 'none';
    history.pushState(null, null, window.location.pathname);
}

// Tự động mở popup nếu URL chứa ?login
window.addEventListener('DOMContentLoaded', () => {
    if (window.location.search.includes('login')) {
        openLogin();
    }
});
function increaseQty() {
    let qty = document.getElementById("quantity");
    let hidden = document.getElementById("qtyHidden");
    let current = parseInt(qty.value);
    qty.value = current + 1;
    hidden.value = current + 1;
}

function decreaseQty() {
    let qty = document.getElementById("quantity");
    let hidden = document.getElementById("qtyHidden");
    let current = parseInt(qty.value);
    if (current > 1) {
        qty.value = current - 1;
        hidden.value = current - 1;
    }
}


// ----Mo ta san pham--------

function openTab(tabId) {
    const tabs = document.querySelectorAll(".tab-pane");
    const buttons = document.querySelectorAll(".tab-btn");
    tabs.forEach((tab) => tab.classList.remove("active"));
    buttons.forEach((btn) => btn.classList.remove("active"));
    document.getElementById(tabId).classList.add("active");
    event.currentTarget.classList.add("active");
}

//-------Cart Popup----------
function openCart() {
    const overlay = document.getElementById("cart-overlay");
    if (overlay) {
        overlay.style.display = "block";
    }
}

function closeCart() {
    const overlay = document.getElementById("cart-overlay");
    if (overlay) {
        overlay.style.display = "none";
    }
}

window.addEventListener('DOMContentLoaded', () => {
    if (window.location.search.includes('cart')) {
        openCart();
    }
});
//-----------------------------------
//function updateCartIcon() {
//    fetch('CartStatusServlet')
//            .then(response => response.json())
//            .then(data => {
//                document.querySelector('.icons span').textContent = `(${data.count})`;
//            });
//}
//updateCartIcon();
//-------------------------------------
function updateCartCount() {
    fetch('CartStatusServlet')
            .then(res => res.json())
            .then(data => {
                const span = document.querySelector('.icons span');
                if (span) {
                    span.innerText = `(${data.cartCount})`;
                }
            })
            .catch(error => {
                console.error('Error updating cart count: ', error);
            });
}

//-----------------------------------
function removeFromCart(productId) {
    fetch('RemoveProductServlet', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: 'productId=' + encodeURIComponent(productId)
    })
            .then(response => {
                if (response.ok) {
                    return fetch('CartPopup.jsp');
                } else {
                    throw new Error('Remove failed...');
                }
            })
            .then(res => res.text())
            .then(html => {
                document.getElementById('cart-overlay').outerHTML = html;
                openCart();
                updateCartCount();
            })
            .catch(error => {
                alert(error.message);
            });
}
