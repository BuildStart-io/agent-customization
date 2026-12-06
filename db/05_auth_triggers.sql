-- Dedicated auth.users triggers for the `agent` schema
-- Ensures new user signups insert profile, role, and default settings into `agent.*`

DROP TRIGGER IF EXISTS on_auth_user_created_agent ON auth.users;
CREATE TRIGGER on_auth_user_created_agent
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION agent.handle_new_user();

DROP TRIGGER IF EXISTS on_auth_user_created_role_agent ON auth.users;
CREATE TRIGGER on_auth_user_created_role_agent
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION agent.handle_new_user_role();

DROP TRIGGER IF EXISTS on_auth_user_created_settings_agent ON auth.users;
CREATE TRIGGER on_auth_user_created_settings_agent
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION agent.handle_new_user_settings();
