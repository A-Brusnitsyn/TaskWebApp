<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
    <title>Todo List</title>
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar-buttons {
            margin-left: auto;
        }
        .todo-container {
            background-color: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
            max-width: 800px;
            margin-left: auto;
            margin-right: auto;
        }
        .todo-title {
            color: #2c3e50;
            border-bottom: 3px solid #3498db;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .task-input-section {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
        }
        .task-list-item {
            padding: 12px 15px;
            margin-bottom: 8px;
            background-color: #fff;
            border-left: 4px solid #3498db;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
        }
        .task-list-item:hover {
            transform: translateX(5px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .empty-tasks {
            text-align: center;
            padding: 40px;
            color: #6c757d;
            background-color: #f8f9fa;
            border-radius: 8px;
            border: 2px dashed #dee2e6;
        }
        .welcome-message {
            color: #2c3e50;
            font-weight: 300;
            margin-bottom: 10px;
        }
        .warning-message {
            color: #e74c3c;
            background-color: #fdf2f2;
            padding: 15px;
            border-radius: 8px;
            border-left: 4px solid #e74c3c;
            margin-bottom: 20px;
        }
        .delete-btn {
            opacity: 0;
            transition: opacity 0.3s ease;
        }
        .task-list-item:hover .delete-btn {
            opacity: 1;
        }
    </style>
</head>
<body>
<!-- Navigation bar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white py-3 shadow-sm">
    <div class="container">
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <div class="navbar-buttons ms-auto d-flex flex-column flex-lg-row align-items-stretch align-items-lg-center gap-2 gap-lg-3">
                <form action="about-me" method="get" class="d-inline">
                    <button type="submit" class="btn btn-outline-primary flex-grow-1 flex-lg-grow-0 py-2 px-3 text-nowrap">
                        About me
                    </button>
                </form>

                <form action="logout" method="POST" class="d-inline">
                    <button type="submit" class="btn btn-primary flex-grow-1 flex-lg-grow-0 py-2 px-3 text-nowrap">
                        Logout
                    </button>
                </form>
            </div>
        </div>
    </div>
</nav>

<!-- Main content -->
<div class="container mt-4">
    <div class="todo-container">
        <!-- Welcome message -->
        <c:if test="${username != null}">
            <div class="welcome-message">
                <h3>Hello, <strong>${username}</strong>!</h3>
                <p class="text-muted">Manage your tasks efficiently and stay productive.</p>
            </div>
        </c:if>

        <c:if test="${warnMessage != null}">
            <div class="warning-message">
                <h5>⚠️ ${warnMessage}</h5>
            </div>
        </c:if>

        <div class="task-input-section">
            <h4 class="mb-3">Add New Task</h4>
            <form action="tasks" method="post" class="row g-3">
                <div class="col-md-8">
                    <input type="text"
                           name="task"
                           class="form-control form-control-lg"
                           placeholder="What needs to be done?"
                           required>
                </div>
                <div class="col-md-4">
                    <button type="submit" class="btn btn-primary btn-lg w-100">
                        <i class="fas fa-plus"></i> Add Task
                    </button>
                </div>
            </form>
        </div>

        <h4 class="todo-title">Task List</h4>

        <c:choose>
            <c:when test="${tasks == null || tasks.isEmpty()}">
                <div class="empty-tasks">
                    <i class="fas fa-clipboard-list fa-3x mb-3" style="color: #6c757d;"></i>
                    <h4>No Active Tasks!</h4>
                    <p class="text-muted">Add a new task to get started.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="task-list">
                    <ol class="list-unstyled">
                        <c:forEach items="${tasks}" var="task" varStatus="status">
                            <li class="task-list-item d-flex align-items-center justify-content-between">
                                <div class="d-flex align-items-center flex-grow-1">
                                    <span class="me-3 text-primary fw-bold">${status.count}.</span>
                                    <span class="flex-grow-1">${task}</span>
                                </div>
                                <div class="d-flex align-items-center gap-2">
                                    <span class="badge bg-light text-dark me-2">
                                        <i class="fas fa-clock"></i>
                                    </span>
                                    <!-- Форма для удаления задачи -->
                                    <form action="tasks" method="post" class="delete-btn">
                                        <input type="hidden" name="removeTask" value="${task}">
                                        <button type="submit" class="btn btn-sm btn-outline-danger">
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </form>
                                </div>
                            </li>
                        </c:forEach>
                    </ol>
                    <div class="mt-3 d-flex justify-content-between align-items-center">
                        <span class="text-muted">
                            Total tasks: <strong>${tasks.size()}</strong>
                        </span>
                        <!-- Кнопка для удаления всех задач (опционально) -->
                        <c:if test="${not empty tasks}">
                            <form action="tasks" method="post" class="delete-all-form">
                                <input type="hidden" name="removeAll" value="true">
                                <button type="submit" class="btn btn-outline-danger btn-sm">
                                    <i class="fas fa-trash-alt"></i> Clear All Tasks
                                </button>
                            </form>
                        </c:if>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Font Awesome Icons -->
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>

<!-- Bootstrap Scripts -->
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"
        integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p"
        crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js"
        integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF"
        crossorigin="anonymous"></script>

</body>
</html>