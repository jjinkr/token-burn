# 토큰 소각장

회사의 AI 토큰 사용량 압박을 45초 동안 태워 없애는 스트레스 해소 게임입니다. `index.html` 파일 하나로 동작합니다.

## 랭킹 연결

1. [supabase.com](https://supabase.com)에서 무료 프로젝트를 만듭니다.
2. SQL Editor에 `supabase.sql` 내용을 붙여 넣고 실행합니다.
3. Project Settings의 API 항목에서 Project URL과 공개용 키(publishable 또는 anon)를 복사합니다.
4. `index.html`의 `SUPABASE_URL`, `SUPABASE_KEY`에 넣습니다. 비워 두면 랭킹 없이 동작합니다.

공개용 키는 브라우저에 노출되도록 만들어진 키입니다. `service_role` 또는 secret 키는 절대 넣지 마세요.
