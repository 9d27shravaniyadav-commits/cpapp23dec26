<%@ page import="java.net.*" %>
<%@ page import="java.net.http.*" %>
<%@ page import="org.json.*" %>

<html>
	<head>
		<title>Crypto Price App</title>
		<style>
			* {
				font-size:40px;
				text-align:center;
				font-family:cambria;
			}
			body {
				background-color:linen;
			}
			table {
				width:90%;
				margin:auto;
			}
			img {
				height:50px;
				width:auto;
			}
		</style>
	</head>
	<body>
		<h1>Crypto Price App</h1>

		<form method="POST">
			<input type="submit"
				value="Show Live Rates"
				name="btn"
			/>
		</form>

		<table border="3">
			<thead>
				<tr>
					<th>Name</th>
					<th>Symbol</th>
					<th>Current Price</th>
					<th>Market Rank</th>
				</tr>
			</thead>
			<tbody>

<%
	if (request.getParameter("btn") != null)
	{
		try
		{
			String apiUrl =
			"https://api.coingecko.com/api/v3/coins/markets?vs_currency=INR";

			HttpClient client = HttpClient.newHttpClient();

			HttpRequest.Builder rb = HttpRequest.newBuilder()
				.uri(URI.create(apiUrl))
				.header("Accept", "application/json")
				.header("User-Agent", "CryptoPriceApp/1.0")
				.GET();

			String apiKey = System.getenv("COINGECKO_API_KEY");

			if (apiKey != null && !apiKey.isEmpty())
			{
				rb.header("x-cg-demo-api-key", apiKey);
			}

			HttpRequest req = rb.build();

			HttpResponse<String> res =
				client.send(req,
				HttpResponse.BodyHandlers.ofString());

			String jsonData = res.body();

			if (res.statusCode() != 200)
			{
				out.println("API Error: HTTP " + res.statusCode());
				out.println(jsonData.substring(0,
					Math.min(jsonData.length(), 300)));
			}
			else if (jsonData.trim().startsWith("["))
			{
				JSONArray ja = new JSONArray(jsonData);

				for(int i=0; i < ja.length(); i++)
				{
					JSONObject jo = ja.getJSONObject(i);

					String name = jo.getString("name");
					String image = jo.getString("image");
					double cp = jo.getDouble("current_price");
					int mcr = jo.getInt("market_cap_rank");

%>
				<tr>
					<td><%=name %></td>
					<td><img src="<%=image %>" /></td>
					<td>&#8377;<%=cp %></td>
					<td><%=mcr %></td>
				</tr>
<%
				}
			}
			else
			{
				out.println("Invalid API response: " + jsonData);
			}
		}
		catch(Exception e)
		{
			out.println("issue " + e);
		}
	}
%>
			</tbody>
		</table>
	</body>
</html>