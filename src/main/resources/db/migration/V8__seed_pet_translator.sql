-- S1: seed PetTranslator (猫狗心声翻译官) app + membership plans.
-- Idempotent inserts: skip if app_code / plan already exists. Never touches other apps' rows.

INSERT INTO apps (app_code, app_name, platform, package_name, status)
SELECT 'pet_translator', '猫狗心声翻译官', 'ANDROID', 'com.example.pettranslator', 'ACTIVE'
WHERE NOT EXISTS (
    SELECT 1 FROM apps WHERE app_code = 'pet_translator'
);

INSERT INTO membership_plans (app_id, plan_code, display_name, price_fen, duration_days, is_lifetime, status)
SELECT a.id, 'MONTHLY', '月会员', 690, 30, 0, 'ACTIVE'
FROM apps a
WHERE a.app_code = 'pet_translator'
  AND NOT EXISTS (
      SELECT 1 FROM membership_plans p
      WHERE p.app_id = a.id AND p.plan_code = 'MONTHLY'
  );

INSERT INTO membership_plans (app_id, plan_code, display_name, price_fen, duration_days, is_lifetime, status)
SELECT a.id, 'YEARLY', '年会员', 1990, 365, 0, 'ACTIVE'
FROM apps a
WHERE a.app_code = 'pet_translator'
  AND NOT EXISTS (
      SELECT 1 FROM membership_plans p
      WHERE p.app_id = a.id AND p.plan_code = 'YEARLY'
  );

INSERT INTO membership_plans (app_id, plan_code, display_name, price_fen, duration_days, is_lifetime, status)
SELECT a.id, 'LIFETIME', '永久会员', 3990, NULL, 1, 'ACTIVE'
FROM apps a
WHERE a.app_code = 'pet_translator'
  AND NOT EXISTS (
      SELECT 1 FROM membership_plans p
      WHERE p.app_id = a.id AND p.plan_code = 'LIFETIME'
  );
