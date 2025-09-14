# Relatório de Prática: Servlets e JSP

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=java&logoColor=white)
![Tomcat](https://img.shields.io/badge/Apache_Tomcat-FF5733?style=for-the-badge&logo=apachetomcat&logoColor=white)
![HTML](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)

Este trabalho é uma **continuidade de pesquisa e prática da disciplina “Programação de Servidores Web”**, do curso superior de **Tecnologia em Sistemas para Internet** do Instituto Federal de Educação, Ciência e Tecnologia de Mato Grosso do Sul, câmpus Coxim, ministrada pelo professor mestre Gustavo Maruyama, para o 5º semestre.  

O conteúdo desta atividade dá sequência ao aprendizado de **Servlets**, explorando agora a integração com **JSP (Java Server Pages)**, com o objetivo de consolidar o conhecimento sobre a criação de aplicações web dinâmicas em Java. A prática realizada visa não apenas implementar funcionalidades utilizando Servlets, mas também compreender como JSP pode ser utilizado para criar interfaces dinâmicas, permitindo a comparação entre as duas tecnologias e a aplicação de boas práticas de separação entre lógica de negócio e apresentação.

A atividade solicitada consistiu na implementação de um aplicativo para **cálculo e classificação do IMC (Índice de Massa Corporal)**, desenvolvido em duas versões: uma utilizando apenas **Servlet** e outra utilizando apenas **JSP**. O exercício permitiu observar as diferenças entre as abordagens, bem como os pontos fortes de cada tecnologia.

---

## Versão 1: Servlet

Na primeira versão, foi criado um projeto **Maven Web Application** no NetBeans, utilizando o **Apache Tomcat 10** como servidor. Dentro do projeto, foi implementado um **Servlet** chamado `ImcServlet.java`, responsável por receber os dados de peso e altura a partir de um formulário HTML.

```java
@WebServlet("/imc")
public class ImcServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        double peso = Double.parseDouble(request.getParameter("peso"));
        double altura = Double.parseDouble(request.getParameter("altura"));
        double imc = peso / (altura * altura);

        String classificacao;
        if (imc < 18.5) classificacao = "Abaixo do peso";
        else if (imc < 24.9) classificacao = "Peso normal";
        else if (imc < 29.9) classificacao = "Sobrepeso";
        else if (imc < 34.9) classificacao = "Obesidade grau I";
        else if (imc < 39.9) classificacao = "Obesidade grau II";
        else classificacao = "Obesidade grau III";

        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<h1>Resultado IMC</h1>");
            out.println("<p>IMC: " + imc + "</p>");
            out.println("<p>Classificação: " + classificacao + "</p>");
        }
    }
}
```

O formulário HTML utilizado para enviar os dados foi criado em `index.html`:

```html
<!DOCTYPE html>
<html>
<head>
    <title>Calculadora de IMC</title>
    <meta charset="UTF-8">
</head>
<body>
    <h1>Calcular IMC</h1>
    <form action="imc" method="POST">
        <label for="peso">Peso (kg):</label>
        <input type="text" id="peso" name="peso"><br><br>
        <label for="altura">Altura (m):</label>
        <input type="text" id="altura" name="altura"><br><br>
        <button type="submit">Calcular</button>
    </form>
</body>
</html>
```

---

## Versão 2: JSP

Na segunda versão, utilizando **JSP**, a lógica de cálculo foi inserida diretamente na página junto com o formulário HTML. O arquivo `imc.jsp` foi desenvolvido da seguinte forma:

```jsp
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Calculadora de IMC</title>
</head>
<body>
    <h1>Calcular IMC</h1>
    <form method="post">
        Peso (kg): <input type="text" name="peso"><br><br>
        Altura (m): <input type="text" name="altura"><br><br>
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
        <p>IMC: <%= imc %></p>
        <p>Classificação: <%= classificacao %></p>
    <%
        }
    %>
</body>
</html>
```

---

## Comparação entre Servlets e JSP

- **Servlets**: Maior controle da lógica de negócio, mas demandam mais código para renderizar HTML.  
- **JSP**: Facilita a escrita de páginas dinâmicas, simplificando a integração com o front-end.  
- **Boa prática**: Integrar ambos, utilizando Servlets para controle e JSP para visualização.

---

## Como Executar o Projeto

1. Abra o NetBeans e importe/crie o projeto como **Maven Web Application**.
2. Configure o servidor **Apache Tomcat 10** no NetBeans.
3. Coloque o servlet `ImcServlet.java` em `src/main/java`.
4. Coloque os arquivos JSP ou HTML em `src/main/webapp`.
5. Compile o projeto e clique em **Run**.
6. Acesse o formulário no navegador:
   - Para Servlet: `http://localhost:8080/SeuProjeto/index.html`
   - Para JSP: `http://localhost:8080/SeuProjeto/imc.jsp`

---

## Servidor Utilizado

- **Apache Tomcat 10**: Servidor de aplicações Java, responsável por executar Servlets e páginas JSP.

---

## Conclusão

O exercício evidenciou:

- Funcionamento de Servlets e JSP.  
- Processamento de formulários e cálculo dinâmico.  
- Integração de front-end e back-end.  
- Aplicação prática do padrão MVC.  
- Importância da separação entre lógica de negócio e apresentação.
