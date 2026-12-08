import {
  boolean,
  integer,
  jsonb,
  pgTable,
  text,
  timestamp,
} from "drizzle-orm/pg-core";

export const appConfig = pgTable("app_config", {
  id: integer("id").primaryKey().default(1),
  data: jsonb("data").notNull().default({}),
});

export const licenses = pgTable("licenses", {
  id: text("id").primaryKey(),
  licenseKey: text("license_key").notNull().unique(),
  fullName: text("full_name").notNull().default(""),
  phone: text("phone").notNull().default(""),
  email: text("email").notNull().default(""),
  amount: text("amount").notNull().default(""),
  status: text("status").notNull().default("pending"),
  durationLabel: text("duration_label").notNull().default("1 Month"),
  expiresAt: timestamp("expires_at", { withTimezone: true }),
  lifetime: boolean("lifetime").notNull().default(false),
  maxDevices: integer("max_devices").notNull().default(1),
  licenseDevices: jsonb("license_devices").notNull().default([]),
  createdAt: timestamp("created_at", { withTimezone: true }).notNull().defaultNow(),
  updatedAt: timestamp("updated_at", { withTimezone: true }).notNull().defaultNow(),
});

export const signals = pgTable("signals", {
  id: text("id").primaryKey(),
  pair: text("pair").notNull(),
  market: text("market"),
  timer: text("timer"),
  mode: text("mode"),
  direction: text("direction").notNull(),
  entry: text("entry"),
  expiry: text("expiry"),
  accuracy: text("accuracy"),
  strength: text("strength"),
  createdAt: timestamp("created_at", { withTimezone: true }).notNull().defaultNow(),
});
