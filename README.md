# Enterprise Infrastructure Lab

Linux 기반 엔터프라이즈 인프라를 직접 구축하고, 자동화·운영·장애 대응 역량을 학습하는 실습 프로젝트.

## Overview

퍼블릭 클라우드의 관리형 서비스에 의존하지 않고 가상화, 네트워크, Web/WAS, 데이터베이스 및 운영 도구를 직접 구성한다. 기본 3-Tier 환경에서 시작하여 고가용성, 프라이빗 클라우드 및 컨테이너 플랫폼으로 학습 범위를 확장한다.

**Status:** In Progress — Phase 02 진행 중 — Lab 02-02 Tomcat 및 WAR 배포 실습 완료 (2026-12-18 KST, 5/16 Labs).

## Objectives

- VirtualBox 기반 Linux 가상 서버 및 네트워크 구성
- Web/WAS/DB 3-Tier 아키텍처 구축과 계층별 접근 제어
- Ansible 기반 반복 가능한 서버 구성 자동화
- Jenkins 기반 Java 애플리케이션 빌드 및 배포
- 데이터베이스 백업·복구, 복제 및 고가용성 이해
- OpenStack, Docker, Kubernetes, OpenShift 아키텍처 비교
- 실습 결과, 장애 원인 및 해결 과정 문서화

## Target Architecture

```mermaid
flowchart TD
    Client["Client / Browser"] -->|HTTP| Web
    subgraph Lab["VirtualBox · Rocky Linux"]
        Web["VM 01 · Nginx"] -->|HTTP 8080| WAS["VM 02 · Tomcat / Java"]
        WAS -->|JDBC 3306| DB["VM 03 · MariaDB"]
        Ops["VM 04 · Ansible / Jenkins"] -. SSH / Configuration .-> Web
        Ops -. Deployment .-> WAS
        Ops -. Administration .-> DB
        WAS -. Optional telemetry .-> APM["APM · Optional"]
    end
```

기본 구성은 NAT(외부 패키지 다운로드) 및 Host-only 네트워크(실습 서버 간 통신)를 사용한다. 실제 VM 수와 리소스는 호스트 사양에 따라 조정한다. 방화벽은 필요한 출발지와 포트만 허용하며, DB 및 WAS를 외부 인터넷에 직접 노출하지 않는다.

## Technology Stack

| Layer | Technology |
| --- | --- |
| Virtualization | VirtualBox 7.1.12, Vagrant 2.4.3 |
| Operating System | Rocky Linux 8 (box 8.8-20230518.0) |
| Networking & Security | TCP/IP, DHCP, DNS, SSH, firewalld, iptables concepts |
| Web Server | Nginx |
| Application Server | Apache Tomcat, JDK, Jakarta Servlet, Maven |
| Database | MariaDB, SQL, JDBC |
| Configuration Management | Ansible |
| CI/CD | Jenkins |
| Operations | Backup/Restore, Replication, Keepalived (optional), APM (optional) |
| Cloud Platforms | OpenStack, Docker, Kubernetes, Red Hat OpenShift |

VM 4대의 실제 사양 및 검증 결과는 [Lab 01-01](phase-01-linux-network/lab-01-01.md), 장애 해결 과정은 [트러블슈팅 기록](docs/troubleshooting/lab-01-01.md)을 참조한다. Rocky Linux의 기본 방화벽 백엔드인 nftables와 iptables의 관계도 함께 학습한다.

## Learning Roadmap

