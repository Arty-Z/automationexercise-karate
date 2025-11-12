function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  
  if (!env) {
    env = 'dev';
  }
  
  var config = {
    env: env,
    baseUrl: 'https://automationexercise.com',
    apiUrl: 'https://automationexercise.com/api'
  }
  
  if (env == 'dev') {
    // customize for dev environment
  } else if (env == 'qa') {
    // customize for qa environment
    config.baseUrl = 'https://automationexercise.com';
  } else if (env == 'prod') {
    // customize for production environment
    config.baseUrl = 'https://automationexercise.com';
  }
  
  karate.configure('connectTimeout', 5000);
  karate.configure('readTimeout', 5000);
  
  return config;
}
