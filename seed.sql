DO $$
DECLARE
  v_product_id UUID;
  v_name       TEXT;
  v_price      NUMERIC;
  v_products   TEXT[] := ARRAY[
    'Café mocha:2500',
    'Café con leche:3000',
    'Capuchino:4000',
    'Latte:4500',
    'Tinto:1500',
    'Aromática:2000',
    'Chocolate caliente:3500',
    'Jugo de naranja:3000',
    'Jugo de mora:3200',
    'Agua:1500',
    'Gaseosa:2500',
    'Croissant:3500',
    'Empanada:2000',
    'Pandebono:1500',
    'Almojábana:1500',
    'Arepa con queso:3000',
    'Sandwich:6000',
    'Ensalada de frutas:4000',
    'Torta de chocolate:5000',
    'Brownie:3500'
  ];
  v_item TEXT;
BEGIN
  FOREACH v_item IN ARRAY v_products LOOP
    v_name  := split_part(v_item, ':', 1);
    v_price := split_part(v_item, ':', 2)::NUMERIC;

    INSERT INTO products (user_id, name, price)
    VALUES ('573216487164', v_name, v_price)
    RETURNING id INTO v_product_id;

    INSERT INTO price_history (product_id, price)
    VALUES (v_product_id, v_price);

    INSERT INTO inventory_history (product_id, type, quantity, unit_price, created_at) VALUES
      (v_product_id, 'ADD',  (80  + (random() * 60)::int),  NULL,    NOW() - INTERVAL '30 days'),
      (v_product_id, 'ADD',  (40  + (random() * 40)::int),  NULL,    NOW() - INTERVAL '22 days'),
      (v_product_id, 'SELL', (10  + (random() * 20)::int),  v_price, NOW() - INTERVAL '20 days'),
      (v_product_id, 'SELL', (5   + (random() * 15)::int),  v_price, NOW() - INTERVAL '17 days'),
      (v_product_id, 'ADD',  (60  + (random() * 50)::int),  NULL,    NOW() - INTERVAL '14 days'),
      (v_product_id, 'SELL', (15  + (random() * 25)::int),  v_price, NOW() - INTERVAL '10 days'),
      (v_product_id, 'SELL', (8   + (random() * 12)::int),  v_price, NOW() - INTERVAL '7 days'),
      (v_product_id, 'ADD',  (30  + (random() * 30)::int),  NULL,    NOW() - INTERVAL '4 days'),
      (v_product_id, 'SELL', (10  + (random() * 15)::int),  v_price, NOW() - INTERVAL '2 days'),
      (v_product_id, 'SELL', (5   + (random() * 10)::int),  v_price, NOW() - INTERVAL '1 day');
  END LOOP;
END $$;