| Phase | Lab | Scope | Status |
| --- | --- | --- | --- |
| 01 | [01-01](phase-01-linux-network/lab-01-01.md) | VirtualBox 및 Linux VM 생성, 기본 사용자·SSH 설정 | Completed |
| 01 | [01-02](phase-01-linux-network/lab-01-02.md) | DHCP·DNS·NSS, NetworkManager, 임시/영구 IP 및 hosts | Completed |
| 01 | [01-03](phase-01-linux-network/lab-01-03.md) | firewalld, iptables 기본 규칙 및 통신 검증 | Completed |
| 02 | [02-01](phase-02-three-tier/lab-02-01.md) | Nginx 설치 및 정적 페이지 배포 | Completed |
| 02 | [02-02](phase-02-three-tier/lab-02-02.md) | JDK, Tomcat, Jakarta Servlet WAR 배포 | Completed |
| 02 | 02-03 | MariaDB 설치, 사용자 권한, SQL CRUD | Planned |
| 02 | 02-04 | Nginx–Tomcat–MariaDB 연동 및 HTTP 세션 | Planned |
| 03 | 03-01 | Ansible inventory, SSH, playbook 및 멱등성 | Planned |
| 03 | 03-02 | Jenkins Maven 빌드 및 WAR 배포 | Planned |
| 04 | 04-01 | MariaDB 논리 백업 및 복구 검증 | Planned |
| 04 | 04-02 | Linux HA, DB replication 개념 및 선택 실습 | Planned |
| 04 | 04-03 | APM 개념, 로그와 지표 및 선택 계측 | Planned |
| 05 | 05-01 | IaaS/PaaS/SaaS, Public/Private Cloud, OpenStack | Planned |
| 05 | 05-02 | Docker 구성요소, namespace 및 cgroup | Planned |
| 05 | 05-03 | Kubernetes 구성요소 및 kubeadm 설치 절차 | Planned |
| 05 | 05-04 | Kubernetes와 OpenShift 비교 | Planned |

### Phase Completion Criteria

- **Phase 01:** VM에 SSH로 접속하고 IP, 라우팅, DNS 및 허용/차단 통신을 확인한다.
- **Phase 02:** 클라이언트가 Nginx를 통해 WAS에 접근하고 DB CRUD 및 세션 동작을 검증한다.
- **Phase 03:** Ansible로 웹 서버를 재현 가능하게 구성하고 Jenkins로 WAR를 빌드·배포한다.
- **Phase 04:** 백업에서 데이터를 복구하고 복제와 자동 장애 전환의 차이, APM의 역할을 설명한다. 선택 실습의 성공 여부는 별도 기록한다.
- **Phase 05:** 각 플랫폼의 구성요소, 책임 범위, 차이점과 기본 설치 흐름을 설명한다. 전체 OpenStack/OpenShift 구축은 초기 범위에 포함하지 않는다.

## Planned Repository Structure

```text
enterprise-infra-lab/
├── README.md
├── Vagrantfile
├── .gitignore
├── scripts/
│   └── configure-hosts.sh
├── docs/
│   ├── architecture/
│   └── troubleshooting/
├── phase-01-linux-network/
├── phase-02-three-tier/
├── phase-03-automation/
├── phase-04-ha-operations/
├── phase-05-cloud-platform/
├── app/
├── ansible/
│   ├── inventory.ini
│   ├── playbooks/
│   └── roles/
└── Jenkinsfile
```

디렉터리 및 설정 파일은 각 실습을 진행하며 추가한다.

## Lab Documentation Convention

각 Lab은 다음 항목을 기록한다.

1. Objective — 학습 목표
2. Concepts — 핵심 개념 및 구성요소
3. Environment — OS, 버전, 네트워크, 사전 조건
4. Procedure — 실제 실행 명령과 설정
5. Verification — 성공 조건 및 확인 결과
6. Troubleshooting — 증상, 원인, 해결 방법
7. Summary — 학습 내용 및 다음 단계

완료 상태는 실제 검증 이후 변경한다. 패스워드, SSH 개인 키, 토큰 등 민감정보는 저장소에 커밋하지 않는다.

## Initial Scope

초기 목표는 Linux 3-Tier 인프라의 구축과 자동화이며, 애플리케이션은 인프라 검증에 필요한 최소 기능으로 제한한다. DB 복제, VIP 장애 전환, APM 계측 및 프라이빗 클라우드 구축은 기본 환경이 안정화된 후 단계적으로 확장한다.
