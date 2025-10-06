function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  karate.configure('retry', { count: 10, interval: 3000 });
  if (!env) {
    env = 'dev';
  }
  var config = {
    env: env,
    myVarName: 'someValue',
    pathUrl: '/v2/pet'
  }
  if (env == 'dev') {
    config.url = 'https://petstore.swagger.io'
  } else if (env == 'qa') {
    config.url = 'https://petstore.swagger.io'
  }
  return config;
}