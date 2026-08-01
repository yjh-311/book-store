<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%! String li = "https://i.pinimg.com/564x/01/8b/3b/018b3b2e29bb033a8c690fb22787fe7c.jpg";%>
<div id="carouselExampleCaptions" class="carousel slide" data-bs-ride="carousel" style="width: 80%; margin-left: 10%; margin-right: 10%;">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="1" aria-label="Slide 2"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="2" aria-label="Slide 3"></button>
  </div>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img height="600px" style="width: 80%;" src="bbsUpload/img1.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption d-none d-md-block">
        <h5>책으로 배우고 성장하세요.</h5>
        <p>우리의 책들은 당신에게 유용하고 실용적인 정보를 제공합니다. 당신의 능력을 향상시킬 책을 발견하세요.</p>
      </div>
    </div>
    <div class="carousel-item">
      <img height="600px" style="width: 100%;" src="bbsUpload/img3.jpg" alt="...">
      <div class="carousel-caption d-none d-md-block">
        <h5>책을 읽는 즐거움을 느껴보세요.</h5>
        <p>우리의 책들은 재미있고 감동적인 이야기로 가득합니다. 당신의 감성을 자극할 책을 선택하세요.</p>
      </div>
    </div>
    <div class="carousel-item" style="align-items: center;">
      <img height="600px" style="width: 10%;" src="bbsUpload/img2.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption d-none d-md-block">
        <h5>새로운 세계를 열어보세요.</h5>
        <p>우리의 책들은 당신에게 놀라운 경험과 지식을 선사할 것입니다. 지금 바로 책을 골라보세요.</p>
      </div>
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js" integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js" integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF" crossorigin="anonymous"></script>
</body>
</html>