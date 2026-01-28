<%@ page import="java.io.*" %>
<html>
<head>
    <title>Stored Files</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<h2>Available Files</h2>

<ul>
<%
    String path = application.getRealPath("") + "uploads";
    File folder = new File(path);
    if (folder.exists()) {
        File[] files = folder.listFiles();
        if (files != null) {
            for (File file : files) {
%>
    <li>
        <%= file.getName() %>
        <a href="download?file=<%= file.getName() %>">Download</a>
    </li>
<%
            }
        }
    }
%>
</ul>

<a href="index.html">Upload More Files</a>

</body>
</html>
