--
-- PostgreSQL database dump
--

\restrict DH5BCvYJHAhySGvngdpFDAT8mzwJZlK0jcMVwoluN3OcYMsCTsRwpVjn4aJyIfa

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-16 20:56:16

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 221 (class 1259 OID 57508)
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    categoryid integer NOT NULL,
    categoryname character varying(50) NOT NULL,
    description character varying(200)
);


ALTER TABLE public.category OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 57488)
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    customerid integer NOT NULL,
    customername character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    phone character varying(20),
    address character varying(200)
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 57517)
-- Name: food; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food (
    foodid integer NOT NULL,
    vendorid integer NOT NULL,
    categoryid integer NOT NULL,
    foodname character varying(100) NOT NULL,
    description character varying(200),
    originalprice numeric(12,2) NOT NULL,
    discountprice numeric(12,2) NOT NULL,
    stock integer NOT NULL,
    expirydate timestamp without time zone NOT NULL,
    status character varying(20) NOT NULL,
    CONSTRAINT check_food_price CHECK ((originalprice >= discountprice)),
    CONSTRAINT check_food_stock CHECK ((stock >= 0))
);


ALTER TABLE public.food OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 57559)
-- Name: orderdetail; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orderdetail (
    orderdetailid integer NOT NULL,
    orderid integer NOT NULL,
    foodid integer NOT NULL,
    quantity integer NOT NULL,
    subtotal numeric(12,2) NOT NULL,
    CONSTRAINT check_orderdetail_quantity CHECK ((quantity > 0)),
    CONSTRAINT check_orderdetail_subtotal CHECK ((subtotal >= (0)::numeric))
);


ALTER TABLE public.orderdetail OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 57543)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    orderid integer NOT NULL,
    customerid integer NOT NULL,
    orderdate timestamp without time zone NOT NULL,
    totalamount numeric(12,2) NOT NULL,
    status character varying(20) NOT NULL,
    pickuptime timestamp without time zone,
    CONSTRAINT check_order_total CHECK ((totalamount >= (0)::numeric))
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 57581)
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    paymentid integer NOT NULL,
    orderid integer NOT NULL,
    paymentdate timestamp without time zone NOT NULL,
    paymentmethod character varying(30) NOT NULL,
    amount numeric(12,2) NOT NULL,
    paymentstatus character varying(20) NOT NULL,
    CONSTRAINT check_payment_amount CHECK ((amount >= (0)::numeric))
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 57498)
-- Name: vendor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vendor (
    vendorid integer NOT NULL,
    vendorname character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    phone character varying(20),
    address character varying(200)
);


ALTER TABLE public.vendor OWNER TO postgres;

--
-- TOC entry 5062 (class 0 OID 57508)
-- Dependencies: 221
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.category (categoryid, categoryname, description) FROM stdin;
1	Main Course	Makanan utama
2	Snack	Makanan ringan
3	Dessert	Makanan penutup
\.


--
-- TOC entry 5060 (class 0 OID 57488)
-- Dependencies: 219
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (customerid, customername, email, phone, address) FROM stdin;
1	Andi Wijaya	andi@gmail.com	081234567801	Malang
2	Budi Santoso	budi@gmail.com	081234567802	Surabaya
3	Citra Lestari	citra@gmail.com	081234567803	Malang
\.


--
-- TOC entry 5063 (class 0 OID 57517)
-- Dependencies: 222
-- Data for Name: food; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.food (foodid, vendorid, categoryid, foodname, description, originalprice, discountprice, stock, expirydate, status) FROM stdin;
1	1	1	Chicken Rice Bowl	Nasi ayam surplus	30000.00	18000.00	10	2026-10-10 20:00:00	Available
2	2	2	Sandwich	Sandwich surplus	20000.00	10000.00	8	2026-10-10 19:00:00	Available
3	3	3	Chocolate Cake	Potongan kue coklat	25000.00	15000.00	5	2026-10-11 18:00:00	Available
\.


--
-- TOC entry 5065 (class 0 OID 57559)
-- Dependencies: 224
-- Data for Name: orderdetail; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orderdetail (orderdetailid, orderid, foodid, quantity, subtotal) FROM stdin;
1	1	1	2	36000.00
2	2	2	2	20000.00
3	3	3	2	30000.00
\.


