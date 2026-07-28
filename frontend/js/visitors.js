var xhttp = new XMLHttpRequest();
xhttp.onreadystatechange = function () {
    if (this.readyState === 4 && this.status === 200) {
        try {
            // Parse the JSON response from your API
            var data = JSON.parse(xhttp.responseText);
            // Extract the visitor_count field
            document.getElementById("visits").innerHTML = data.visitor_count;
        } catch (e) {
            console.error("Failed to parse visitor count:", e);
            document.getElementById("visits").innerHTML = "Error";
        }
    } else if (this.readyState === 4) {
        // Handle non-200 responses
        document.getElementById("visits").innerHTML = "Unavailable";
    }
};
xhttp.open("GET", "https://on9e2e1ua8.execute-api.eu-central-1.amazonaws.com/count", true);
xhttp.send();