# Team2 ToDo 앱

ToDo 애플리케이션 역할을 하는 새로운 Flutter 프로젝트입니다. 이 애플리케이션은 캘린더 통합, 상태 관리, 고유 ID 생성, 파일 처리 및 JSON 직렬화와 같은 기능을 위해 다양한 Flutter 패키지를 활용합니다.

## 기능

*   **ToDo 관리:** ToDo 항목을 생성, 읽기, 업데이트 및 삭제합니다.
*   **캘린더 통합:** `table_calendar`를 활용하여 날짜 기반 작업 보기를 제공합니다.
*   **상태 관리:** 효율적인 상태 처리를 위해 `provider`로 구동됩니다.
*   **고유 식별자:** ToDo 항목에 대한 고유 ID 생성을 위해 `uuid`를 사용합니다.
*   **파일 작업:** `path_provider` 및 `file_picker`를 통합하여 잠재적인 파일 관련 기능(예: ToDo 목록 저장/로드)을 제공합니다.
*   **데이터 영속성:** `json_annotation` 및 `json_serializable`을 사용하여 효율적인 JSON 직렬화/역직렬화를 수행하며, ToDo 데이터 저장 및 로드에 사용될 가능성이 높습니다.

## 시작하기

이 지침은 개발 및 테스트 목적으로 로컬 시스템에서 프로젝트를 설정하고 실행하는 데 도움이 됩니다.

### 전제 조건

*   Flutter SDK 설치 (`pubspec.yaml` 환경에 지정된 버전)
*   Dart SDK 설치

### 설치

1.  저장소 복제:
    ```bash
    git clone https://github.com/your-username/team2.git
    cd team2
    ```
2.  종속성 설치:
    ```bash
    flutter pub get
    ```
3.  코드 생성 실행 (`json_serializable` 모델 변경 시):
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

### 앱 실행

연결된 장치 또는 에뮬레이터에서 애플리케이션을 실행하려면:

```bash
flutter run
```

## 폴더 구조

```
.
├── lib/
│   ├── controllers/    # 상태 관리 및 비즈니스 로직 (예: TodoProvider)
│   ├── models/         # 데이터 모델 및 JSON 직렬화 (예: models.dart, models.g.dart)
│   └── views/          # 사용자 인터페이스 구성 요소 (예: main_view.dart)
├── test/               # 단위 및 위젯 테스트
├── docs/               # 프로젝트 문서 (PRD, 요구 사항, 작업)
├── pubspec.yaml        # 프로젝트 종속성 및 메타데이터
└── README.md           # 이 파일
```

## 기여

기여를 환영합니다! 풀 리퀘스트를 제출하거나 이슈를 열어주세요.

## 라이선스

이 프로젝트는 [라이선스 이름]에 따라 라이선스가 부여됩니다. 자세한 내용은 [LICENSE.md](LICENSE.md) 파일을 참조하십시오. (자리 표시자 - 실제 라이선스 정보로 대체)
