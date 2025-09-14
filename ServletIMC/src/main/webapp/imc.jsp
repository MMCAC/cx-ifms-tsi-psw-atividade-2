<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>IMC com JSP</title>
</head>
<body>
    <h1>Calculadora de IMC</h1>
    <form method="post">
        Peso (kg): <input type="text" name="peso"><br>
        Altura (m): <input type="text" name="altura"><br>
        <input type="submit" value="Calcular">
    </form>

    <%
        String pesoStr = request.getParameter("peso");
        String alturaStr = request.getParameter("altura");

        if (pesoStr != null && alturaStr != null) {
            double peso = Double.parseDouble(pesoStr);
            double altura = Double.parseDouble(alturaStr);
            double imc = peso / (altura * altura);

            String classificacao;
            if (imc < 18.5) classificacao = "Abaixo do peso";
            else if (imc < 24.9) classificacao = "Peso normal";
            else if (imc < 29.9) classificacao = "Sobrepeso";
            else if (imc < 34.9) classificacao = "Obesidade grau I";
            else if (imc < 39.9) classificacao = "Obesidade grau II";
            else classificacao = "Obesidade grau III";
    %>
        <h2>Resultado</h2>
        <p>IMC: <%= String.format("%.2f", imc) %></p>
        <p>Classificação: <%= classificacao %></p>
    <%
        }
    %>
</body>
</html>
