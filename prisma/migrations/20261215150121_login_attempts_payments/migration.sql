-- CreateTable "login_attempts"
CREATE TABLE IF NOT EXISTS "login_attempts" (
    "user_id" TEXT NOT NULL,
    "count" INTEGER NOT NULL DEFAULT 0,
    "lockout_until" TIMESTAMP(3),

    CONSTRAINT "login_attempt_user_fk" PRIMARY KEY ("user_id"),
    CONSTRAINT "login_attempt_user_fk" FOREIGN KEY ("user_id") REFERENCES "users" ("id") ON DELETE CASCADE
);

-- CreateTable "payments"
CREATE TABLE IF NOT EXISTS "payments" (
    "id" TEXT NOT NULL,
    "checkout_id" TEXT NOT NULL,
    "invoice_id" TEXT,
    "order_id" INTEGER NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'PENDING',
    "amount" INTEGER NOT NULL,
    "transaction_ref" TEXT,
    "phone_number" TEXT NOT NULL,
    "provider" TEXT,
    "failure_reason" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "payments_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "payments_checkout_id_key" ON "payments"("checkout_id");

-- CreateIndex
CREATE UNIQUE INDEX "payments_invoice_id_key" ON "payments"("invoice_id");

-- CreateIndex
CREATE INDEX "payment_order_idx" ON "payments"("order_id");
