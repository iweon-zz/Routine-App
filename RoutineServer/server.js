const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const mysql = require('mysql2');

const app = express();
const PORT = 3000;

app.use(cors());
app.use(bodyParser.json());

// 1. MySQL 연결 설정
const db = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: '1234',
    database: 'routine_db',
    dateStrings: true  // ✅ 모든 날짜를 문자열로 반환
});

// ===========================================
// SECTION 1: 인증 (회원가입 & 로그인) API
// ===========================================

app.post('/api/signup', (req, res) => {
    console.log("📝 [회원가입 요청]", req.body);
    const { username, password, name } = req.body;

    const sql = "INSERT INTO users (username, password, name) VALUES (?, ?, ?)";
    db.query(sql, [username, password, name], (err, result) => {
        if (err) {
            console.error("❌ 회원가입 실패:", err);
            return res.json({ success: false, message: "이미 존재하는 아이디입니다." });
        }
        console.log("✅ 회원가입 성공!");
        res.json({ success: true });
    });
});

app.post('/api/login', (req, res) => {
    console.log("🔑 [로그인 요청]", req.body);
    const { username, password } = req.body;

    const sql = "SELECT * FROM users WHERE username = ? AND password = ?";
    db.query(sql, [username, password], (err, results) => {
        if (err) return res.status(500).send(err);

        if (results.length > 0) {
            console.log("✅ 로그인 성공:", results[0].name);
            res.json({ success: true, name: results[0].name, username: results[0].username });
        } else {
            console.log("❌ 로그인 실패: 아이디/비번 틀림");
            res.json({ success: false, message: "아이디 또는 비밀번호가 일치하지 않습니다." });
        }
    });
});

// ===========================================
// SECTION 2: 투두리스트 API
// ===========================================

app.get('/api/tasks', (req, res) => {
    const { username } = req.query;

    if (!username) {
        return res.status(400).send("Username parameter is required.");
    }

    const sql = "SELECT * FROM tasks WHERE username = ?";
    db.query(sql, [username], (err, results) => {
        if (err) return res.status(500).send(err);
        const formatted = results.map(task => ({
            ...task,
            isCompleted: task.isCompleted === 1
        }));
        res.json(formatted);
    });
});

// ✅ 수정: UTC 변환 없이 날짜 그대로 저장
app.post('/api/tasks', (req, res) => {
    console.log("📥 [할 일 추가 요청 데이터]:", req.body);

    const { id, title, isCompleted, date, subject, username } = req.body;

    if (!title || !id || !username) {
        console.log("❌ 데이터가 비어있습니다 (NULL 원인)");
        return res.status(400).json({ success: false, message: "Missing data or username" });
    }

    // ✅ 날짜를 그대로 사용 (UTC 변환 방지)
    const formattedDate = date;

    const sql = "INSERT INTO tasks (id, title, isCompleted, date, subject, username) VALUES (?, ?, ?, ?, ?, ?)";
    db.query(sql, [id, title, isCompleted, formattedDate, subject, username], (err, result) => {
        if (err) {
            console.error("❌ DB 저장 실패:", err);
            return res.status(500).send(err);
        }
        console.log("✅ 할 일 DB 저장 성공!");
        res.json({ success: true });
    });
});

app.put('/api/tasks/:id', (req, res) => {
    const { id } = req.params;
    const { isCompleted } = req.body;
    const sql = "UPDATE tasks SET isCompleted = ? WHERE id = ?";
    db.query(sql, [isCompleted, id], (err, result) => {
        if (err) return res.status(500).send(err);
        res.json({ success: true });
    });
});

app.delete('/api/tasks/:id', (req, res) => {
    const { id } = req.params;
    const sql = "DELETE FROM tasks WHERE id = ?";
    db.query(sql, [id], (err, result) => {
        if (err) return res.status(500).send(err);
        res.json({ success: true });
    });
});

// ===========================================
// SECTION 3: 통계 기록 API
// ===========================================

// 🚨 수정: 로그 추가 및 데이터 검증 강화
app.post('/api/study_records', (req, res) => {
    console.log("📥 [집중 기록 요청 데이터]:", req.body);
    const { username, focus_minutes, record_date } = req.body;

    if (!username || focus_minutes == null || !record_date) {
        console.log("❌ 집중 기록 데이터 누락");
        return res.status(400).send("Missing data");
    }

    // ✅ 날짜를 그대로 사용
    const formattedDate = record_date;

    const sql = "INSERT INTO study_records (username, focus_minutes, record_date) VALUES (?, ?, ?)";
    db.query(sql, [username, focus_minutes, formattedDate], (err, result) => {
        if (err) {
            console.error("❌ 집중 기록 DB 저장 실패:", err);
            return res.status(500).send(err);
        }
        console.log(`✅ 집중 기록 DB 저장 성공: ${focus_minutes}분`);
        res.json({ success: true, record_id: result.insertId });
    });
});

// 🚨 수정: 날짜별 합산 (SUM) 및 그룹화 (GROUP BY) 쿼리 적용
app.get('/api/study_records', (req, res) => {
    const { username } = req.query;

    if (!username) {
        console.log("❌ 집중 기록 조회 - Username 누락");
        return res.status(400).send("Username parameter is required.");
    }

    const sql = `
        SELECT 
            DATE(record_date) as date, 
            SUM(focus_minutes) as focusMinutes
        FROM study_records
        WHERE username = ? AND record_date >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)
        GROUP BY DATE(record_date)
        ORDER BY date DESC;
    `;

    console.log(`🔍 [집중 기록 조회 요청] 사용자: ${username}`);

    db.query(sql, [username], (err, results) => {
        if (err) {
            console.error("❌ 집중 기록 DB 조회 실패:", err);
            return res.status(500).send(err);
        }

        const formatted = results.map(row => ({
            // DB에서 DATE() 함수를 사용하여 YYYY-MM-DD 형식으로 가져옵니다.
            date: row.date,
            // SUM() 함수를 사용하여 합산된 focusMinutes를 가져옵니다.
            focusMinutes: row.focusMinutes
        }));

        console.log(`✅ 집중 기록 DB 조회 성공: ${formatted.length}일 분량`);
        res.json(formatted);
    });
});

// ===========================================
// SECTION 4: 서버 리스너
// ===========================================

app.listen(PORT, () => {
    console.log(`🚀 Server running at http://localhost:${PORT}`);
});