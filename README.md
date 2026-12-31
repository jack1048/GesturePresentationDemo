# \# GesturePresentationDemo

# 

# \## AI 手勢簡報控制系統

# 

# AI Gesture-Based Presentation Control System

# 

# 本專案整合 ASP.NET Core MVC、Python FastAPI、MediaPipe

# 及 OpenCV，透過 Client 端攝影機進行即時手勢辨識，

# 實現非接觸式簡報控制。

# 

# \## Features｜主要功能

# 

# \- 即時攝影機影像擷取

# \- 左右手手勢辨識

# \- 動態滑動手勢控制簡報換頁

# \- 食指座標追蹤（Pointer Tracking）

# \- 手勢停留觸發輔助按鈕

# \- 自動載入簡報圖片及頁數

# \- 獨立 Python 虛擬環境

# \- 一鍵環境安裝與服務啟動

# \- 服務就緒檢查（Readiness Check）

# 

# \## Technology Stack｜使用技術

# 

# | Layer | Technology |

# |---|---|

# | Web | ASP.NET Core MVC (.NET 8) |

# | Frontend | HTML, JavaScript, CSS |

# | Backend API | Python 3.12, FastAPI, Uvicorn |

# | AI Recognition | MediaPipe Hands |

# | Image Processing | OpenCV, NumPy |

# | Communication | HTTP REST API, JSON, Base64 |

# | Version Control | Git, Git Submodule |

# 

# \## System Architecture｜系統架構

# 

# ```mermaid

# flowchart TD

# &#x20;   A\[Client 攝影機] --> B\[Browser / Canvas]

# &#x20;   B -->|Base64 Image| C\[Python FastAPI]

# &#x20;   C --> D\[MediaPipe Hands]

# &#x20;   D --> E\[Gesture Detection]

# &#x20;   E -->|JSON Result| F\[Web Gesture Control]

# &#x20;   F --> G\[Slide Navigation]

# &#x20;   F --> H\[Pointer Tracking]

# &#x20;   F --> I\[Button Control]

# ```

# 

# \## Project Structure｜專案結構

# 

# ```text

# GesturePresentationDemo/

# ├── PythonMediapipe/

# ├── UserManagementWeb/

# ├── SetupDemo.bat

# ├── StartDemo.bat

# ├── .gitmodules

# └── README.md

# ```

# 

# 本專案使用 Git Submodule 管理兩個獨立專案：

# 

# \- \[PythonMediapipe](https://github.com/jack1048/PythonMediapipe)

# \- \[UserManagementWeb](https://github.com/jack1048/UserManagementWeb)

# 

# \## Requirements｜環境需求

# 

# \- Windows 10 / 11

# \- Python 3.12（開發測試版本：3.12.6）

# \- .NET 8 SDK

# \- Git

# \- Chrome 或 Edge 瀏覽器

# \- 攝影機

# \- 網路連線（首次下載與安裝使用）

# 

# 本 Demo 不需要安裝資料庫或 Visual Studio。

# 

# \## Installation｜安裝方式

# 

# \### 1. Clone Repository

# 

# ```powershell

# git clone --recurse-submodules https://github.com/jack1048/GesturePresentationDemo.git

# cd GesturePresentationDemo

# ```

# 

# 由於各 Repository 目前為 Private，

# 使用者需要具備相關 Repository 的存取權限。

# 

# \### 2. Setup Environment

# 

# 執行：

# 

# ```powershell

# .\\SetupDemo.bat

# ```

# 

# 此腳本將自動完成：

# 

# \- Git Submodule 初始化

# \- Python 虛擬環境建立

# \- Python 套件安裝

# \- .NET 專案依賴還原

# 

# 首次執行可能需要數分鐘。

# 

# \## Run Demo｜啟動展示

# 

# 執行：

# 

# ```powershell

# .\\StartDemo.bat

# ```

# 

# 系統將依序完成：

# 

# 1\. 啟動 Python FastAPI。

# 2\. 確認 Python API 就緒。

# 3\. 啟動 ASP.NET Core Web Server。

# 4\. 確認 Web Server 就緒。

# 5\. 自動開啟瀏覽器。

# 

# 請允許瀏覽器使用攝影機。

# 

# \## Service Endpoints｜服務位址

# 

# | Service | URL |

# |---|---|

# | Python API | http://127.0.0.1:8000 |

# | API Documentation | http://127.0.0.1:8000/docs |

# | Web Server | http://localhost:5291 |

# | Demo Page | http://localhost:5291/Gesture |

# 

# \## Gesture Controls｜手勢操作

# 

# | 操作 | 功能 |

# |---|---|

# | 張開手掌向左滑動 | 下一頁 |

# | 張開手掌向右滑動 | 上一頁 |

# | 握拳或手離開畫面 | 清除滑動追蹤狀態 |

# | 伸出食指 | 顯示紅色追蹤點 |

# | 食指停留於輔助按鈕約 1 秒 | 觸發按鈕 |

# | 滑鼠點擊全螢幕按鈕 | 切換全螢幕 |

# 

# \## Stop Demo｜關閉系統

# 

# 在 Python API 與 Web Server 的終端機視窗中，

# 分別按下 `Ctrl+C` 停止服務。

# 

# \## Current Limitations｜目前限制

# 

# \- 目前以單一主講者操作為主。

# \- 目前採用本機部署架構。

# \- 簡報須事先轉換為圖片。

# \- 瀏覽器全螢幕功能目前需透過滑鼠觸發。

# \- 手勢停留過久可能重複觸發輔助按鈕。

# \- 已完成開發電腦的整合部署測試，

# &#x20; 尚待其他電腦進行完整驗證。

# 

# \## Future Development｜未來規劃

# 

# \- 簡報上傳與自動圖片轉換

# \- 手勢辨識精度及穩定性優化

# \- 簡報重點標註功能

# \- 多使用者及主講者權限管理

# \- WebRTC 線上會議整合

# \- AR 人機互動應用

# 

# \## Project Status

# 

# MVP - Minimum Viable Product

# 

# \## Author

# 

# Jack Wang

