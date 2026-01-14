function fn() {
    var env = karate.env; // get java system property 'karate.env'
    karate.log('karate.env property was:', env);
    
    var config = {
        apiUrl: 'http://localhost:8080/api'
    };
    
    if (env == 'dev') {
        config.apiUrl = 'http://localhost:8080/api';
    }
    else if (env == 'prod') {
        config.apiUrl = 'https://api.example.com/api';
    }
    else if (env == 'test') {
        config.apiUrl = 'http://localhost:8081/api';
    }
    
    karate.configure('connectTimeout', 5000);
    karate.configure('readTimeout', 10000);
    
    return config;
}
