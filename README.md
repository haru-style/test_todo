# 나의 다이어리 (일정관리)

손글씨 다이어리 스타일의 일정관리 웹앱입니다. 로그인과 데이터 저장은 Supabase를 사용합니다.

## 처음 설정 (한 번만)

1. https://supabase.com 에서 가입하고 새 프로젝트를 만듭니다.
2. 대시보드 **SQL Editor**에 `supabase.sql` 내용을 붙여넣고 **Run**을 누릅니다.
3. **Project Settings > API**에서 `Project URL`과 `anon public` 키를 복사해 `config.js`에 넣습니다.
   (`service_role` 키는 절대 넣지 마세요.)
4. (개발 중 편의) **Authentication > Sign In / Providers > Email**에서 *Confirm email*을 끄면 가입 즉시 로그인됩니다.
   켜 두려면 **Authentication > URL Configuration**의 Site URL을 `http://localhost:5500`으로 바꿔주세요.

## 실행

```powershell
python -m http.server 5500
```

브라우저에서 http://localhost:5500 을 엽니다.

## 파일

- `index.html`: 앱 전체 (화면 + 로직)
- `config.js`: Supabase 주소와 키
- `supabase.sql`: 일정 테이블과 보안 규칙 (사용자는 자기 일정만 볼 수 있음)
- `design-*.html`: 처음에 만든 디자인 시안 3종 (참고용)
