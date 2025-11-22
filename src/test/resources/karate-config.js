function fn() {

	var config ={};
	
	// ------------------------------------------------------
	// Base URLs 
	// ------------------------------------------------------
	
	config.baseUrlGoRest = 'https://gorest.co.in/public/v2/users'
	config.baseUrlAutomationExercice = 'https://automationexercise.com/api'
	
	// ------------------------------------------------------
	// Authentication Token 
	// ------------------------------------------------------
	config.goRestToken = '<YOUR_TOKEN>'
	
	// ------------------------------------------------------
	// Example default test data
	// ------------------------------------------------------
	config.defaultUser = {
		
		name: 'Nawress',
		email: 'nawres@gmail.com'
	}
	

	// ------------------------------------------------------
	// Return config object
	// ------------------------------------------------------
  return config;
}