--
-- TOC entry 5064 (class 0 OID 57543)
-- Dependencies: 223
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (orderid, customerid, orderdate, totalamount, status, pickuptime) FROM stdin;
1	1	2026-10-07 10:00:00	36000.00	Paid	2026-10-07 18:00:00
2	2	2026-10-07 11:00:00	20000.00	Paid	2026-10-07 19:00:00
3	3	2026-10-07 12:00:00	30000.00	Ready	2026-10-07 20:00:00
\.


--
-- TOC entry 5066 (class 0 OID 57581)
-- Dependencies: 225
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (paymentid, orderid, paymentdate, paymentmethod, amount, paymentstatus) FROM stdin;
1	1	2026-10-07 10:05:00	QRIS	36000.00	Paid
2	2	2026-10-07 11:05:00	E-Wallet	20000.00	Paid
3	3	2026-10-07 12:05:00	Bank Transfer	30000.00	Paid
\.


--
-- TOC entry 5061 (class 0 OID 57498)
-- Dependencies: 220
-- Data for Name: vendor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vendor (vendorid, vendorname, email, phone, address) FROM stdin;
1	Fresh Bowl Cafe	freshbowl@gmail.com	081111111111	Malang
2	Green Kitchen	greenkitchen@gmail.com	082222222222	Malang
3	Daily Bites	dailybites@gmail.com	083333333333	Surabaya
\.


--
-- TOC entry 4894 (class 2606 OID 57516)
-- Name: category category_categoryname_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_categoryname_key UNIQUE (categoryname);


--
-- TOC entry 4896 (class 2606 OID 57514)
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (categoryid);


--
-- TOC entry 4886 (class 2606 OID 57497)
-- Name: customer customer_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_email_key UNIQUE (email);


--
-- TOC entry 4888 (class 2606 OID 57495)
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (customerid);


--
-- TOC entry 4898 (class 2606 OID 57532)
-- Name: food food_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food
    ADD CONSTRAINT food_pkey PRIMARY KEY (foodid);


--
-- TOC entry 4902 (class 2606 OID 57570)
-- Name: orderdetail orderdetail_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderdetail
    ADD CONSTRAINT orderdetail_pkey PRIMARY KEY (orderdetailid);


--
-- TOC entry 4900 (class 2606 OID 57553)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (orderid);


--
-- TOC entry 4904 (class 2606 OID 57594)
-- Name: payment payment_orderid_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_orderid_key UNIQUE (orderid);


--
-- TOC entry 4906 (class 2606 OID 57592)
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (paymentid);


--
-- TOC entry 4890 (class 2606 OID 57507)
-- Name: vendor vendor_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor
    ADD CONSTRAINT vendor_email_key UNIQUE (email);


--
-- TOC entry 4892 (class 2606 OID 57505)
-- Name: vendor vendor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor
    ADD CONSTRAINT vendor_pkey PRIMARY KEY (vendorid);


--
-- TOC entry 4907 (class 2606 OID 57538)
-- Name: food fk_food_category; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food
    ADD CONSTRAINT fk_food_category FOREIGN KEY (categoryid) REFERENCES public.category(categoryid);


--
-- TOC entry 4908 (class 2606 OID 57533)
-- Name: food fk_food_vendor; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food
    ADD CONSTRAINT fk_food_vendor FOREIGN KEY (vendorid) REFERENCES public.vendor(vendorid);


--
-- TOC entry 4910 (class 2606 OID 57576)
-- Name: orderdetail fk_orderdetail_food; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderdetail
    ADD CONSTRAINT fk_orderdetail_food FOREIGN KEY (foodid) REFERENCES public.food(foodid);


--
-- TOC entry 4911 (class 2606 OID 57571)
-- Name: orderdetail fk_orderdetail_order; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderdetail
    ADD CONSTRAINT fk_orderdetail_order FOREIGN KEY (orderid) REFERENCES public.orders(orderid);


--
-- TOC entry 4909 (class 2606 OID 57554)
-- Name: orders fk_orders_customer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customerid) REFERENCES public.customer(customerid);


--
-- TOC entry 4912 (class 2606 OID 57595)
-- Name: payment fk_payment_order; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT fk_payment_order FOREIGN KEY (orderid) REFERENCES public.orders(orderid);


-- Completed on 2026-12-16 20:56:16

--
-- PostgreSQL database dump complete
--

\unrestrict DH5BCvYJHAhySGvngdpFDAT8mzwJZlK0jcMVwoluN3OcYMsCTsRwpVjn4aJyIfa

