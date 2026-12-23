<%@ page import="java.net.*" %>
<%@ page import="java.net.http.*" %>
<%@ page import="org.json.*" %>

<html>
	<head>
		<title>Crypto Price App</title>
		<style>
			*{
				font-size:40px;
				text-align:center;
				font-family:cambria;
			}
			body{
				background-color:linen;
			}
			table{
				width:90%;
				margin:auto;
			}
			img{
				height:50px;
				width:50px;
				vertical-align:middle;
			}
			td{
				padding:8px;
			}
		</style>
	</head>
	<body>
		<h1>Crypto Price App</h1>

		<form method="POST">
			<input type="submit"
				value="Show Live Rates"
				name="btn"/>
		</form>

		<br/>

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
	if(request.getParameter("btn") != null)
	{
		try
		{
			String apiUrl =
			"https://api.coingecko.com/api/v3/coins/markets?vs_currency=INR&order=market_cap_desc&per_page=50&page=1&sparkline=false";

			HttpClient client = HttpClient.newHttpClient();

			HttpRequest req = HttpRequest.newBuilder()
				.uri(URI.create(apiUrl))
				.header("accept", "application/json")
				.header("User-Agent", "CryptoPriceApp")
				.GET()
				.build();

			HttpResponse<String> res =
				client.send(req,
				HttpResponse.BodyHandlers.ofString());

			if(res.statusCode() == 200)
			{
				String jsonData = res.body();

				JSONArray ja = new JSONArray(jsonData);

				for(int i = 0; i < ja.length(); i++)
				{
					JSONObject jo = ja.getJSONObject(i);

					String name = jo.optString("name");
					String symbol = jo.optString("symbol").toUpperCase();
					String image = jo.optString("image");

					double cp = jo.optDouble("current_price");
					int mcr = jo.optInt("market_cap_rank");

%>
				<tr>
					<td><%=name %></td>
					<td>
						<img src="<%=image %>"
							alt="<%=symbol %>" />
						<%=symbol %>
					</td>
					<td>&#8377;<%=cp %></td>
					<td><%=mcr %></td>
				</tr>
<%
				}
			}
			else
			{
				out.println("<tr><td colspan='4'>");
				out.println("API Error: HTTP " + res.statusCode());
				out.println("</td></tr>");
			}
		}
		catch(Exception e)
		{
			out.println("<tr><td colspan='4'>");
			out.println("Issue: " + e.getMessage());
			out.println("</td></tr>");
		}
	}
%>

			</tbody>
		</table>
	</body>
</html>