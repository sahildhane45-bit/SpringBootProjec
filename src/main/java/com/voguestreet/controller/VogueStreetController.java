package com.voguestreet.controller;
import java.text.DecimalFormat;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import com.razorpay.RazorpayClient;
import com.voguestreet.bean.Admin;
import com.voguestreet.bean.Cart;
import com.voguestreet.bean.Category;
import com.voguestreet.bean.Contact;
import com.voguestreet.bean.Order;
import com.voguestreet.bean.OrderItem;
import com.voguestreet.bean.Product;
import com.voguestreet.bean.Register;
import com.voguestreet.bean.Wishlist;
import com.voguestreet.dao.AdminDao;
import com.voguestreet.dao.CartDao;
import com.voguestreet.dao.CategoryDao;
import com.voguestreet.dao.ContactDao;
import com.voguestreet.dao.OrderDao;
import com.voguestreet.dao.OrderItemDao;
import com.voguestreet.dao.ProductDao;
import com.voguestreet.dao.RegisterDao;
import com.voguestreet.dao.WishlistDao;

import jakarta.mail.internet.MimeMessage;
import jakarta.mail.MessagingException;

import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class VogueStreetController {
	
	
	
	@RequestMapping("/index")
	public String index(HttpServletRequest request) {

	    List<Product> products = (List<Product>) productDao.findAll();

	    request.setAttribute("products", products);

	    return "index";
	}
	
	@RequestMapping("/about")
	public String about() {
		return "about";
	}
	
	@RequestMapping("/contact")
	public String contact() {
		return "contact";
	}
	
	@Autowired
	ContactDao cd;
	
	@RequestMapping("/contactdata")
	public String contactdata(Contact c) throws Exception {

	    // Save Contact
	    cd.save(c);

	    // ==========================
	    // Email to Customer
	    // ==========================

	    MimeMessage customerMessage = mailSender.createMimeMessage();

	    MimeMessageHelper customerHelper =
	            new MimeMessageHelper(customerMessage, true);

	    customerHelper.setTo(c.getEmail());

	    customerHelper.setSubject("We've Received Your Message | VogueStreet");

	    String customerHtml =

	            "<html>"

	            + "<body style='background:#f5f5f5;font-family:Arial;padding:30px;'>"

	            + "<table style='max-width:650px;background:white;margin:auto;border-radius:10px;'>"

	            + "<tr>"

	            + "<td style='background:#111;padding:25px;text-align:center;'>"

	            + "<h1 style='color:#b8915c;'>VogueStreet</h1>"

	            + "<p style='color:white;'>Premium Fashion Store</p>"

	            + "</td>"

	            + "</tr>"

	            + "<tr>"

	            + "<td style='padding:35px;'>"

	            + "<h2>Hello " + c.getFullName() + ",</h2>"

	            + "<p>Thank you for contacting <b>VogueStreet</b>.</p>"

	            + "<p>We have successfully received your message.</p>"

	            + "<br>"

	            + "<table style='width:100%;border-collapse:collapse;'>"

	            + "<tr><td><b>Subject</b></td><td>" + c.getSubject() + "</td></tr>"

	            + "<tr><td><b>Message</b></td><td>" + c.getMessage() + "</td></tr>"

	            + "</table>"

	            + "<br>"

	            + "<p>Our support team will review your request and respond within <b>24 hours</b>.</p>"

	            + "<br>"

	            + "<p>Regards,<br><b>VogueStreet Customer Support</b></p>"

	            + "</td>"

	            + "</tr>"

	            + "</table>"

	            + "</body>"

	            + "</html>";

	    customerHelper.setText(customerHtml, true);

	    mailSender.send(customerMessage);

	    // ==========================
	    // Email to Admin
	    // ==========================

	    MimeMessage adminMessage = mailSender.createMimeMessage();

	    MimeMessageHelper adminHelper =
	            new MimeMessageHelper(adminMessage, true);

	    adminHelper.setTo("sahildhane45@gmail.com"); // Admin Email

	    adminHelper.setSubject("📩 New Contact Message Received");

	    String adminHtml =

	            "<html>"

	            + "<body style='font-family:Arial;'>"

	            + "<h2>New Contact Request</h2>"

	            + "<table border='1' cellpadding='10' cellspacing='0'>"

	            + "<tr><td><b>Name</b></td><td>" + c.getFullName() + "</td></tr>"

	            + "<tr><td><b>Email</b></td><td>" + c.getEmail() + "</td></tr>"

	            + "<tr><td><b>Subject</b></td><td>" + c.getSubject() + "</td></tr>"

	            + "<tr><td><b>Message</b></td><td>" + c.getMessage() + "</td></tr>"

	            + "</table>"

	            + "<br>"

	            + "<h3>Login to VogueStreet Admin Panel to reply.</h3>"

	            + "</body>"

	            + "</html>";

	    adminHelper.setText(adminHtml, true);

	    mailSender.send(adminMessage);

	    return "contact";
	}
	
	@RequestMapping("/products")
	public String products(HttpServletRequest request) {

	    List<Product> products = (List<Product>) productDao.findAll();

	    request.setAttribute("products", products);

	    return "products";
	}
	@Autowired
	CartDao cartDao;
	
	@RequestMapping("/cart")
	public String cart(HttpServletRequest request, HttpSession session) {

	    Register user = (Register) session.getAttribute("user");

	    if (user == null) {
	        return "redirect:login";
	    }

	    List<Cart> cartList = cartDao.findByUserId(user.getId());

	    request.setAttribute("cartList", cartList);

	    return "cart";
	}
	
	@RequestMapping("/increase")
	public String increase(Integer id) {

	    Cart cart = cartDao.findById(id).get();

	    cart.setQuantity(cart.getQuantity() + 1);

	    cartDao.save(cart);

	    return "redirect:cart";
	}
	
	@RequestMapping("/decrease")
	public String decrease(Integer id) {

	    Cart cart = cartDao.findById(id).get();

	    if(cart.getQuantity() > 1){

	        cart.setQuantity(cart.getQuantity() - 1);

	        cartDao.save(cart);

	    }else{

	        cartDao.delete(cart);

	    }

	    return "redirect:cart";
	}
	
	@RequestMapping("/removeCart")
	public String removeCart(Integer id){

	    cartDao.deleteById(id);

	    return "redirect:cart";
	}
	
	@RequestMapping("/addtocart")
	public String addtocart(@RequestParam("productId") Integer productId,
	                        @RequestParam("size") String size,
	                        @RequestParam("quantity") Integer quantity,
	                        HttpSession session) {

	    Register user = (Register) session.getAttribute("user");

	    if (user == null) {
	        return "redirect:login";
	    }

	    Cart cart = cartDao.findByUserIdAndProductIdAndSize(
	            user.getId(),
	            productId,
	            size);

	    if (cart != null) {

	        cart.setQuantity(cart.getQuantity() + quantity);

	    } else {

	        cart = new Cart();
	        cart.setUserId(user.getId());
	        cart.setProductId(productId);
	        cart.setSize(size);
	        cart.setQuantity(quantity);

	    }

	    cartDao.save(cart);

	    return "redirect:cart";
	}
	
	@Autowired
	OrderDao orderDao;

	@Autowired
	OrderItemDao orderItemDao;
	
	@RequestMapping("/placeorder")
	public String placeorder(HttpSession session,
	                         String fullName,
	                         String email,
	                         String mobile,
	                         String address,
	                         String city,
	                         String zip,
	                         String paymentMethod) throws MessagingException {

	    Register user = (Register) session.getAttribute("user");

	    if (user == null) {
	        return "redirect:login";
	    }

	    List<Cart> cartList = cartDao.findByUserId(user.getId());

	    if (cartList.isEmpty()) {
	        return "redirect:cart";
	    }

	    double subtotal = 0;

	    for (Cart c : cartList) {

	        Product p = productDao.findById(c.getProductId()).orElse(null);

	        if (p != null) {
	            subtotal += p.getPrice() * c.getQuantity();
	        }
	    }

	    double shipping = subtotal > 750 ? 0 : 99;
	    double tax = subtotal * 0.08;
	    double discount = subtotal > 5000 ? subtotal * 0.05 : 0;
	    double total = subtotal + shipping + tax - discount;

	    // Save Order
	    Order order = new Order();

	    order.setUserId(user.getId());
	    order.setFullName(fullName);
	    order.setEmail(email);
	    order.setMobile(mobile);
	    order.setAddress(address);
	    order.setCity(city);
	    order.setPincode(zip);

	    order.setPaymentMethod(paymentMethod);

	    order.setSubtotal(subtotal);
	    order.setShipping(shipping);
	    order.setTax(tax);
	    order.setDiscount(discount);
	    order.setTotal(total);

	    

	    // Payment Status
	    if ("RAZORPAY".equalsIgnoreCase(paymentMethod)) {
	        order.setStatus("Processing");
	    } else {
	        order.setStatus("Processing");
	    }
	    orderDao.save(order);

	    // Save Order Items
	    for (Cart c : cartList) {

	        Product p = productDao.findById(c.getProductId()).orElse(null);

	        if (p != null) {

	            OrderItem item = new OrderItem();

	            item.setOrderId(order.getId());
	            item.setProductId(p.getId());
	            item.setQuantity(c.getQuantity());
	            item.setPrice(p.getPrice());
	            item.setSize(c.getSize());

	            orderItemDao.save(item);
	        }
	    }

	    // Clear Cart
	    cartDao.deleteAll(cartList);
	    
	 // ==========================
	 // Send Order Confirmation Email
	 // ==========================

	 String paymentStatus;

	 if ("RAZORPAY".equalsIgnoreCase(paymentMethod)) {
	     paymentStatus = "Paid";
	 } else {
	     paymentStatus = "Pending (Cash On Delivery)";
	 }

	 MimeMessage message = mailSender.createMimeMessage();

	 MimeMessageHelper helper = new MimeMessageHelper(message, true);

	 helper.setTo(user.getEmail());

	 helper.setSubject("🛍 VogueStreet - Order Confirmation");

	 String html =
	 "<html>"
	 + "<body style='font-family:Arial;background:#f5f5f5;padding:30px;'>"

	 + "<table style='max-width:700px;margin:auto;background:white;border-radius:10px;'>"

	 + "<tr>"
	 + "<td style='background:#111;padding:25px;text-align:center;'>"
	 + "<h1 style='color:#b8915c;margin:0;'>VogueStreet</h1>"
	 + "<p style='color:white;'>Premium Fashion Store</p>"
	 + "</td>"
	 + "</tr>"

	 + "<tr>"
	 + "<td style='padding:35px;'>"

	 + "<h2>Hello " + fullName + " 👋</h2>"

	 + "<p>Thank you for shopping with <b>VogueStreet</b>.</p>"

	 + "<p>Your order has been placed successfully.</p>"

	 + "<hr>"

	 + "<table style='width:100%;font-size:15px;'>"

	 + "<tr>"
	 + "<td><b>Order ID</b></td>"
	 + "<td>#VS" + order.getId() + "</td>"
	 + "</tr>"

	 + "<tr>"
	 + "<td><b>Order Status</b></td>"
	 + "<td>" + order.getStatus() + "</td>"
	 + "</tr>"

	 + "<tr>"
	 + "<td><b>Payment Method</b></td>"
	 + "<td>" + paymentMethod + "</td>"
	 + "</tr>"

	 + "<tr>"
	 + "<td><b>Payment Status</b></td>"
	 + "<td>" + paymentStatus + "</td>"
	 + "</tr>"

	 + "<tr>"
	 + "<td><b>Subtotal</b></td>"
	 + "<td>₹" + subtotal + "</td>"
	 + "</tr>"

	 + "<tr>"
	 + "<td><b>Shipping</b></td>"
	 + "<td>₹" + shipping + "</td>"
	 + "</tr>"

	 + "<tr>"
	 + "<td><b>Tax</b></td>"
	 + "<td>₹" + tax + "</td>"
	 + "</tr>"

	 + "<tr>"
	 + "<td><b>Discount</b></td>"
	 + "<td>₹" + discount + "</td>"
	 + "</tr>"

	 + "<tr style='font-size:18px;'>"
	 + "<td><b>Total Amount</b></td>"
	 + "<td><b>₹" + total + "</b></td>"
	 + "</tr>"

	 + "</table>"

	 + "<br>"

	 + "<h3>Delivery Address</h3>"

	 + "<p>"
	 + fullName + "<br>"
	 + address + "<br>"
	 + city + " - " + zip + "<br>"
	 + mobile
	 + "</p>"

	 + "<br>";

	 if ("RAZORPAY".equalsIgnoreCase(paymentMethod)) {

	     html +=
	     "<div style='background:#e8f5e9;padding:15px;border-left:5px solid green;'>"
	     + "<b>Payment Received Successfully ✔</b><br>"
	     + "Thank you. Your online payment has been received."
	     + "</div>";

	 } else {

	     html +=
	     "<div style='background:#fff3cd;padding:15px;border-left:5px solid orange;'>"
	     + "<b>Cash on Delivery</b><br>"
	     + "Please pay the amount when your order is delivered."
	     + "</div>";
	 }

	 html +=

	 "<br>"

	 + "<p>You can track your order from <b>My Orders</b>.</p>"

	 + "<br>"

	 + "<p>Regards,<br><b>VogueStreet Team</b></p>"

	 + "</td>"

	 + "</tr>"

	 + "<tr>"

	 + "<td style='background:#111;color:white;text-align:center;padding:20px;'>"

	 + "© 2026 VogueStreet | Mumbai, India"

	 + "</td>"

	 + "</tr>"

	 + "</table>"

	 + "</body>"

	 + "</html>";

	 try {
		helper.setText(html, true);
	} catch (MessagingException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}

	 mailSender.send(message);
	 
	 
	// ==========================
	// Send Order Notification to Admin
	// ==========================

	MimeMessage adminMessage = mailSender.createMimeMessage();

	MimeMessageHelper adminHelper =
	        new MimeMessageHelper(adminMessage, true);

	adminHelper.setTo("sahildhane45@gmail.com");   // Admin Email

	adminHelper.setSubject("🛒 New Order Received - VogueStreet");

	String adminHtml =

	"<html>"

	+ "<body style='background:#f5f5f5;font-family:Arial;padding:30px;'>"

	+ "<table style='max-width:700px;background:white;margin:auto;border-radius:10px;'>"

	+ "<tr>"

	+ "<td style='background:#111111;padding:25px;text-align:center;'>"

	+ "<h1 style='color:#b8915c;margin:0;'>VogueStreet Admin</h1>"

	+ "<p style='color:white;'>New Order Notification</p>"

	+ "</td>"

	+ "</tr>"

	+ "<tr>"

	+ "<td style='padding:35px;'>"

	+ "<h2>New Order Received 🎉</h2>"

	+ "<p>A customer has successfully placed an order.</p>"

	+ "<hr>"

	+ "<table style='width:100%;font-size:15px;'>"

	+ "<tr><td><b>Order ID</b></td><td>#VS" + order.getId() + "</td></tr>"

	+ "<tr><td><b>Customer Name</b></td><td>" + fullName + "</td></tr>"

	+ "<tr><td><b>Email</b></td><td>" + email + "</td></tr>"

	+ "<tr><td><b>Mobile</b></td><td>" + mobile + "</td></tr>"

	+ "<tr><td><b>Address</b></td><td>"
	+ address + ", " + city + " - " + zip
	+ "</td></tr>"

	+ "<tr><td><b>Payment Method</b></td><td>"
	+ paymentMethod
	+ "</td></tr>"

	+ "<tr><td><b>Payment Status</b></td><td>"
	+ paymentStatus
	+ "</td></tr>"

	+ "<tr><td><b>Order Status</b></td><td>"
	+ order.getStatus()
	+ "</td></tr>"

	+ "<tr><td><b>Subtotal</b></td><td>₹"
	+ subtotal
	+ "</td></tr>"

	+ "<tr><td><b>Shipping</b></td><td>₹"
	+ shipping
	+ "</td></tr>"

	+ "<tr><td><b>Tax</b></td><td>₹"
	+ tax
	+ "</td></tr>"

	+ "<tr><td><b>Discount</b></td><td>₹"
	+ discount
	+ "</td></tr>"

	+ "<tr style='font-size:18px;'>"

	+ "<td><b>Total Amount</b></td>"

	+ "<td><b>₹" + total + "</b></td>"

	+ "</tr>"

	+ "</table>"

	+ "<br>"

	+ "<div style='background:#eef4ff;padding:15px;border-left:5px solid #0d6efd;'>"

	+ "<b>Action Required</b><br>"

	+ "Please login to the VogueStreet Admin Panel and process this order."

	+ "</div>"

	+ "<br>"

	+ "<p>Regards,<br><b>VogueStreet System</b></p>"

	+ "</td>"

	+ "</tr>"

	+ "<tr>"

	+ "<td style='background:#111111;color:white;text-align:center;padding:20px;'>"

	+ "© 2026 VogueStreet Admin Panel"

	+ "</td>"

	+ "</tr>"

	+ "</table>"

	+ "</body>"

	+ "</html>";

	adminHelper.setText(adminHtml, true);

	mailSender.send(adminMessage);

	    return "redirect:ordersuccess";
	    
	    
	    
	}
	
	@RequestMapping("/createRazorpayOrder")
	@ResponseBody
	public Map<String,Object> createRazorpayOrder(Double amount) throws Exception {

	    RazorpayClient client =
	            new RazorpayClient(
	                    "rzp_test_Rdd2oRu7rzNm1m",
	                    "6HxBaBeW3zCWq4BcBdJENEvL");

	    JSONObject obj = new JSONObject();

	    obj.put("amount",(int)(amount*100));
	    obj.put("currency","INR");
	    obj.put("receipt","receipt_"+System.currentTimeMillis());

	    com.razorpay.Order order =
	            client.orders.create(obj);

	    Map<String,Object> map = new HashMap<>();

	    map.put("id",order.get("id"));
	    map.put("amount",order.get("amount"));

	    return map;
	}
	
	@RequestMapping("/checkout")
	public String checkout(HttpSession session, HttpServletRequest request) {

	    Register user = (Register) session.getAttribute("user");

	    if (user == null) {
	        return "redirect:login";
	    }

	    List<Cart> cartList = cartDao.findByUserId(user.getId());

	    List<Product> productList = new ArrayList<>();

	    double subtotal = 0;

	    for (Cart cart : cartList) {

	        Product product = productDao.findById(cart.getProductId()).orElse(null);

	        if (product != null) {

	            productList.add(product);

	            subtotal += product.getPrice() * cart.getQuantity();
	        }
	    }

	    double shipping = subtotal > 750 ? 0 : 99;
	    double tax = subtotal * 0.08;
	    double discount = subtotal > 5000 ? subtotal * 0.05 : 0;
	    double total = subtotal + shipping + tax - discount;

	    request.setAttribute("user", user);
	    request.setAttribute("cartList", cartList);
	    request.setAttribute("productList", productList);

	    request.setAttribute("subtotal", subtotal);
	    request.setAttribute("shipping", shipping);
	    request.setAttribute("tax", tax);
	    request.setAttribute("discount", discount);
	    request.setAttribute("total", total);

	    return "checkout";
	}
	@RequestMapping("/register")
	public String register() {
		return "register";
	}
	
	@Autowired
	RegisterDao rd;

	@RequestMapping("/registeruserdata")
	public String registeruserdata(Register r,
	        @RequestParam("confirmPassword") String confirmPassword) throws Exception {

	    // Check Password
	    if (!r.getPassword().equals(confirmPassword)) {
	        return "register";
	    }

	    // Save User
	    rd.save(r);

	    // ==========================
	    // Welcome Email to User
	    // ==========================

	    MimeMessage userMessage = mailSender.createMimeMessage();

	    MimeMessageHelper userHelper =
	            new MimeMessageHelper(userMessage, true);

	    userHelper.setTo(r.getEmail());

	    userHelper.setSubject("🎉 Welcome to VogueStreet");

	    String userHtml =

	            "<html>"

	            + "<body style='background:#f5f5f5;font-family:Arial;padding:30px;'>"

	            + "<table style='max-width:650px;background:white;margin:auto;border-radius:10px;'>"

	            + "<tr>"
	            + "<td style='background:#111;padding:25px;text-align:center;'>"
	            + "<h1 style='color:#b8915c;'>VogueStreet</h1>"
	            + "<p style='color:white;'>Premium Fashion Store</p>"
	            + "</td>"
	            + "</tr>"

	            + "<tr>"
	            + "<td style='padding:35px;'>"

	            + "<h2>Hello " + r.getFullName() + " 👋</h2>"

	            + "<p>Welcome to <b>VogueStreet</b>.</p>"

	            + "<p>Your account has been created successfully.</p>"

	            + "<p>You can now:</p>"

	            + "<ul>"

	            + "<li>Browse Premium Fashion</li>"

	            + "<li>Add Products to Wishlist</li>"

	            + "<li>Place Orders Securely</li>"

	            + "<li>Track Your Orders</li>"

	            + "</ul>"

	            + "<br>"

	            + "<a href='http://localhost:8080/login' "

	            + "style='background:#b8915c;color:white;padding:12px 25px;text-decoration:none;border-radius:5px;'>"

	            + "Login Now"

	            + "</a>"

	            + "<br><br>"

	            + "<p>Thank you for choosing VogueStreet.</p>"

	            + "<p><b>Team VogueStreet</b></p>"

	            + "</td>"

	            + "</tr>"

	            + "</table>"

	            + "</body>"

	            + "</html>";

	    userHelper.setText(userHtml, true);

	    mailSender.send(userMessage);

	    // ==========================
	    // Email to Admin
	    // ==========================

	    MimeMessage adminMessage = mailSender.createMimeMessage();

	    MimeMessageHelper adminHelper =
	            new MimeMessageHelper(adminMessage, true);

	    adminHelper.setTo("sahildhane45@gmail.com"); // Change if needed

	    adminHelper.setSubject("🆕 New User Registration");

	    String adminHtml =

	            "<html>"

	            + "<body style='font-family:Arial;'>"

	            + "<h2>New User Registered</h2>"

	            + "<table border='1' cellpadding='10' cellspacing='0'>"

	            + "<tr><td><b>Name</b></td><td>" + r.getFullName() + "</td></tr>"

	            + "<tr><td><b>Email</b></td><td>" + r.getEmail() + "</td></tr>"

	            + "<tr><td><b>Mobile</b></td><td>" + r.getMobile() + "</td></tr>"

	            + "<tr><td><b>Address</b></td><td>" + r.getAddress() + "</td></tr>"

	            + "</table>"

	            + "<br>"

	            + "<h3>VogueStreet Admin Panel</h3>"

	            + "</body>"

	            + "</html>";

	    adminHelper.setText(adminHtml, true);

	    mailSender.send(adminMessage);

	    return "redirect:login";
	}
	
	@RequestMapping("/404")
	public String error() {
		return "404";
	}
	
	@RequestMapping("/access-denied")
	public String access_denied() {
		return "access-denied";
	}
	
	@RequestMapping("/admin-analytics")
	public String adminAnalytics(HttpServletRequest request) {

	    List<Order> orderList = (List<Order>) orderDao.findAll();

	    List<Product> productList = (List<Product>) productDao.findAll();

	    List<Register> userList = (List<Register>) rd.findAll();

	    double totalRevenue = 0;

	    int totalOrders = orderList.size();

	    int totalProducts = productList.size();

	    int totalUsers = userList.size();

	    int processing = 0;
	    int shipped = 0;
	    int delivered = 0;
	    int cancelled = 0;

	    for(Order order : orderList){

	        totalRevenue += order.getTotal();

	        if("Processing".equalsIgnoreCase(order.getStatus())){

	            processing++;

	        }
	        else if("Shipped".equalsIgnoreCase(order.getStatus())){

	            shipped++;

	        }
	        else if("Delivered".equalsIgnoreCase(order.getStatus())){

	            delivered++;

	        }
	        else if("Cancelled".equalsIgnoreCase(order.getStatus())){

	            cancelled++;

	        }
	    }

	    double averageOrderValue = 0;

	    if(totalOrders > 0){

	        averageOrderValue = totalRevenue / totalOrders;

	    }

	    request.setAttribute("totalRevenue", String.format("%,.2f", totalRevenue));

	    request.setAttribute("totalOrders", totalOrders);

	    request.setAttribute("averageOrderValue",
	            String.format("%,.2f", averageOrderValue));

	    request.setAttribute("totalProducts", totalProducts);

	    request.setAttribute("totalUsers", totalUsers);

	    request.setAttribute("processing", processing);

	    request.setAttribute("shipped", shipped);

	    request.setAttribute("delivered", delivered);

	    request.setAttribute("cancelled", cancelled);

	    return "admin-analytics";
	}
	
	@Autowired
	CategoryDao categoryDao;
	
	@RequestMapping("/add-category")
	public String addCategory() {

	    return "add-category";

	}
	
	@PostMapping("/save-category")
	public String save_Category(Category category) {

	    categoryDao.save(category);

	    return "redirect:admin-categories";

	}
	
	@RequestMapping("/admin-categories")
	public String adminCategories(HttpServletRequest request){

	    List<Category> categoryList =
	            (List<Category>) categoryDao.findAll();

	    request.setAttribute("categoryList", categoryList);

	    return "admin-categories";
	}
	
	@RequestMapping("/save-category")
	public String saveCategory(Category category){

	    categoryDao.save(category);

	    return "redirect:admin-categories";
	}
	
	@RequestMapping("/edit-category")
	public String editCategory(Integer id,
	                           HttpServletRequest request){

	    Category category =
	            categoryDao.findById(id).orElse(null);

	    request.setAttribute("category", category);

	    return "edit-category";
	}
	
	@PostMapping("/update-category")
	public String updateCategory(Category category){

	    categoryDao.save(category);

	    return "redirect:admin-categories";
	}
	
	@RequestMapping("/delete-category")
	public String deleteCategory(Integer id){

	    categoryDao.deleteById(id);

	    return "redirect:admin-categories";
	}
	
	@RequestMapping("/admin-contacts")
	public String adminContacts(HttpServletRequest request) {

	    List<Contact> contactList = (List<Contact>) cd.findAll();

	    request.setAttribute("contactList", contactList);

	    return "admin-contacts";
	}
	
	@RequestMapping("/delete-contact")
	public String deleteContact(Integer id){

	    cd.deleteById(id);

	    return "redirect:admin-contacts";
	}
	
	@RequestMapping("/resolve-contact")
	public String resolveContact(Integer id) {

	    Contact contact = cd.findById(id).orElse(null);

	    if(contact != null){

	        contact.setStatus("Resolved");

	        cd.save(contact);
	    }

	    return "redirect:admin-contacts";
	}
	
	@RequestMapping("/reply-contact")
	public String replyContact(Integer id,
	                           HttpServletRequest request){

	    Contact contact = cd.findById(id).orElse(null);

	    request.setAttribute("contact", contact);

	    return "reply-contact";
	}
	
	@Autowired
	private JavaMailSender mailSender;
	
	@PostMapping("/send-reply")
	public String sendReply(Integer id,
	                        String reply) throws Exception {

	    Contact contact = cd.findById(id).orElse(null);

	    if(contact != null){

	        contact.setReply(reply);
	        contact.setStatus("Resolved");

	        cd.save(contact);

	        MimeMessage message = mailSender.createMimeMessage();

	        MimeMessageHelper helper =
	                new MimeMessageHelper(message, true);

	        helper.setTo(contact.getEmail());

	        helper.setSubject("VogueStreet Support Response");

	        String html =

	        "<!DOCTYPE html>" +

	        "<html>" +

	        "<body style='margin:0;background:#f5f5f5;font-family:Arial,sans-serif;'>" +

	        "<table width='100%' cellpadding='0' cellspacing='0'>" +

	        "<tr>" +

	        "<td align='center'>" +

	        "<table width='650' style='background:#ffffff;border-radius:12px;overflow:hidden;margin-top:30px;'>"+

	        "<tr>" +

	        "<td style='background:#111111;padding:25px;text-align:center;'>" +

	        "<h1 style='color:#b8915c;margin:0;'>VogueStreet</h1>" +

	        "<p style='color:white;margin:8px 0 0;'>Premium Fashion Store</p>" +

	        "</td>" +

	        "</tr>" +

	        "<tr>" +

	        "<td style='padding:40px;'>" +

	        "<h2 style='color:#111;'>Hello " + contact.getFullName() + ",</h2>" +

	        "<p style='font-size:16px;color:#555;'>"

	        + "Thank you for contacting <b>VogueStreet</b>. "

	        + "Our support team has reviewed your request."

	        + "</p>" +

	        "<div style='background:#f7f7f7;border-left:5px solid #b8915c;padding:20px;margin:30px 0;'>"

	        +

	        reply.replace("\n","<br>")

	        +

	        "</div>" +

	        "<p style='font-size:15px;color:#555;'>"

	        +

	        "If you have any further questions, simply reply to this email."

	        +

	        "</p>" +

	        "<br>" +

	        "<p>Regards,<br><b>Customer Support Team</b><br>VogueStreet</p>" +

	        "</td>" +

	        "</tr>" +

	        "<tr>" +

	        "<td style='background:#111111;color:#bbbbbb;text-align:center;padding:20px;'>"

	        +

	        "<p style='margin:0;'>"

	        +

	        "📍 Mumbai, India"

	        +

	        "<br>"

	        +

	        "📞 +91 9876543210"

	        +

	        "<br>"

	        +

	        "✉ support@voguestreet.com"

	        +

	        "</p>" +

	        "<br>" +

	        "<small>© 2026 VogueStreet. All Rights Reserved.</small>" +

	        "</td>" +

	        "</tr>" +

	        "</table>" +

	        "</td>" +

	        "</tr>" +

	        "</table>" +

	        "</body>" +

	        "</html>";

	        helper.setText(html, true);

	        mailSender.send(message);
	    }

	    return "redirect:admin-contacts";
	}
	
	
	
	@RequestMapping("/admin-dashboard")
	public String adminDashboard(HttpSession session,HttpServletRequest request) {
		
		if(session.getAttribute("admin") == null){
	        return "redirect:/login";
	    }

	    // Dashboard Counts
	    long totalUsers = rd.count();

	    long totalProducts = productDao.count();

	    long totalOrders = orderDao.count();

	    long totalCategories = categoryDao.count();

	    long totalContacts = cd.count();

	    // Revenue
	 // Revenue
	    double totalRevenue = 0;

	    List<Order> orderList = (List<Order>) orderDao.findAll();

	    for (Order order : orderList) {

	        totalRevenue += order.getTotal();
	    }

	    // Format Revenue
	    DecimalFormat df = new DecimalFormat("#,##0.00");

	    String formattedRevenue = df.format(totalRevenue);
	    // Order Status Counts
	    long processingOrders = 0;
	    long shippedOrders = 0;
	    long deliveredOrders = 0;
	    long cancelledOrders = 0;

	    for (Order order : orderList) {

	        if ("Processing".equalsIgnoreCase(order.getStatus())) {

	            processingOrders++;

	        } else if ("Shipped".equalsIgnoreCase(order.getStatus())) {

	            shippedOrders++;

	        } else if ("Delivered".equalsIgnoreCase(order.getStatus())) {

	            deliveredOrders++;

	        } else if ("Cancelled".equalsIgnoreCase(order.getStatus())) {

	            cancelledOrders++;
	        }
	    }

	    // Contact Status Counts
	    long resolvedContacts = cd.countByStatus("Resolved");

	    long pendingContacts = totalContacts - resolvedContacts;

	    // Send Data to JSP
	    request.setAttribute("totalUsers", totalUsers);

	    request.setAttribute("totalProducts", totalProducts);

	    request.setAttribute("totalOrders", totalOrders);

	    request.setAttribute("totalCategories", totalCategories);

	    request.setAttribute("totalContacts", totalContacts);

	    request.setAttribute("totalRevenue", formattedRevenue);

	    request.setAttribute("processingOrders", processingOrders);

	    request.setAttribute("shippedOrders", shippedOrders);

	    request.setAttribute("deliveredOrders", deliveredOrders);

	    request.setAttribute("cancelledOrders", cancelledOrders);

	    request.setAttribute("resolvedContacts", resolvedContacts);

	    request.setAttribute("pendingContacts", pendingContacts);

	    return "admin-dashboard";
	}
	
	@RequestMapping("/admin-orders")
	public String adminOrders(HttpServletRequest request){

	    List<Order> orderList =
	            (List<Order>) orderDao.findAll();

	    request.setAttribute("orderList", orderList);

	    return "admin-orders";
	}
	
	@RequestMapping("/update-order-status")
	public String updateOrderStatus(Integer id,
	                                String status){

	    Order order =
	            orderDao.findById(id).orElse(null);

	    if(order != null){

	        order.setStatus(status);

	        orderDao.save(order);
	    }

	    return "redirect:admin-orders";
	}
	
	@RequestMapping("/view-order")
	public String viewOrder(Integer id,
	                        HttpServletRequest request) {

	    Order order = orderDao.findById(id).orElse(null);

	    List<OrderItem> itemList =
	            orderItemDao.findByOrderId(id);

	    List<Product> productList = new ArrayList<>();

	    for(OrderItem item : itemList){

	        Product product =
	                productDao.findById(item.getProductId()).orElse(null);

	        productList.add(product);
	    }

	    request.setAttribute("order", order);
	    request.setAttribute("itemList", itemList);
	    request.setAttribute("productList", productList);

	    return "view-order";
	}
	
	@PostMapping("/update-product")
	public String updateProduct(Product product,
	                            @RequestParam("imageFile") MultipartFile imageFile) throws IOException {

	    Product old = productDao.findById(product.getId()).orElse(null);

	    if (old != null) {

	        if (!imageFile.isEmpty()) {

	            Map uploadResult = cloudinary.uploader().upload(
	                    imageFile.getBytes(),
	                    ObjectUtils.asMap(
	                            "folder", "voguestreet/products"));

	            String imageUrl = uploadResult.get("secure_url").toString();

	            product.setImage(imageUrl);

	        } else {

	            product.setImage(old.getImage());

	        }

	        productDao.save(product);
	    }

	    return "redirect:admin-products";
	}
	
	@RequestMapping("/delete-product")
	public String deleteProduct(Integer id) {

	    productDao.deleteById(id);

	    return "redirect:admin-products";
	}
	
	@RequestMapping("/admin-products")
	public String adminProducts(HttpServletRequest request) {

	    List<Product> productList = (List<Product>) productDao.findAll();

	    request.setAttribute("productList", productList);

	    return "admin-products";
	}
	
	@RequestMapping("/edit-product")
	public String editProduct(Integer id,
	                          HttpServletRequest request) {

	    Product product = productDao.findById(id).orElse(null);

	    request.setAttribute("product", product);

	    return "edit-product";
	}
	
	@RequestMapping("/add-product")
	public String add_product() {
		return "add-product";
	}
	
	@Autowired
    ProductDao productDao;

    @Autowired
    Cloudinary cloudinary;

    @RequestMapping("/saveproduct")
    public String saveproduct(Product product,
                              MultipartFile imageFile) throws IOException {

        if (!imageFile.isEmpty()) {

            Map uploadResult = cloudinary.uploader().upload(
                    imageFile.getBytes(),
                    ObjectUtils.asMap(
                            "folder", "voguestreet/products"
                    ));

            String imageUrl = uploadResult.get("secure_url").toString();

            product.setImage(imageUrl);
        }

        productDao.save(product);

        return "redirect:admin-products";
    }
	
	@RequestMapping("/admin-sellers")
	public String admin_sellers() {
		return "admin-sellers";
	}
	
	@RequestMapping("/delete-user")
	public String deleteUser(Integer id) {

	    rd.deleteById(id);

	    return "redirect:admin-users";
	}
	
	@RequestMapping("/update-user")
	public String updateUser(Register user) {

	    rd.save(user);

	    return "redirect:admin-users";
	}
	
	@RequestMapping("/edit-user")
	public String editUser(Integer id,
	                       HttpServletRequest request) {

	    Register user = rd.findById(id).orElse(null);

	    request.setAttribute("user", user);

	    return "edit-user";
	}
	
	@RequestMapping("/admin-users")
	public String adminUsers(HttpServletRequest request) {

	    List<Register> users = (List<Register>) rd.findAll();

	    request.setAttribute("users", users);

	    return "admin-users";
	}
	
	@RequestMapping("/faq")
	public String faq() {
		return "faq";
	}
	
	@RequestMapping("/forgot-password")
	public String forgot_password() {
		return "forgot-password";
	}
	
	
	
	@Autowired
	AdminDao ad;
	@RequestMapping("/loginuser")
	public String loginuser(String email,
	                        String password,
	                        HttpSession session) throws Exception {

	    // Admin Login
	    Admin admin = ad.findByEmailAndPassword(email, password);

	    if (admin != null) {

	        session.setAttribute("admin", admin);

	        return "redirect:/admin-dashboard";
	    }
	    // User Login
	    Register user = rd.findByEmailAndPassword(email, password);

	    if (user != null) {

	        session.setAttribute("user", user);

	        // ==========================
	        // Login Email to User
	        // ==========================

	        MimeMessage message = mailSender.createMimeMessage();

	        MimeMessageHelper helper =
	                new MimeMessageHelper(message, true);

	        helper.setTo(user.getEmail());

	        helper.setSubject("Successful Login - VogueStreet");

	        String html =

	        "<html>"

	        + "<body style='background:#f5f5f5;font-family:Arial;padding:30px;'>"

	        + "<table style='max-width:650px;background:#fff;margin:auto;border-radius:10px;'>"

	        + "<tr>"

	        + "<td style='background:#111;padding:25px;text-align:center;'>"

	        + "<h1 style='color:#b8915c;'>VogueStreet</h1>"

	        + "<p style='color:white;'>Premium Fashion Store</p>"

	        + "</td>"

	        + "</tr>"

	        + "<tr>"

	        + "<td style='padding:35px;'>"

	        + "<h2>Hello " + user.getFullName() + " 👋</h2>"

	        + "<p>Your account has been <b>successfully logged in</b>.</p>"

	        + "<p><b>Login Time:</b> "
	        + java.time.LocalDateTime.now()
	        + "</p>"

	        + "<p>If this login was performed by you, no action is required.</p>"

	        + "<p>If you did <b>not</b> log in, please change your password immediately and contact our support team.</p>"

	        + "<br>"

	        + "<a href='http://localhost:8080/profile' "
	        + "style='background:#b8915c;color:white;padding:12px 25px;text-decoration:none;border-radius:5px;'>"

	        + "View Profile"

	        + "</a>"

	        + "<br><br>"

	        + "<p>Thank you for choosing VogueStreet.</p>"

	        + "<p><b>Team VogueStreet</b></p>"

	        + "</td>"

	        + "</tr>"

	        + "</table>"

	        + "</body>"

	        + "</html>";

	        helper.setText(html, true);

	        mailSender.send(message);

	        return "redirect:/index";
	    }

	    return "login";
	}
	
	@RequestMapping("/logout")
	public String logout(HttpSession session) {

	    session.invalidate();

	    return "redirect:/login";
	}
	
	@RequestMapping("/login")
	public String login() {
		return "login";
	}
	
	
	@RequestMapping("/forgotpassword")
	public String forgotpassword(String email,
	                             HttpSession session) throws Exception {

	    Register user = rd.findByEmail(email);

	    if(user == null){

	        session.setAttribute("msg","Email not found.");

	        return "redirect:/forgot-password";
	    }

	    int otp = 100000 + new Random().nextInt(900000);

	    session.setAttribute("otp", otp);

	    session.setAttribute("resetEmail", email);

	    MimeMessage message = mailSender.createMimeMessage();

	    MimeMessageHelper helper =
	            new MimeMessageHelper(message,true);

	    helper.setTo(email);

	    helper.setSubject("VogueStreet Password Reset OTP");

	    String html =

	    "<h2>Hello "
	    + user.getFullName()
	    + "</h2>"

	    + "<p>Your OTP is</p>"

	    + "<h1 style='color:#b8915c;'>"

	    + otp

	    + "</h1>"

	    + "<p>This OTP is valid for 10 minutes.</p>"

	    + "<br>"

	    + "<b>Team VogueStreet</b>";

	    helper.setText(html,true);

	    mailSender.send(message);

	    return "verify-otp";
	}
	
	@RequestMapping("/verify-otp")
	public String verifyOtp(@RequestParam String d1,
	                        @RequestParam String d2,
	                        @RequestParam String d3,
	                        @RequestParam String d4,
	                        @RequestParam String d5,
	                        @RequestParam String d6,
	                        HttpSession session,
	                        HttpServletRequest request) {

	    String enteredOtp = d1+d2+d3+d4+d5+d6;

	    Integer savedOtp = (Integer) session.getAttribute("otp");

	    if(savedOtp == null){
	        request.setAttribute("error","OTP Expired.");
	        return "verify-otp";
	    }

	    if(enteredOtp.equals(String.valueOf(savedOtp))){

	        session.setAttribute("otpVerified", true);

	        return "redirect:reset-password";
	    }

	    request.setAttribute("error","Invalid OTP.");

	    return "verify-otp";
	}
	
	@RequestMapping("/resend-otp")
	public String resendOtp(HttpSession session) throws Exception {

	    String email = (String)session.getAttribute("resetEmail");

	    int otp = 100000 + new Random().nextInt(900000);

	    session.setAttribute("otp", otp);

	    MimeMessage message = mailSender.createMimeMessage();

	    MimeMessageHelper helper =
	            new MimeMessageHelper(message,true);

	    helper.setTo(email);

	    helper.setSubject("New OTP - VogueStreet");

	    helper.setText(
	            "<h2>Your New OTP is : <b>"+otp+"</b></h2>",
	            true);

	    mailSender.send(message);

	    return "redirect:verify-otp";
	}
	
	@RequestMapping("/reset-password")
	public String reset_password(){
		return "reset-password";
	}
	
	@RequestMapping("/update-password")
	public String updatePassword(String password,
	                             String confirmPassword,
	                             HttpSession session) {

	    if (!password.equals(confirmPassword)) {
	        return "reset-password";
	    }

	    String email = (String) session.getAttribute("resetEmail");

	    Register user = rd.findByEmail(email);

	    user.setPassword(password);

	    rd.save(user);

	    session.removeAttribute("otp");
	    session.removeAttribute("resetEmail");
	    session.removeAttribute("otpVerified");

	    return "redirect:/login";
	}
	
	@RequestMapping("/my-orders")
	public String myOrder(HttpSession session,
	                      HttpServletRequest request) {

	    Register user = (Register) session.getAttribute("user");

	    if (user == null) {
	        return "redirect:login";
	    }

	    List<Order> orderList = orderDao.findByUserId(user.getId());

	    List<OrderItem> orderItemList = new ArrayList<>();
	    List<Product> productList = new ArrayList<>();

	    for (Order order : orderList) {

	        List<OrderItem> items = orderItemDao.findByOrderId(order.getId());

	        for (OrderItem item : items) {

	            orderItemList.add(item);

	            Product product = productDao.findById(item.getProductId()).orElse(null);

	            if (product != null) {
	                productList.add(product);
	            }
	        }
	    }

	    request.setAttribute("orderList", orderList);
	    request.setAttribute("orderItemList", orderItemList);
	    request.setAttribute("productList", productList);

	    return "my-order";
	}	
	@RequestMapping("/order-details")
	public String order_details() {
		return "order-details";
	}
	
	@RequestMapping("/ordersuccess")
	public String order_success() {
		return "ordersuccess";
	}
	
	@RequestMapping("/privacy-policy")
	public String privacy_policy() {
		return "privacy-policy";
	}
	
	@RequestMapping("/product-details")
	public String productDetails(@RequestParam("id") Integer id,
	                             HttpServletRequest request) {

	    Product product = productDao.findById(id).orElse(null);

	    request.setAttribute("product", product);

	    return "product-details";
	}
	
	

	
	
	@RequestMapping("/profile")
	public String profile() {
		return "profile";
	}
	
	@RequestMapping("/updateprofile")
	public String updateprofile(Register r, HttpSession session) {

	    Register user = rd.findById(r.getId()).orElse(null);

	    if(user != null){
	        user.setFullName(r.getFullName());
	        user.setEmail(r.getEmail());
	        user.setMobile(r.getMobile());
	        user.setAddress(r.getAddress());

	        rd.save(user);

	        session.setAttribute("user", user);
	    }

	    return "redirect:profile";
	}
	
	@RequestMapping("/seller-add-product")
	public String seller_add_product() {
		return "seller-add-product";
	}
	
	@RequestMapping("/seller-dashboard")
	public String seller_dashboard() {
		return "seller-dashboard";
	}
	
	@RequestMapping("/seller-earnings")
	public String seller_earnings() {
		return "seller-earnings";
	}
	
	@RequestMapping("/seller-edit-product")
	public String seller_edit_product() {
		return "seller-edit-product";
	}
	
	@RequestMapping("/seller-inventory")
	public String seller_inventory() {
		return "seller-inventory";
	}
	
	@RequestMapping("/seller-orders")
	public String seller_orders() {
		return "seller-orders";
	}
	
	@RequestMapping("/seller-products")
	public String seller_products() {
		return "seller-products";
	}
	
	@RequestMapping("/terms")
	public String terms() {
		return "terms";
	}
	
	@Autowired
	WishlistDao wishlistDao;
	
	@RequestMapping("/wishlist")
	public String wishlist(HttpSession session,
	                       HttpServletRequest request){

	    Register user = (Register)session.getAttribute("user");

	    if(user==null){
	        return "redirect:login";
	    }

	    List<Wishlist> wishlistList =
	            wishlistDao.findByUserId(user.getId());

	    List<Product> productList = new ArrayList<>();

	    for(Wishlist w : wishlistList){

	        Product p = productDao.findById(w.getProductId()).orElse(null);

	        if(p != null){
	            productList.add(p);
	        }
	    }

	    request.setAttribute("wishlistList", wishlistList);
	    request.setAttribute("productList", productList);

	    return "wishlist";
	}
	
	@RequestMapping("/addtowishlist")
	public String addtowishlist(Integer id,
	                            HttpSession session){

	    Register user=(Register)session.getAttribute("user");

	    if(user==null){
	        return "redirect:login";
	    }

	    Wishlist wishlist=
	            wishlistDao.findByUserIdAndProductId(user.getId(), id);

	    if(wishlist==null){

	        wishlist=new Wishlist();

	        wishlist.setUserId(user.getId());
	        wishlist.setProductId(id);

	        wishlistDao.save(wishlist);
	    }

	    return "redirect:wishlist";
	}
	
	@RequestMapping("/removewishlist")
	public String removewishlist(Integer id){

	    wishlistDao.deleteById(id);

	    return "redirect:wishlist";
	}
	
	
	


}
