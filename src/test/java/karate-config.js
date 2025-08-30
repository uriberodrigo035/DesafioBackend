function fn() {
  var baseUrl = ''
  var name = 'Yehison Cieza'
  karate.configure('ssl',true)
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }

  if (env == 'dev') {
    baseUrl = 'https://dummyjson.com'
    // customize
    // e.g. config.foo = 'bar';
  } else if (env == 'cert') {
    baseUrl = 'https://re.in/api'
  }
  var config = {
       baseUrl:baseUrl,
      env: env,
      myVarName: 'someValue',
      name:name
    }
  return config;
}