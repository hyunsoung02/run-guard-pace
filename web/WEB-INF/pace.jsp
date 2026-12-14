<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="ko">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>러닝 페이스 계산기</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<main>
    <h1>러닝 페이스 계산기</h1>

    <form action="${pageContext.request.contextPath}/pace" method="post">
        <label for="distance">거리</label>
        <div class="field">
            <input id="distance" name="distance" value="${distance}" inputmode="decimal">
            <span>km</span>
        </div>

        <fieldset>
            <legend>기록 시간</legend>
            <div class="time">
                <label class="field">
                    <input name="minutes" value="${minutes}" inputmode="numeric">
                    <span>분</span>
                </label>
                <label class="field">
                    <input name="seconds" value="${seconds}" inputmode="numeric">
                    <span>초</span>
                </label>
            </div>
        </fieldset>

        <button type="submit">페이스 계산하기</button>
    </form>

    <section class="card">
        <% if (request.getAttribute("error") != null) { %>
            <h2>입력 오류</h2>
            <p role="alert">${error}</p>
        <% } else if (request.getAttribute("result") != null) { %>
            <h2>평균 페이스</h2>
            <p class="pace"><strong>${result}</strong> /km</p>
            <p class="summary">${distance} km <span>${minutes}분 ${seconds}초</span></p>
        <% } else { %>
            <h2>평균 페이스</h2>
            <p class="empty">거리와 기록 시간을 입력해 주세요.</p>
        <% } %>
    </section>
</main>
</body>
</html>
