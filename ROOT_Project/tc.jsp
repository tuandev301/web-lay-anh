<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true" %>
    <%@ page import="java.util.List" %>
        <%@ page import="java.util.ArrayList" %>
            <%@ page import="java.net.URLEncoder" %>
            <%@ page import="Controller.tcController.ImageModel" %>

                <%! public String escapeHtml(String input) { if (input==null) return "" ; return
                    input.replace("&", "&amp;" ) .replace("<", "&lt;" ) .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#x27;");
                    }

                    public String escapeJs(String input) {
                    if (input == null) return "";
                    return input.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("'", "\\'")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r");
                    }
                    %>

                    <!DOCTYPE html>
                    <html lang="vi">

                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport"
                            content="width=device-width, initial-scale=1.0, maximum-scale=5.0, user-scalable=yes, viewport-fit=cover">
                        <meta name="referrer" content="no-referrer">

                        <title>Tuấn Photo — The House of Portraits | Chọn &amp; Tải Ảnh Drive</title>
                        <link rel="icon" href="assets/images/favicon.ico" type="image/x-icon">

                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
                        <link rel="stylesheet" href="assets/css/warm-sand.css?v=9">
                    </head>

                    <body class="warm-sand-body">

                        <!-- Crisp White Editorial Header Navigation (WEB Photo 1:1) -->
                        <header id="editorialNav" class="editorial-nav">
                            <div class="container header-inner">
                                <a class="brand-lockup" href="/">
                                    <span class="brand-wordmark">TUẤN PHOTO</span>
                                    <span class="brand-sub">The House of Portraits</span>
                                </a>

                                <nav class="nav-desktop">
                                    <a href="/" class="active">Trang chủ</a>
                                    <a href="#quy-trinh">Quy trình</a>
                                    <a href="https://web-photo-tuan.onrender.com/" target="_blank" rel="noopener">Thư viện Concept</a>
                                    <a href="https://zalo.me/0388520391" target="_blank" rel="noopener">Liên hệ Studio</a>
                                </nav>

                                <div class="d-flex align-items-center gap-2">
                                    <a href="https://zalo.me/0388520391" target="_blank" rel="noopener"
                                       class="account-pill-btn" title="Liên hệ Studio Tuấn Photo">
                                        <i class="bi bi-telephone"></i>
                                        <span>0388.520.391</span>
                                    </a>
                                </div>
                            </div>
                        </header>

                        <!-- Main Workspace Container -->
                        <main class="container portal-main">
                            <% String curId = (String) request.getAttribute("currentId"); if (curId == null) curId = "";
                               String curFilter = (String) request.getAttribute("currentFilter"); if (curFilter == null) curFilter = "";
                               String matchedAlbumName = (String) request.getAttribute("matchedAlbumName"); if (matchedAlbumName == null) matchedAlbumName = "";
                               Integer albumMaxObj = (Integer) request.getAttribute("albumMaxSelect");
                               int albumMaxSelectVal = (albumMaxObj != null) ? albumMaxObj : 0;
                               boolean hasCurrentAlbum = !curId.trim().isEmpty();
                            %>

                            <% if (hasCurrentAlbum) { %>
                                <!-- Active Album Editorial Header + Filter Form -->
                                <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4">
                                    <div>
                                        <p class="sec-eyebrow mb-1">Client Photo Delivery<%= albumMaxSelectVal > 0 ? " · Gói " + albumMaxSelectVal + " ảnh" : "" %></p>
                                        <h1 class="sec-heading mb-0" style="font-size: clamp(1.6rem, 2.8vw, 2.25rem);"><%= !matchedAlbumName.trim().isEmpty() ? escapeHtml(matchedAlbumName) : "Bộ Ảnh Google Drive" %></h1>
                                    </div>
                                    <a href="/" class="editorial-btn-outline" style="padding: 9px 16px;">
                                        &larr; Đổi link khác
                                    </a>
                                </div>

                                <div class="editorial-card mb-4 search-panel-box">
                                    <form action="tcController" method="get" id="searchForm">
                                        <div class="input-group w-100">
                                            <span class="input-group-text glass-input py-2">
                                                <i class="bi bi-search" style="color: var(--ws-bronze);"></i>
                                            </span>
                                            <input type="text" name="txtFilter" id="txtFilterInput"
                                                class="form-control glass-input py-2"
                                                placeholder="Tìm nhanh theo mã số ảnh (vd: 001, IMG_24, DSC)..."
                                                value="<%= escapeHtml(curFilter) %>">
                                            <button type="button" class="btn btn-outline-secondary glass-input"
                                                id="btnClearFilter" style="display:none; width:auto;" onclick="clearFilterText()" title="Xóa bộ lọc">
                                                <i class="bi bi-x-lg"></i>
                                            </button>
                                        </div>
                                        <% if (request.getParameter("picks") != null && !request.getParameter("picks").trim().isEmpty()) { %>
                                            <input type="hidden" name="picks" value="<%= escapeHtml(request.getParameter("picks")) %>">
                                        <% } %>
                                    </form>
                                </div>
                            <% } else { %>
                                <!-- Editorial Split Hero matching web-photo-tuan (hero photo + stamp + Drive link form) -->
                                <section class="about-grid" id="gioi-thieu">
                                    <div class="about-media">
                                        <div class="about-img-box">
                                            <img src="assets/images/hero-2.webp" alt="Chân dung Tuấn Photo Studio" fetchpriority="high">
                                        </div>
                                        <div class="about-floating-stamp">
                                            <span class="stamp-title">TUẤN PHOTO</span>
                                            <span class="stamp-sub">Since 2021 · Portraits</span>
                                        </div>
                                    </div>

                                    <div>
                                        <p class="sec-eyebrow">The House of Portraits · Smart Drive Delivery</p>
                                        <h1 class="sec-heading mb-3">
                                            Chọn &amp; nhận ảnh <span class="script-flourish">tinh tế</span> qua Drive
                                        </h1>
                                        <p style="color: var(--ws-muted); line-height: 1.78; margin-bottom: 24px; font-size: 0.96rem;">
                                            Dán đường link thư mục Google Drive hoặc mã Album do Tuấn Photo Studio cung cấp để xem ảnh độ nét cao, đánh dấu ảnh ưng ý, ghi chú retouch trực tiếp trên từng khung hình và chốt đơn nhanh chóng.
                                        </p>

                                        <div class="editorial-card p-4 mb-4">
                                            <form action="tcController" method="get" id="searchForm">
                                                <label for="txtLinkInput" style="display:block; font-size:11px; letter-spacing:0.16em; text-transform:uppercase; color:var(--ws-bronze); margin-bottom:8px; font-weight:600;">
                                                    Link thư mục hoặc mã Album Google Drive
                                                </label>
                                                <div class="d-flex flex-column flex-sm-row gap-2">
                                                    <input type="text" name="txtLink" id="txtLinkInput"
                                                        class="editorial-input"
                                                        placeholder="https://drive.google.com/drive/folders/..."
                                                        value="<%= escapeHtml(curId) %>">
                                                    <button type="submit" name="action" value="view" class="editorial-btn-primary">
                                                        Mở Album &rarr;
                                                    </button>
                                                </div>
                                                <% if (request.getParameter("picks") != null && !request.getParameter("picks").trim().isEmpty()) { %>
                                                    <input type="hidden" name="picks" value="<%= escapeHtml(request.getParameter("picks")) %>">
                                                <% } %>
                                            </form>
                                        </div>

                                        <a href="#quy-trinh" class="btn-text-link">
                                            Xem quy trình chọn ảnh 3 bước &rarr;
                                        </a>
                                    </div>
                                </section>
                            <% } %>

                            <% List<ImageModel> list = (List<ImageModel>) request.getAttribute("dsAnh");
                               if (list == null) list = new ArrayList<>();
                               if (!list.isEmpty()) {
                            %>
                                <script>
                                    var allImagesData = [
                                    <% for (int i = 0; i < list.size(); i++) {
                                        ImageModel img = list.get(i);
                                    %>
                                        {
                                            index: <%= i %>,
                                            name: "<%= escapeJs(img.name) %>",
                                            link: "<%= escapeJs(img.link) %>",
                                            thumbLink: "<%= escapeJs(img.thumbLink) %>",
                                            hdLink: "<%= escapeJs(img.hdLink) %>",
                                            cardId: "card-<%= i %>"
                                        }<%= (i < list.size() - 1) ? "," : "" %>
                                    <% } %>
                                    ];
                                </script>

                                <!-- Editorial Filter & Action Toolbar (Sharp 0px rectangular buttons) -->
                                <div class="editorial-card-soft mb-4 action-stat-bar">
                                    <div class="d-flex align-items-center gap-2 flex-wrap">
                                        <span class="ws-count-pill">
                                            <i class="bi bi-images"></i><b id="totalImgBadge"><%= list.size() %></b>&nbsp;ảnh
                                        </span>
                                        <button type="button" class="filter-pill-btn" onclick="toggleSelectAll()">
                                            <i class="bi bi-check-all"></i> Chọn tất cả
                                        </button>
                                        <button type="button" id="btnShowSelected" class="btn btn-sm btn-outline-info" onclick="toggleShowSelectedOnly()">
                                            <i class="bi bi-funnel me-1"></i> Xem ảnh đã chọn
                                        </button>
                                        <button type="button" id="btnShowNoted" class="btn btn-sm btn-outline-warning" onclick="toggleShowNotedOnly()" title="Chỉ hiển thị các ảnh có ghi chú dặn dò">
                                            <i class="bi bi-chat-left-dots me-1"></i> Ảnh có ghi chú <span id="badgeBtnShowNoted" class="badge bg-warning text-dark ms-1" style="display: none;">0</span>
                                        </button>
                                    </div>
                                    <div class="d-flex align-items-center gap-2 flex-wrap">
                                        <select id="gallerySortSelect" class="ws-select-clean" style="height: 36px; line-height: 34px; min-width: 145px; font-size: 0.74rem;" onchange="applyGallerySort(this.value)" title="Sắp xếp ảnh">
                                            <option value="default">Thứ tự gốc</option>
                                            <option value="name-asc">Tên A &rarr; Z</option>
                                            <option value="name-desc">Tên Z &rarr; A</option>
                                            <option value="selected-first">Đã chọn lên đầu</option>
                                        </select>
                                        <button type="button" id="btnCompareToolbar" class="filter-pill-btn" onclick="openCompareModal()" title="So sánh 2 ảnh cạnh nhau">
                                            <i class="bi bi-layout-split"></i> So sánh
                                        </button>
                                        <button type="button" id="btnDensity" class="filter-pill-btn" onclick="cycleGalleryDensity()" title="Đổi số cột hiển thị ảnh">
                                            <i class="bi bi-grid-3x3-gap"></i> <span id="densityLabel">4 cột</span>
                                        </button>
                                        <button type="button" id="btnDarkGallery" class="filter-pill-btn" onclick="toggleDarkGallery()" title="Bật/tắt nền tối soi ảnh">
                                            <i class="bi bi-moon"></i> <span class="d-none d-sm-inline">Nền tối</span>
                                        </button>
                                        <button type="button" id="btnShare" class="filter-pill-btn" onclick="shortenAndCopyLink()">
                                            <i class="bi bi-share"></i> Chia sẻ link
                                        </button>
                                        <form action="tcController" method="get" class="d-inline m-0" onsubmit="showClientToast('Đang gom &amp; nén toàn bộ album từ Google Drive, tệp .zip sẽ tải xuống sau ít giây...', 5500);">
                                            <input type="hidden" name="txtLink" value="<%= escapeHtml(curId) %>">
                                            <input type="hidden" name="txtFilter" value="<%= escapeHtml(curFilter) %>">
                                            <button type="submit" name="action" value="download" class="editorial-btn-primary" style="padding: 9px 16px;">
                                                <i class="bi bi-file-earmark-zip"></i> Tải Full ZIP
                                            </button>
                                        </form>
                                    </div>
                                </div>

                                <!-- Picks Banner (?picks=...) -->
                                <div id="picksBanner" class="editorial-card-soft mb-4 align-items-center justify-content-between gap-2" style="display: none;">
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="d-flex align-items-center justify-content-center" style="width: 34px; height: 34px; background: var(--ws-bronze); color: #fff; font-size: 15px; flex-shrink: 0;">
                                            <i class="bi bi-bookmark-check-fill"></i>
                                        </div>
                                        <div>
                                            <div class="fw-bold fs-6" style="color: var(--ws-ink);">Đang xem <span id="picksBannerCount" style="color: var(--ws-bronze-dark);" class="fw-bolder">0</span> ảnh đã chọn</div>
                                            <div class="small picks-banner-desc" style="color: var(--ws-muted);">Bấm ảnh để bỏ/thêm rồi bấm "Chốt lại" để cập nhật danh sách mới.</div>
                                        </div>
                                    </div>
                                    <div class="d-flex gap-2 ms-auto flex-shrink-0 flex-wrap">
                                        <button type="button" class="btn btn-sm btn-outline-warning" onclick="toggleCommentsDrawer()" id="btnBannerViewNotes" style="display: none;" title="Xem ghi chú của khách">
                                            <i class="bi bi-chat-left-text me-1"></i> Ghi chú (<span id="bannerNotesCount">0</span>)
                                        </button>
                                        <button type="button" class="btn btn-sm btn-outline-warning" onclick="toggleShowNotedOnly()" id="btnBannerFilterNoted" style="display: none;" title="Chỉ hiển thị các ảnh có ghi chú dặn dò">
                                            <i class="bi bi-funnel me-1"></i> Lọc ảnh ghi chú
                                        </button>
                                        <button type="button" class="filter-pill-btn" onclick="showAllPhotosFromBanner()" id="btnBannerShowAll" title="Xem tất cả">
                                            <i class="bi bi-grid"></i> Tất cả
                                        </button>
                                        <button type="button" class="editorial-btn-primary" style="padding: 8px 16px;" onclick="openOrderModal()">
                                            Chốt lại
                                        </button>
                                    </div>
                                </div>

                                <!-- Sharp 3:4 Editorial Portrait Grid (Density & Content-Visibility Optimized) -->
                                <div class="gallery-grid-wrap cols-d-4" id="galleryContainer">
                                    <div id="noSearchResultMsg" class="py-5 text-center" style="display: none;">
                                        <div class="editorial-card p-5 d-inline-block">
                                            <i class="bi bi-search fs-2 mb-2 d-block" style="color: var(--ws-bronze);"></i>
                                            <h5 class="font-editorial fw-bold" style="color: var(--ws-ink);">Không tìm thấy ảnh phù hợp</h5>
                                            <p class="small mb-0" style="color: var(--ws-muted);">Thử tìm bằng từ khóa hoặc mã số khác.</p>
                                        </div>
                                    </div>
                                    <% for (int i = 0; i < list.size(); i++) {
                                        ImageModel img = list.get(i);
                                        boolean isAboveFold = (i < 8);
                                    %>
                                        <div class="gallery-col-item" data-orig-idx="<%= i %>">
                                            <div class="photo-card" id="card-<%= i %>"
                                                data-name="<%= escapeHtml(img.name) %>"
                                                data-link="<%= escapeHtml(img.link) %>"
                                                data-thumb="<%= escapeHtml(img.thumbLink) %>"
                                                data-hd="<%= escapeHtml(img.hdLink) %>"
                                                onclick="openModalByIndex(<%= i %>)">

                                                <div class="img-wrapper">
                                                    <div class="skeleton-loader" id="skel-<%= i %>"></div>

                                                    <div class="btn-select-item"
                                                        onclick="toggleItemClick(event, this)" title="Chọn ảnh này">
                                                        <i class="bi bi-check-lg fw-bold"></i>
                                                    </div>

                                                    <div class="btn-quick-dl"
                                                        onclick="quickDownloadSingle(event, <%= i %>)"
                                                        title="Tải nhanh ảnh này">
                                                        <i class="bi bi-download"></i>
                                                    </div>

                                                    <div class="badge-card-note" id="card-note-badge-<%= i %>" style="display: none;" title="Ảnh có ghi chú">
                                                        <i class="bi bi-chat-left-dots"></i> Ghi chú
                                                    </div>

                                                    <img src="<%= img.thumbLink %>" class="gallery-img"
                                                        <%= isAboveFold ? "fetchpriority=\"high\"" : "loading=\"lazy\" decoding=\"async\"" %>
                                                        alt="<%= escapeHtml(img.name) %>"
                                                        onload="this.classList.add('loaded'); document.getElementById('skel-<%= i %>').style.display='none';"
                                                        onerror="handleThumbError(this)">
                                                </div>

                                                <div class="file-name">
                                                    <%= escapeHtml(img.name) %>
                                                </div>
                                            </div>
                                        </div>
                                    <% } %>
                                </div>

                                <!-- Floating Selection Dock -->
                                <div class="floating-bar" id="floatingBar">
                                    <div class="floating-bar-inner">
                                        <div class="floating-progress-track" id="floatingProgressTrack" style="display: none;">
                                            <div class="floating-progress-fill" id="floatingProgressFill"></div>
                                        </div>
                                        <div class="floating-bar-main">
                                            <div class="selected-info d-flex align-items-center">
                                                <span class="d-none d-sm-inline me-1">Đã chọn:</span>
                                                <span class="px-2 py-1 fw-bold fs-6 me-1" style="background: var(--ws-sand-300); color: var(--ws-ink);" id="selectedCount">0</span>
                                                <span id="floatingLimitBadge" class="limit-status-pill me-1" style="display: none;"></span>
                                                <span class="small" id="floatingUnitText" style="color: rgba(247, 244, 240, 0.78);">ảnh</span>
                                                <button type="button" class="btn btn-link p-0 ms-2 text-decoration-none" style="color: rgba(247, 244, 240, 0.7);" onclick="clearSelection()" title="Bỏ chọn tất cả">
                                                    <i class="bi bi-x-circle-fill" style="font-size: 1rem;"></i>
                                                </button>
                                            </div>

                                            <div class="btn-group-actions">
                                                <button type="button" id="btnCompareDock" class="btn btn-sm btn-outline-light btn-icon-mobile d-none d-md-inline-flex" onclick="openCompareModal()" title="So sánh 2 ảnh đã chọn">
                                                    <i class="bi bi-layout-split"></i>
                                                    <span class="ms-1 d-none d-md-inline">So sánh</span>
                                                </button>

                                                <button type="button" class="btn btn-sm btn-outline-light btn-icon-mobile" onclick="copyOrSearchString()" title="Sao chép cú pháp Windows Explorer (OR)">
                                                    <i class="bi bi-clipboard-check"></i>
                                                    <span class="ms-1 d-none d-md-inline">Copy mã OR</span>
                                                </button>

                                                <form action="tcController" method="post" id="downloadSelectedForm" class="d-inline m-0">
                                                    <input type="hidden" name="action" value="downloadSelected">
                                                    <input type="hidden" name="selectedData" id="hiddenDataInput">
                                                    <input type="hidden" name="folderIdForLog" value="<%= escapeHtml(curId) %>">
                                                    <button type="button" id="btnSubmitDownload" onclick="submitDownloadSelected()" class="btn btn-neo btn-primary-glow btn-icon-mobile" title="Tải các ảnh đã chọn">
                                                        <i id="dlBtnIcon" class="bi bi-download"></i>
                                                        <span id="dlBtnText" class="ms-1 d-none d-md-inline">Tải Đã Chọn</span>
                                                    </button>
                                                </form>

                                                <button type="button" class="btn-chot-order text-nowrap" onclick="openOrderModal()">
                                                    <i class="bi bi-check2-circle"></i> Chốt danh sách
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            <% } else if (hasCurrentAlbum) { %>
                                <div class="editorial-card text-center py-5 px-4">
                                    <div class="mb-3">
                                        <i class="bi bi-cloud-arrow-down" style="font-size: 46px; color: var(--ws-bronze);"></i>
                                    </div>
                                    <h2 class="font-editorial fs-3 mb-2" style="color: var(--ws-ink);">Chưa tải được danh sách ảnh từ Google Drive</h2>
                                    <p class="mx-auto mb-4" style="max-width: 520px; font-size: 0.94rem; color: var(--ws-muted);">
                                        Hệ thống Google Drive có thể phản hồi chậm hoặc đang khởi động. Vui lòng bấm <b>"Tải lại album ngay"</b> để hệ thống quét lại trực tiếp.
                                    </p>
                                    <div class="d-inline-flex flex-wrap justify-content-center gap-3">
                                        <a href="tcController?txtLink=<%= escapeHtml(curId) %>&action=view&refresh=true<%= (request.getParameter("picks") != null && !request.getParameter("picks").trim().isEmpty()) ? "&picks=" + URLEncoder.encode(request.getParameter("picks"), "UTF-8") : "" %>" class="editorial-btn-primary">
                                            <i class="bi bi-arrow-clockwise"></i> Tải lại album ngay
                                        </a>
                                        <a href="/" class="editorial-btn-outline">
                                            Về trang chủ
                                        </a>
                                    </div>
                                </div>
                            <% } else { %>
                                <!-- 3-Step Editorial Workflow matching WEB Photo -->
                                <section class="section-hairline" id="quy-trinh">
                                    <div class="mb-4">
                                        <p class="sec-eyebrow">Seamless Delivery</p>
                                        <h2 class="sec-heading">Quy Trình Chọn &amp; Tải Ảnh 3 Bước</h2>
                                    </div>
                                    <div class="workflow-steps-grid">
                                        <div class="workflow-step-card">
                                            <div class="sec-eyebrow">Bước 01</div>
                                            <h3 class="font-editorial mb-2" style="font-size: 1.35rem;">Dán Link Drive</h3>
                                            <p class="small mb-0" style="color: var(--ws-muted); line-height: 1.7;">
                                                Dán đường link thư mục Google Drive hoặc mã Album do Studio Tuấn Photo cung cấp vào khung phía trên.
                                            </p>
                                        </div>
                                        <div class="workflow-step-card">
                                            <div class="sec-eyebrow">Bước 02</div>
                                            <h3 class="font-editorial mb-2" style="font-size: 1.35rem;">Duyệt &amp; Ghi Chú</h3>
                                            <p class="small mb-0" style="color: var(--ws-muted); line-height: 1.7;">
                                                Chạm vào từng bức ảnh để xem lớn độ nét cao, đánh dấu ảnh ưng ý và nhập dặn dò chỉnh sửa ngay bên dưới ảnh.
                                            </p>
                                        </div>
                                        <div class="workflow-step-card">
                                            <div class="sec-eyebrow">Bước 03</div>
                                            <h3 class="font-editorial mb-2" style="font-size: 1.35rem;">Chốt Đơn Retouch</h3>
                                            <p class="small mb-0" style="color: var(--ws-muted); line-height: 1.7;">
                                                Bấm <b>"Chốt danh sách"</b> để đồng bộ mã ảnh về Studio hoặc gửi nhanh qua Zalo 0388.520.391.
                                            </p>
                                        </div>
                                    </div>
                                </section>
                            <% } %>
                        </main>

                        <!-- Global Editorial Footer matching WEB Photo -->
                        <footer class="global-footer">
                            <div class="container">
                                <div class="tuan-footer-grid">
                                    <div>
                                        <div class="brand-wordmark" style="color:#111827; font-size:1.5rem;">TUẤN PHOTO</div>
                                        <p style="font-size:11px; letter-spacing:0.24em; text-transform:uppercase; color:#6b5d4a; margin:6px 0 14px;">
                                            The House of Portraits · Since 2021
                                        </p>
                                        <p style="font-size:0.9rem; color:#4b5563; line-height:1.75; max-width:420px; margin:0;">
                                            Lưu giữ cảm xúc tinh tế qua từng khung hình chân dung, áo dài và ngoại cảnh. Hậu kỳ chỉn chu, bàn giao nhanh chóng qua Google Drive tốc độ cao.
                                        </p>
                                    </div>
                                    <div>
                                        <h4 style="font-size:12px; letter-spacing:0.18em; text-transform:uppercase; font-weight:600; color:#6b5d4a; margin-bottom:14px;">Hệ Thống</h4>
                                        <ul style="list-style:none; padding:0; margin:0; display:flex; flex-direction:column; gap:10px; font-size:0.9rem;">
                                            <li><a href="/">Trang chủ lọc ảnh</a></li>
                                            <li><a href="#quy-trinh">Quy trình 3 bước</a></li>
                                            <li><a href="https://web-photo-tuan.onrender.com/" target="_blank" rel="noopener">Thư viện Concept Tuấn Photo</a></li>
                                        </ul>
                                    </div>
                                    <div>
                                        <h4 style="font-size:12px; letter-spacing:0.18em; text-transform:uppercase; font-weight:600; color:#6b5d4a; margin-bottom:14px;">Liên Hệ Studio</h4>
                                        <ul style="list-style:none; padding:0; margin:0; display:flex; flex-direction:column; gap:10px; font-size:0.9rem; color:#374151;">
                                            <li><a href="tel:0388520391"><i class="bi bi-telephone me-2" style="color:#6b5d4a;"></i>0388.520.391 (Hotline / Zalo)</a></li>
                                            <li><a href="mailto:anhtuan30012005@gmail.com"><i class="bi bi-envelope me-2" style="color:#6b5d4a;"></i>anhtuan30012005@gmail.com</a></li>
                                            <li><i class="bi bi-geo-alt me-2" style="color:#6b5d4a;"></i>TP. Huế &amp; TP. Hồ Chí Minh</li>
                                        </ul>
                                    </div>
                                </div>
                                <div style="padding-top:20px; display:flex; flex-wrap:wrap; justify-content:space-between; gap:12px; font-size:11px; color:#6b7280; letter-spacing:0.12em; text-transform:uppercase;">
                                    <span>&copy; 2026 Tuấn Photo Studio. All rights reserved.</span>
                                    <span>Editorial Portrait Studio</span>
                                </div>
                            </div>
                        </footer>

                        <!-- Floating Right Contact Stack (Phone + Zalo + Scroll Top matching WEB Photo screenshot) -->
                        <div class="floating-action-stack">
                            <a href="tel:0388520391" class="floating-stack-btn" title="Gọi 0388.520.391" aria-label="Gọi hotline">
                                <i class="bi bi-telephone-fill" style="font-size: 16px;"></i>
                            </a>
                            <a href="https://zalo.me/0388520391" target="_blank" rel="noopener" class="floating-stack-btn" title="Nhắn Zalo Studio" aria-label="Nhắn Zalo">
                                <img src="assets/images/sidebar-zalo.png" alt="Zalo" style="width: 22px; height: 22px; object-fit: contain;">
                            </a>
                            <button type="button" class="floating-stack-top" onclick="window.scrollTo({top:0, behavior:'smooth'})" title="Lên đầu trang" aria-label="Lên đầu trang">
                                <i class="bi bi-arrow-up" style="font-size: 15px;"></i>
                            </button>
                        </div>

                        <!-- ==================================================== -->
                        <!-- DARKROOM INTERACTIVE VIEWER (PINCH TO ZOOM / SWIPE)  -->
                        <!-- ==================================================== -->
                        <div id="imgModal" class="image-modal">
                            <div class="modal-top-bar">
                                <div class="modal-title-info">
                                    <span class="modal-img-counter" id="modalCounter">1 / 1</span>
                                    <span class="modal-img-name" id="modalImgName">Tên ảnh.jpg</span>
                                </div>
                                <div class="modal-top-actions">
                                    <button type="button" class="btn-tool" onclick="openCompareFromViewer()" title="So sánh ảnh này cạnh ảnh khác">
                                        <i class="bi bi-layout-split"></i>
                                    </button>
                                    <span id="zoomBadge" class="modal-img-counter d-none d-sm-inline-block">100%</span>
                                    <button type="button" class="btn-tool" onclick="closeModal()" title="Đóng (Esc)">
                                        <i class="bi bi-x-lg"></i>
                                    </button>
                                </div>
                            </div>

                            <div class="modal-stage" id="modalTouchArea">
                                <div class="modal-nav-btn nav-prev" onclick="showPreviousImage(event)" title="Ảnh trước (Mũi tên trái)">
                                    <i class="bi bi-chevron-left"></i>
                                </div>
                                <div class="modal-nav-btn nav-next" onclick="showNextImage(event)" title="Ảnh sau (Mũi tên phải)">
                                    <i class="bi bi-chevron-right"></i>
                                </div>
                                <img class="modal-content-img" id="modalImgEl" alt="Preview Image">
                            </div>

                            <div class="modal-bottom-bar" onclick="event.stopPropagation()">
                                <div class="modal-note-box">
                                    <i class="bi bi-chat-left-dots me-2" style="color: var(--ws-sand-400);"></i>
                                    <input type="text" id="modalPhotoNoteInput" class="modal-note-input"
                                        placeholder="Ghi chú cho ảnh này (vd: xóa rác, ảnh cổng, bóp eo...)"
                                        oninput="handlePhotoNoteInput(this.value)">
                                    <button type="button" class="btn-clear-note" id="btnClearPhotoNote"
                                        onclick="clearCurrentPhotoNote()" title="Xóa ghi chú" style="display:none;">
                                        <i class="bi bi-x-circle-fill"></i>
                                    </button>
                                </div>
                                <div class="d-flex align-items-center justify-content-center gap-2 w-100">
                                    <button type="button" id="modalCheckBtn" class="btn btn-neo btn-outline-light flex-grow-1"
                                        onclick="toggleModalSelection()">
                                        <i class="bi bi-circle me-1"></i> Chọn
                                    </button>
                                    <button type="button" class="btn btn-neo btn-primary-glow flex-grow-1" onclick="downloadCurrentModalPhoto()">
                                        <i class="bi bi-download me-1"></i> Tải xuống
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- ==================================================== -->
                        <!-- SIDE-BY-SIDE COMPARE MODAL (#compareModal)           -->
                        <!-- ==================================================== -->
                        <div id="compareModal" class="compare-modal">
                            <div class="compare-header">
                                <div class="d-flex align-items-center gap-2">
                                    <i class="bi bi-layout-split" style="color: #A68A64; font-size: 1.1rem;"></i>
                                    <span class="font-editorial fs-5">So Sánh 2 Ảnh Cạnh Nhau</span>
                                </div>
                                <div class="d-flex align-items-center gap-2">
                                    <button type="button" class="filter-pill-btn py-1 px-2" style="background: #232323; border-color: #3A3A3A; color: #F4F1EC; font-size: 0.72rem;" onclick="selectBothCompare()">
                                        <i class="bi bi-check-all"></i> Chọn cả 2
                                    </button>
                                    <button type="button" class="btn-tool" onclick="closeCompareModal()" title="Đóng (Esc)">
                                        <i class="bi bi-x-lg"></i>
                                    </button>
                                </div>
                            </div>
                            <div class="compare-grid">
                                <div class="compare-pane" id="comparePane0">
                                    <div class="compare-pane-media">
                                        <button type="button" class="compare-nav prev" onclick="stepComparePane(0, -1)" title="Ảnh trước"><i class="bi bi-chevron-left"></i></button>
                                        <img id="compareImg0" src="" alt="Compare Left">
                                        <button type="button" class="compare-nav next" onclick="stepComparePane(0, 1)" title="Ảnh sau"><i class="bi bi-chevron-right"></i></button>
                                    </div>
                                    <div class="compare-pane-bar">
                                        <span class="compare-pane-name" id="compareName0">Ảnh 1</span>
                                        <button type="button" id="compareSelectBtn0" class="btn btn-sm btn-outline-light py-1 px-3" onclick="toggleCompareSelect(0)">
                                            Chọn
                                        </button>
                                    </div>
                                </div>
                                <div class="compare-pane" id="comparePane1">
                                    <div class="compare-pane-media">
                                        <button type="button" class="compare-nav prev" onclick="stepComparePane(1, -1)" title="Ảnh trước"><i class="bi bi-chevron-left"></i></button>
                                        <img id="compareImg1" src="" alt="Compare Right">
                                        <button type="button" class="compare-nav next" onclick="stepComparePane(1, 1)" title="Ảnh sau"><i class="bi bi-chevron-right"></i></button>
                                    </div>
                                    <div class="compare-pane-bar">
                                        <span class="compare-pane-name" id="compareName1">Ảnh 2</span>
                                        <button type="button" id="compareSelectBtn1" class="btn btn-sm btn-outline-light py-1 px-3" onclick="toggleCompareSelect(1)">
                                            Chọn
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div id="wsClientToast" class="ws-client-toast"></div>

                        <!-- Order Confirmation Modal (Sharp Editorial Surface) -->
                        <div id="orderModal" class="custom-modal-backdrop" onclick="closeOrderModal(event)">
                            <div class="custom-modal-box" onclick="event.stopPropagation()">
                                <div class="d-flex justify-content-between align-items-center pb-3 mb-3" style="border-bottom: 1px solid var(--ws-divider);">
                                    <h5 class="m-0 font-editorial d-flex align-items-center gap-2 fs-4" style="color: var(--ws-ink);">
                                        <i class="bi bi-check2-circle fs-4" style="color: var(--ws-bronze);"></i>
                                        <span id="orderModalTitle">Chốt danh sách ảnh chọn</span>
                                    </h5>
                                    <button type="button" class="btn-tool" style="width:32px; height:32px;" onclick="closeOrderModal()">
                                        <i class="bi bi-x-lg"></i>
                                    </button>
                                </div>

                                <div class="p-3 mb-3" style="background: var(--ws-sand-200); border: 1px solid var(--ws-divider);">
                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                        <span class="small" style="color: var(--ws-muted);">Tổng số ảnh đã chọn:</span>
                                        <span class="fw-bold px-3 py-1 fs-6" style="background: var(--ws-ink); color: var(--ws-cream);" id="modalSelectedCountBadge">0 ảnh</span>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center">
                                        <span class="small" style="color: var(--ws-muted);">Số ảnh có kèm ghi chú:</span>
                                        <span class="fw-semibold small" style="color: var(--ws-bronze-dark);" id="modalNotedCountBadge">0 ảnh</span>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small fw-semibold" style="color: var(--ws-ink);">Họ và tên của bạn <span class="text-danger">*</span></label>
                                    <input type="text" id="orderClientName" class="form-control glass-input" placeholder="Ví dụ: Chị Lan Anh, Anh Tuấn...">
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small fw-semibold" style="color: var(--ws-ink);">Số điện thoại / Zalo <span class="text-danger">*</span></label>
                                    <input type="tel" id="orderClientPhone" class="form-control glass-input" placeholder="Để Studio liên hệ khi làm xong ảnh...">
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small fw-semibold" style="color: var(--ws-ink);">Dặn dò chung cho toàn bộ Album (Tùy chọn)</label>
                                    <textarea id="orderGeneralNote" class="form-control glass-input" rows="2" placeholder="Ví dụ: Chỉnh màu phong cách tự nhiên, gửi ảnh trước thứ 7..."></textarea>
                                </div>

                                <div class="mb-3">
                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                        <label class="form-label small mb-0 fw-semibold" style="color: var(--ws-muted);">Mã tìm kiếm danh sách ảnh (Chuẩn Windows):</label>
                                        <button type="button" class="btn btn-link btn-sm p-0 text-decoration-none fw-semibold" style="color: var(--ws-bronze-dark);" onclick="copyModalOrString()">
                                            <i class="bi bi-clipboard me-1"></i> Sao chép mã
                                        </button>
                                    </div>
                                    <div class="p-2" style="background: var(--ws-sand-200); border: 1px solid var(--ws-divider); font-family: var(--font-mono); font-size: 0.78rem; color: var(--ws-bronze-dark); max-height: 70px; overflow-y: auto;" id="modalOrCodePreview">
                                        vlam_001 OR vlam_002
                                    </div>
                                </div>

                                <div class="pt-2 d-flex flex-column gap-2">
                                    <button type="button" id="btnConfirmOrderSubmit" class="editorial-btn-primary w-100 py-3" onclick="submitOrderConfirmation()">
                                        <i class="bi bi-send"></i> Xác nhận chốt &amp; Gửi cho Studio
                                    </button>
                                    <button type="button" id="btnConfirmZaloSubmit" class="editorial-btn-outline w-100 py-2" onclick="sendOrderViaZalo()">
                                        <i class="bi bi-chat-dots"></i> Gửi qua Zalo cho Studio (0388.520.391)
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- Floating Notes Button & Drawer (Bottom Left so Right Stack stays clean) -->
                        <div id="floatingCommentWrapper" class="floating-comment-wrapper">
                            <button type="button" id="btnFloatingComments" class="btn-floating-comments" onclick="toggleCommentsDrawer()" title="Xem ghi chú &amp; dặn dò của khách">
                                <i class="bi bi-chat-heart-fill"></i>
                                <span id="floatingCommentBadge" class="comment-badge" style="display: none;">0</span>
                            </button>
                        </div>

                        <div id="floatingCommentsPanel" class="floating-comments-panel" style="display: none;">
                            <div class="comments-panel-header">
                                <div class="d-flex align-items-center gap-2">
                                    <div class="comments-panel-icon">
                                        <i class="bi bi-chat-left-text-fill"></i>
                                    </div>
                                    <div>
                                        <h6 class="comments-panel-title mb-0">Ghi Chú &amp; Dặn Dò</h6>
                                        <div class="comments-panel-subtitle" id="commentsPanelSubtitle">Khách hàng</div>
                                    </div>
                                </div>
                                <button type="button" class="btn-hide-panel" onclick="toggleCommentsDrawer()" title="Cất bảng này đi">
                                    <i class="bi bi-chevron-down"></i> <span>Cất đi</span>
                                </button>
                            </div>

                            <div class="comments-panel-body" id="commentsPanelBody">
                                <div id="panelGeneralNoteBox" class="panel-section-box" style="display: none;">
                                    <div class="section-label">
                                        <i class="bi bi-pin-angle-fill me-1"></i> Dặn dò chung của khách:
                                    </div>
                                    <div class="section-content" id="panelGeneralNoteText"></div>
                                </div>

                                <div class="d-flex justify-content-between align-items-center mt-1">
                                    <span class="small fw-bold" style="color: var(--ws-muted);">
                                        <i class="bi bi-camera-fill me-1" style="color: var(--ws-bronze);"></i> Ghi chú từng ảnh (<span id="panelNotesCount" style="color: var(--ws-bronze-dark);">0</span>):
                                    </span>
                                    <div class="d-flex gap-1">
                                        <button type="button" class="btn-copy-notes-sm" onclick="toggleShowNotedOnly(); toggleCommentsDrawer();" title="Lọc chỉ hiển thị các ảnh này trên lưới">
                                            <i class="bi bi-funnel-fill"></i> Lọc trên lưới
                                        </button>
                                        <button type="button" class="btn-copy-notes-sm" onclick="copyAllCommentsText()" title="Sao chép toàn bộ ghi chú">
                                            <i class="bi bi-clipboard"></i> Copy
                                        </button>
                                    </div>
                                </div>

                                <div id="panelPhotoNotesList" class="panel-notes-list"></div>
                            </div>
                        </div>
                        <!-- ==================================================== -->
                        <!-- SCRIPTS -->
                        <!-- ==================================================== -->
                        <script>
                            // --- CẤU HÌNH & TRẠNG THÁI ---
                            const FOLDER_ID = "<%= escapeJs(curId) %>";
                            const STORAGE_KEY = "selected_photos_" + FOLDER_ID;
                            const NOTES_STORAGE_KEY = "photo_notes_" + FOLDER_ID;
                            const STUDIO_ZALO_PHONE = "0388520391";
                            const STUDIO_SCRIPT_URL = "https://script.google.com/macros/s/AKfycbziBHUHWExJRpDh4Y_SSPNtMjl9NPaM80nql9nRwakg3TViR4dXy4EeCD9GS_9nkV1m/exec";
                            const SERVER_ALBUM_LIMIT = <%= albumMaxSelectVal %>;
                            let ALBUM_MAX_LIMIT = SERVER_ALBUM_LIMIT;
                            let hasWarnedOverLimit = false;
                            const hdPreloadCache = new Set();

                            let selectedItems = new Set();
                            let photoNotes = {};
                            let currentImageIndex = 0;
                            let isShowingSelectedOnly = false;
                            let isShowingNotedOnly = false;

                            let currentClientName = "";
                            let currentClientPhone = "";
                            let currentGeneralNote = "";
                            let currentOrderId = "";

                            let serverMatchedOrder = null;
                            <%
                                String matchedOrderJson = (String) request.getAttribute("matchedOrderJson");
                                if (matchedOrderJson != null && !matchedOrderJson.trim().isEmpty()) {
                            %>
                            try {
                                serverMatchedOrder = <%= matchedOrderJson %>;
                            } catch (e) {
                                console.warn("Lỗi đọc đơn từ máy chủ:", e);
                            }
                            <% } %>

                            // Hàm an toàn mã hóa HTML và JavaScript trên trình duyệt (client-side)
                            function escapeHtml(str) {
                                if (str === null || str === undefined) return "";
                                return String(str)
                                    .replace(/&/g, "&amp;")
                                    .replace(/</g, "&lt;")
                                    .replace(/>/g, "&gt;")
                                    .replace(/"/g, "&quot;")
                                    .replace(/'/g, "&#039;");
                            }

                            function escapeJs(str) {
                                if (str === null || str === undefined) return "";
                                return String(str)
                                    .replace(/\\/g, "\\\\")
                                    .replace(/'/g, "\\'")
                                    .replace(/"/g, "\\\"")
                                    .replace(/\n/g, "\\n")
                                    .replace(/\r/g, "\\r");
                            }

                            // Chuẩn hóa tên ảnh (bỏ đuôi, bỏ dấu cách thừa để so sánh chuẩn xác)
                            function cleanPhotoName(n) {
                                if (!n && n !== 0) return '';
                                return decodeURIComponent(String(n)).trim().toLowerCase().replace(/\.[a-zA-Z0-9]{2,5}$/, '');
                            }

                            // Tra cứu ghi chú của ảnh (hỗ trợ cả tìm chính xác hoặc không phân biệt hoa thường/đuôi file)
                            function getNoteForPhoto(photoName) {
                                if (!photoName || !photoNotes) return "";
                                if (photoNotes[photoName]) return photoNotes[photoName];
                                const cleanTarget = cleanPhotoName(photoName);
                                for (let k in photoNotes) {
                                    if (cleanPhotoName(k) === cleanTarget) {
                                        return photoNotes[k];
                                    }
                                }
                                return "";
                            }

                            // --- QUẢN LÝ GHI CHÚ ẢNH (PHOTO NOTES) ---
                            function loadNotesFromStorage() {
                                try {
                                    const saved = localStorage.getItem(NOTES_STORAGE_KEY);
                                    if (saved) {
                                        photoNotes = JSON.parse(saved) || {};
                                    }
                                } catch (e) {
                                    photoNotes = {};
                                }
                                updateAllCardNoteBadges();
                            }

                            function saveNotesToStorage() {
                                try {
                                    if (Object.keys(photoNotes).length === 0) {
                                        localStorage.removeItem(NOTES_STORAGE_KEY);
                                    } else {
                                        localStorage.setItem(NOTES_STORAGE_KEY, JSON.stringify(photoNotes));
                                    }
                                } catch (e) {}
                                updateAllCardNoteBadges();
                                updateFloatingCommentUI();
                            }

                            function updateAllCardNoteBadges() {
                                if (typeof allImagesData === 'undefined') return;
                                allImagesData.forEach((img, idx) => {
                                    const badge = document.getElementById("card-note-badge-" + idx);
                                    if (badge) {
                                        const note = getNoteForPhoto(img.name);
                                        const hasNote = note && note.trim().length > 0;
                                        badge.style.display = hasNote ? "inline-flex" : "none";
                                    }
                                });
                            }

                            // Khởi tạo và hợp nhất dữ liệu đơn chọn ảnh (từ Server hoặc LocalStorage)
                            function initOrderData() {
                                let order = serverMatchedOrder;
                                if (!order) {
                                    try {
                                        const localSaved = localStorage.getItem("latest_submitted_order_" + FOLDER_ID);
                                        if (localSaved) order = JSON.parse(localSaved);
                                    } catch(e) {}
                                }
                                if (order) {
                                    currentClientName = order.clientName || "";
                                    currentClientPhone = order.clientPhone || "";
                                    currentGeneralNote = order.generalNote || "";
                                    currentOrderId = order.orderId || "";

                                    // Điền sẵn vào form
                                    const nameEl = document.getElementById("orderClientName");
                                    const phoneEl = document.getElementById("orderClientPhone");
                                    const genNoteEl = document.getElementById("orderGeneralNote");
                                    if (nameEl && !nameEl.value && currentClientName) nameEl.value = currentClientName;
                                    if (phoneEl && !phoneEl.value && currentClientPhone) phoneEl.value = currentClientPhone;
                                    if (genNoteEl && !genNoteEl.value && currentGeneralNote) genNoteEl.value = currentGeneralNote;

                                    // Đồng bộ ghi chú ảnh của khách
                                    let oNotes = order.notes;
                                    if (typeof oNotes === 'string') {
                                        try { oNotes = JSON.parse(oNotes); } catch(e) { oNotes = {}; }
                                    }
                                    if (oNotes && typeof oNotes === 'object') {
                                        for (let k in oNotes) {
                                            if (oNotes[k] && String(oNotes[k]).trim().length > 0) {
                                                photoNotes[k] = String(oNotes[k]).trim();
                                            }
                                        }
                                        saveNotesToStorage();
                                updateFloatingCommentUI();
                                    }
                                }
                                updateAllCardNoteBadges();
                                updateFloatingCommentUI();
                            }

                            // Cập nhật giao diện Nút tròn nổi & Khung chi tiết Comment
                            function updateFloatingCommentUI() {
                                try {
                                    let noteKeys = [];
                                    if (photoNotes && typeof photoNotes === 'object') {
                                        noteKeys = Object.keys(photoNotes).filter(k => photoNotes[k] && String(photoNotes[k]).trim().length > 0);
                                    }
                                    const hasGenNote = currentGeneralNote && currentGeneralNote.trim().length > 0;
                                    const totalCount = noteKeys.length + (hasGenNote ? 1 : 0);

                                    // 1. Cập nhật Badge trên nút tròn nổi
                                    const btn = document.getElementById("btnFloatingComments");
                                    const badge = document.getElementById("floatingCommentBadge");
                                    if (badge) {
                                        badge.innerText = totalCount;
                                        badge.style.display = totalCount > 0 ? "flex" : "none";
                                    }
                                    if (btn) {
                                        if (totalCount > 0) {
                                            btn.classList.add("has-notes");
                                            btn.title = "Xem " + totalCount + " ghi chú & dặn dò của khách";
                                        } else {
                                            btn.classList.remove("has-notes");
                                            btn.title = "Ghi chú & dặn dò (Bấm để xem)";
                                        }
                                    }

                                    // 2. Cập nhật nút trên Banner phía trên (nếu có)
                                    const bannerNotesBtn = document.getElementById("btnBannerViewNotes");
                                    const bannerNotesCount = document.getElementById("bannerNotesCount");
                                    if (bannerNotesBtn && bannerNotesCount) {
                                        bannerNotesCount.innerText = totalCount;
                                        bannerNotesBtn.style.display = totalCount > 0 ? "inline-flex" : "none";
                                    }

                                    // 2b. Cập nhật các nút Lọc ảnh ghi chú (dành cho thợ & admin)
                                    const showNotedBtn = document.getElementById("btnShowNoted");
                                    const badgeBtnShowNoted = document.getElementById("badgeBtnShowNoted");
                                    const bannerFilterNoted = document.getElementById("btnBannerFilterNoted");

                                    if (badgeBtnShowNoted) {
                                        badgeBtnShowNoted.innerText = noteKeys.length;
                                        badgeBtnShowNoted.style.display = noteKeys.length > 0 ? "inline-block" : "none";
                                    }
                                    if (showNotedBtn) {
                                        showNotedBtn.title = noteKeys.length > 0 ? ("Chỉ hiển thị " + noteKeys.length + " ảnh có ghi chú dặn dò") : "Chưa có ảnh nào có ghi chú";
                                    }
                                    if (bannerFilterNoted) {
                                        bannerFilterNoted.style.display = noteKeys.length > 0 ? "inline-flex" : "none";
                                        if (!isShowingNotedOnly) {
                                            bannerFilterNoted.innerHTML = '<i class="bi bi-funnel me-1"></i> Lọc ảnh ghi chú (' + noteKeys.length + ')';
                                        }
                                    }

                                    // 3. Cập nhật nội dung bên trong Panel nổi
                                    const subtitleEl = document.getElementById("commentsPanelSubtitle");
                                    if (subtitleEl) {
                                        let sub = "";
                                        if (currentClientName) sub += "Khách: " + currentClientName;
                                        if (currentClientPhone) sub += (sub ? " • " : "") + currentClientPhone;
                                        if (currentOrderId) sub += (sub ? " • " : "") + "#" + currentOrderId;
                                        subtitleEl.innerText = sub || "Ghi chú cho album này";
                                    }

                                    const genBox = document.getElementById("panelGeneralNoteBox");
                                    const genText = document.getElementById("panelGeneralNoteText");
                                    if (genBox && genText) {
                                        if (hasGenNote) {
                                            genBox.style.display = "block";
                                            genText.innerText = currentGeneralNote.trim();
                                        } else {
                                            genBox.style.display = "none";
                                        }
                                    }

                                    const pCountEl = document.getElementById("panelNotesCount");
                                    if (pCountEl) pCountEl.innerText = noteKeys.length;

                                    const listEl = document.getElementById("panelPhotoNotesList");
                                    if (listEl) {
                                        if (noteKeys.length === 0 && !hasGenNote) {
                                            listEl.innerHTML = `
                                                <div class="text-center py-4 text-secondary">
                                                    <i class="bi bi-chat-square-dots fs-3 d-block mb-2 text-info opacity-50"></i>
                                                    <div class="small text-white">Chưa có ghi chú nào cho album này.</div>
                                                    <div class="text-white-50" style="font-size: 0.72rem; margin-top: 4px;">Bấm vào từng ảnh để để lại ghi chú dặn dò.</div>
                                                </div>
                                            `;
                                        } else if (noteKeys.length === 0) {
                                            listEl.innerHTML = `
                                                <div class="text-center py-3 text-secondary">
                                                    <div class="small text-white-50">Không có ghi chú riêng cho từng tấm ảnh.</div>
                                                </div>
                                            `;
                                        } else {
                                            let html = "";
                                            noteKeys.forEach(k => {
                                                const comment = photoNotes[k];
                                                const cleanName = cleanPhotoName(k);
                                                html += '<div class="panel-note-item" onclick="openPhotoByName(\'' + escapeJs(k) + '\')" title="Bấm để mở xem ảnh này">'
                                                    + '<div class="panel-note-item-top">'
                                                    + '<span class="panel-note-photo-name"><i class="bi bi-image text-info"></i> ' + escapeHtml(k) + '</span>'
                                                    + '<span class="panel-note-action-hint"><i class="bi bi-box-arrow-up-right"></i> Xem ảnh</span>'
                                                    + '</div>'
                                                    + '<div class="panel-note-text">"' + escapeHtml(comment) + '"</div>'
                                                    + '</div>';
                                            });
                                            listEl.innerHTML = html;
                                        }
                                    }
                                } catch (e) {
                                    console.warn("Lỗi updateFloatingCommentUI:", e);
                                }
                            }

                            // Đóng / Mở Bảng Comment nổi (Cất đi bất kỳ lúc nào)
                            function toggleCommentsDrawer() {
                                const panel = document.getElementById("floatingCommentsPanel");
                                if (!panel) return;
                                const isShowing = (panel.style.display !== "none" && panel.style.display !== "");
                                if (isShowing) {
                                    panel.style.display = "none";
                                } else {
                                    updateFloatingCommentUI();
                                    panel.style.display = "flex";
                                }
                            }

                            // Mở modal xem ngay bức ảnh theo tên từ danh sách comment
                            function openPhotoByName(name) {
                                if (!name || typeof allImagesData === 'undefined') return;
                                const cleanTarget = cleanPhotoName(name);
                                let foundIdx = -1;
                                for (let i = 0; i < allImagesData.length; i++) {
                                    if (cleanPhotoName(allImagesData[i].name) === cleanTarget || allImagesData[i].name === name) {
                                        foundIdx = i;
                                        break;
                                    }
                                }
                                if (foundIdx !== -1) {
                                    const card = document.getElementById("card-" + foundIdx);
                                    if (card) {
                                        const col = card.closest('.gallery-col-item, .col-6, .col-md-4, .col-lg-3, .col-lg-2');
                                        if (col && col.classList.contains('d-none')) {
                                            col.classList.remove('d-none');
                                        }
                                        try { card.scrollIntoView({ behavior: 'smooth', block: 'center' }); } catch(e) {}
                                    }
                                    openModalByIndex(foundIdx);
                                } else {
                                    alert("Ảnh " + name + " không nằm trong danh sách đang tải.");
                                }
                            }

                            // Sao chép toàn bộ nội dung ghi chú & dặn dò
                            async function copyAllCommentsText() {
                                let lines = [];
                                if (currentClientName || currentClientPhone) {
                                    lines.push("👤 Khách hàng: " + (currentClientName || "") + (currentClientPhone ? " - SĐT: " + currentClientPhone : ""));
                                }
                                if (currentOrderId) {
                                    lines.push("🆔 Mã đơn: #" + currentOrderId);
                                }
                                if (currentGeneralNote && currentGeneralNote.trim()) {
                                    lines.push("📝 Dặn dò chung: " + currentGeneralNote.trim());
                                }
                                if (photoNotes) {
                                    const keys = Object.keys(photoNotes).filter(k => photoNotes[k] && photoNotes[k].trim());
                                    if (keys.length > 0) {
                                        lines.push("📸 Ghi chú từng ảnh (" + keys.length + " ảnh):");
                                        keys.forEach(k => {
                                            lines.push("• " + k + ": " + photoNotes[k].trim());
                                        });
                                    }
                                }
                                const fullText = lines.join("\n");
                                if (!fullText.trim()) {
                                    alert("Chưa có ghi chú nào để sao chép!");
                                    return;
                                }
                                try {
                                    await navigator.clipboard.writeText(fullText);
                                    alert("✅ Đã sao chép toàn bộ ghi chú:\n\n" + fullText);
                                } catch(e) {
                                    prompt("Sao chép ghi chú bên dưới:", fullText);
                                }
                            }

                            // --- ZOOM & PAN ENGINE (CHUẨN GOOGLE DRIVE) ---
                            let scale = 1;
                            let minScale = 1;
                            let maxScale = 5;
                            let posX = 0;
                            let posY = 0;
                            let isDragging = false;
                            let startX = 0;
                            let startY = 0;
                            let initialDistance = 0;
                            let initialScale = 1;
                            let isPinching = false;
                            let touchStartX = 0;
                            let touchStartY = 0;
                            let lastTapTime = 0;

                            const modalStage = document.getElementById('modalTouchArea');
                            const modalImg = document.getElementById('modalImgEl');
                            const zoomBadge = document.getElementById('zoomBadge');

                            document.addEventListener("DOMContentLoaded", function () {
                                const urlParams = new URLSearchParams(window.location.search);
                                const picks = urlParams.get('picks');

                                try { loadSelectionFromStorage(); } catch (e) { console.warn("Lỗi loadSelectionFromStorage:", e); }
                                try { loadNotesFromStorage(); } catch (e) { console.warn("Lỗi loadNotesFromStorage:", e); }
                                try { initOrderData(); } catch (e) { console.warn("Lỗi initOrderData:", e); }

                                // Đọc danh sách ảnh được chia sẻ qua URL (?picks=...)
                                try {
                                    if (picks && typeof allImagesData !== 'undefined') {
                                        // Xóa lựa chọn cũ trên máy để hiển thị chuẩn xác 100% danh sách ảnh từ link này
                                        selectedItems.clear();
                                        document.querySelectorAll('.photo-card.selected').forEach(c => c.classList.remove('selected'));

                                        const rawTokens = picks.split(/\s*,+\s*|\s+or\s+/i).map(p => p.trim()).filter(Boolean);
                                        const pickedCleanSet = new Set(rawTokens.map(p => cleanPhotoName(p)).filter(Boolean));
                                        const pickedRawSet = new Set(rawTokens.map(p => decodeURIComponent(String(p)).trim().toLowerCase()).filter(Boolean));
                                        
                                        let matchCount = 0;
                                        allImagesData.forEach(imgData => {
                                            const raw = String(imgData.name || '').trim().toLowerCase();
                                            const clean = cleanPhotoName(imgData.name);
                                            if (pickedCleanSet.has(clean) || pickedRawSet.has(raw)) {
                                                const card = document.getElementById(imgData.cardId);
                                                if (card) {
                                                    selectCard(card);
                                                    matchCount++;
                                                }
                                            }
                                        });

                                        if (matchCount > 0) {
                                            const banner = document.getElementById('picksBanner');
                                            if (banner) {
                                                banner.style.display = 'flex';
                                                const countBadge = document.getElementById('picksBannerCount');
                                                if (countBadge) countBadge.innerText = matchCount;
                                            }
                                            // Tự động chuyển sang chế độ xem riêng các ảnh đã chọn
                                            setTimeout(() => {
                                                if (!isShowingSelectedOnly) {
                                                    toggleShowSelectedOnly();
                                                }
                                            }, 100);
                                        }
                                    }
                                } catch (e) {
                                    console.warn("Lỗi xử lý picks từ URL:", e);
                                }

                                try { initGalleryUxControls(); } catch (e) { console.warn("Lỗi initGalleryUxControls:", e); }
                                try { updateFloatingBar(); } catch (e) { console.warn("Lỗi updateFloatingBar:", e); }
                                try { initZoomAndGestures(); } catch (e) { console.warn("Lỗi initZoomAndGestures:", e); }
                                try { initKeyboardShortcuts(); } catch (e) { console.warn("Lỗi initKeyboardShortcuts:", e); }
                                try { initClientSideSearch(); } catch (e) { console.warn("Lỗi initClientSideSearch:", e); }

                                // Tự động làm gọn thanh địa chỉ trên trình duyệt thành link sạch https://.../?id=...
                                if (FOLDER_ID && window.history && window.history.replaceState) {
                                    try {
                                        let cleanPath = window.location.pathname.replace(/\/tcController\/?$/, '/');
                                        if (cleanPath === '') cleanPath = '/';
                                        let newSearch = '?id=' + encodeURIComponent(FOLDER_ID);
                                        if (picks) newSearch += '&picks=' + encodeURIComponent(picks);
                                        const curOid = urlParams.get('orderId');
                                        if (curOid) newSearch += '&orderId=' + encodeURIComponent(curOid);
                                        const curLim = urlParams.get('limit');
                                        if (curLim) newSearch += '&limit=' + encodeURIComponent(curLim);
                                        window.history.replaceState(null, '', cleanPath + newSearch);
                                    } catch (e) {
                                        console.warn("Lỗi cập nhật URL:", e);
                                    }
                                }

                                // Bấm ra ngoài để cất bảng ghi chú nổi (nếu đang mở)
                                document.addEventListener("click", function(e) {
                                    const panel = document.getElementById("floatingCommentsPanel");
                                    const btn = document.getElementById("btnFloatingComments");
                                    const bannerBtn = document.getElementById("btnBannerViewNotes");
                                    if (!panel || panel.style.display === "none") return;
                                    if (panel.contains(e.target) || (btn && btn.contains(e.target)) || (bannerBtn && bannerBtn.contains(e.target))) {
                                        return;
                                    }
                                    panel.style.display = "none";
                                });
                            });

                            // ====================================================
                            // CÁC HÀM XỬ LÝ ZOOM & GESTURE (PINCH-TO-ZOOM / PAN / WHEEL)
                            // ====================================================
                            function initZoomAndGestures() {
                                if (!modalStage || !modalImg) return;

                                // 1. Phóng to thu nhỏ bằng con lăn chuột (Mouse Wheel)
                                modalStage.addEventListener('wheel', function (e) {
                                    if (!document.getElementById("imgModal").classList.contains("show")) return;
                                    e.preventDefault();

                                    const rect = modalImg.getBoundingClientRect();
                                    const mouseX = e.clientX - (rect.left + rect.width / 2);
                                    const mouseY = e.clientY - (rect.top + rect.height / 2);

                                    const zoomFactor = e.deltaY < 0 ? 1.2 : 0.833;
                                    let newScale = scale * zoomFactor;
                                    newScale = Math.min(Math.max(newScale, minScale), maxScale);

                                    if (newScale !== scale) {
                                        if (newScale <= 1.05) {
                                            resetZoom();
                                        } else {
                                            // Zoom tương đối theo vị trí con trỏ chuột
                                            posX = posX - (mouseX / scale) * (newScale - scale);
                                            posY = posY - (mouseY / scale) * (newScale - scale);
                                            scale = newScale;
                                            clampPosition();
                                            applyTransform();
                                        }
                                    }
                                }, { passive: false });

                                // 2. Kéo rê ảnh bằng chuột (Mouse Drag khi scale > 1)
                                modalStage.addEventListener('mousedown', function (e) {
                                    if (e.button !== 0) return;
                                    if (scale > 1) {
                                        isDragging = true;
                                        startX = e.clientX - posX;
                                        startY = e.clientY - posY;
                                        modalImg.style.cursor = 'grabbing';
                                    }
                                });

                                window.addEventListener('mousemove', function (e) {
                                    if (isDragging && scale > 1) {
                                        posX = e.clientX - startX;
                                        posY = e.clientY - startY;
                                        clampPosition();
                                        applyTransform();
                                    }
                                });

                                window.addEventListener('mouseup', function () {
                                    if (isDragging) {
                                        isDragging = false;
                                        if (modalImg) modalImg.style.cursor = scale > 1 ? 'grab' : 'default';
                                    }
                                });

                                // 3. Pinch-to-zoom (2 ngón tay) & Swipe / Pan (1 ngón tay) trên điện thoại
                                modalStage.addEventListener('touchstart', function (e) {
                                    if (e.touches.length === 2) {
                                        // Chụm 2 ngón tay để zoom
                                        isPinching = true;
                                        isDragging = false;
                                        initialDistance = Math.hypot(
                                            e.touches[0].clientX - e.touches[1].clientX,
                                            e.touches[0].clientY - e.touches[1].clientY
                                        );
                                        initialScale = scale;
                                    } else if (e.touches.length === 1) {
                                        isPinching = false;
                                        touchStartX = e.touches[0].clientX;
                                        touchStartY = e.touches[0].clientY;
                                        startX = e.touches[0].clientX - posX;
                                        startY = e.touches[0].clientY - posY;
                                        if (scale > 1) {
                                            isDragging = true;
                                        }
                                    }
                                }, { passive: false });

                                modalStage.addEventListener('touchmove', function (e) {
                                    if (e.touches.length === 2 && isPinching) {
                                        e.preventDefault();
                                        const currentDist = Math.hypot(
                                            e.touches[0].clientX - e.touches[1].clientX,
                                            e.touches[0].clientY - e.touches[1].clientY
                                        );
                                        let newScale = initialScale * (currentDist / initialDistance);
                                        newScale = Math.min(Math.max(newScale, minScale), maxScale);
                                        scale = newScale;
                                        clampPosition();
                                        applyTransform();
                                    } else if (e.touches.length === 1 && isDragging && scale > 1) {
                                        e.preventDefault();
                                        posX = e.touches[0].clientX - startX;
                                        posY = e.touches[0].clientY - startY;
                                        clampPosition();
                                        applyTransform();
                                    }
                                }, { passive: false });

                                modalStage.addEventListener('touchend', function (e) {
                                    if (e.touches.length === 0) {
                                        if (isPinching) {
                                            isPinching = false;
                                            if (scale <= 1.05) {
                                                resetZoom();
                                            } else {
                                                clampPosition();
                                                applyTransform();
                                            }
                                        }
                                        if (isDragging) {
                                            isDragging = false;
                                        }

                                        // Chuyển ảnh bằng vuốt (Swipe) nếu không zoom (scale === 1)
                                        if (scale <= 1) {
                                            const touchEndX = e.changedTouches[0].clientX;
                                            const touchEndY = e.changedTouches[0].clientY;
                                            const diffX = touchEndX - touchStartX;
                                            const diffY = touchEndY - touchStartY;
                                            if (Math.abs(diffX) > 45 && Math.abs(diffX) > Math.abs(diffY)) {
                                                if (diffX > 0) showPreviousImage();
                                                else showNextImage();
                                            } else if (diffY > 80 && Math.abs(diffY) > Math.abs(diffX) * 1.5) {
                                                // Vuốt dọc xuống để đóng nhanh modal xem ảnh trên điện thoại
                                                closeModal();
                                            }
                                        }

                                        // Xử lý nhấp đúp (Double-tap để phóng to 2.5x hoặc reset) HOẶC chạm 1 lần (Single-tap để ẩn/hiện thanh công cụ)
                                        const now = Date.now();
                                        const touchEndX = e.changedTouches[0].clientX;
                                        const touchEndY = e.changedTouches[0].clientY;
                                        const diffX = touchEndX - touchStartX;
                                        const diffY = touchEndY - touchStartY;

                                        if (now - lastTapTime < 300) {
                                            if (tapTimer) {
                                                clearTimeout(tapTimer);
                                                tapTimer = null;
                                            }
                                            handleDoubleTap(touchEndX, touchEndY);
                                        } else {
                                            if (Math.abs(diffX) < 12 && Math.abs(diffY) < 12) {
                                                if (tapTimer) clearTimeout(tapTimer);
                                                tapTimer = setTimeout(() => {
                                                    toggleModalUI();
                                                    tapTimer = null;
                                                }, 280);
                                            }
                                        }
                                        lastTapTime = now;
                                    }
                                });

                                // Nhấp chuột 1 lần vào vùng ảnh trên Desktop để ẩn/hiện thanh công cụ
                                let tapTimer = null;
                                modalStage.addEventListener('click', function (e) {
                                    if (e.target.closest('.modal-top-bar') || e.target.closest('.modal-bottom-bar') || e.target.closest('.modal-nav-btn')) return;
                                    if (isDragging) return;
                                    if (tapTimer) clearTimeout(tapTimer);
                                    tapTimer = setTimeout(() => {
                                        toggleModalUI();
                                        tapTimer = null;
                                    }, 260);
                                });

                                // Nhấp đúp chuột trên Desktop để phóng to
                                modalImg.addEventListener('dblclick', function (e) {
                                    if (tapTimer) {
                                        clearTimeout(tapTimer);
                                        tapTimer = null;
                                    }
                                    handleDoubleTap(e.clientX, e.clientY);
                                });
                            }

                            function handleDoubleTap(clientX, clientY) {
                                if (scale > 1) {
                                    resetZoom();
                                } else {
                                    zoomTo(2.5);
                                }
                            }

                            function zoomStep(delta) {
                                let newScale = scale + delta;
                                newScale = Math.min(Math.max(newScale, minScale), maxScale);
                                if (newScale <= 1.05) {
                                    resetZoom();
                                } else {
                                    scale = newScale;
                                    clampPosition();
                                    applyTransform();
                                }
                            }

                            function zoomTo(targetScale) {
                                scale = Math.min(Math.max(targetScale, minScale), maxScale);
                                if (scale <= 1.05) {
                                    resetZoom();
                                } else {
                                    clampPosition();
                                    applyTransform();
                                }
                            }

                            function resetZoom() {
                                scale = 1;
                                posX = 0;
                                posY = 0;
                                applyTransform();
                            }

                            function clampPosition() {
                                if (!modalImg) return;
                                const imgWidth = modalImg.offsetWidth * scale;
                                const imgHeight = modalImg.offsetHeight * scale;
                                const stageWidth = modalStage.offsetWidth;
                                const stageHeight = modalStage.offsetHeight;

                                const maxTranslateX = Math.max(0, (imgWidth - stageWidth) / 2);
                                const maxTranslateY = Math.max(0, (imgHeight - stageHeight) / 2);

                                posX = Math.min(Math.max(posX, -maxTranslateX), maxTranslateX);
                                posY = Math.min(Math.max(posY, -maxTranslateY), maxTranslateY);
                            }

                            function applyTransform() {
                                if (!modalImg) return;
                                modalImg.style.transform = "translate3d(" + posX + "px, " + posY + "px, 0) scale(" + scale + ")";
                                modalImg.style.cursor = scale > 1 ? "grab" : "default";
                                if (zoomBadge) {
                                    zoomBadge.innerText = Math.round(scale * 100) + "%";
                                }
                            }

                            // ====================================================
                            // CÁC HÀM XỬ LÝ MODAL XEM ẢNH & HIỂN THỊ
                            // ====================================================
                            function openModalByIndex(index) {
                                if (index < 0 || index >= allImagesData.length) return;
                                currentImageIndex = index;
                                resetZoom();
                                document.getElementById("imgModal").classList.remove("ui-hidden");
                                updateModalView();
                                document.getElementById("imgModal").classList.add("show");
                                document.body.style.overflow = "hidden";
                            }

                            function toggleModalUI() {
                                const modal = document.getElementById("imgModal");
                                if (!modal) return;
                                modal.classList.toggle("ui-hidden");
                            }

                            function fitModalImage(naturalW, naturalH) {
                                const modalImgEl = document.getElementById("modalImgEl");
                                const modalStage = document.getElementById("modalTouchArea");
                                if (!modalStage || !modalImgEl) return;
                                const stageW = modalStage.clientWidth || window.innerWidth;
                                const stageH = modalStage.clientHeight || window.innerHeight;
                                const maxW = stageW * 0.96;
                                const maxH = stageH * 0.94;
                                
                                if (naturalW && naturalH && naturalW > 0 && naturalH > 0) {
                                    const imgRatio = naturalW / naturalH;
                                    const targetRatio = maxW / maxH;
                                    if (imgRatio > targetRatio) {
                                        // Ảnh ngang: bung full theo chiều ngang tối đa
                                        modalImgEl.style.width = Math.round(maxW) + "px";
                                        modalImgEl.style.height = Math.round(maxW / imgRatio) + "px";
                                    } else {
                                        // Ảnh dọc: bung full theo chiều cao tối đa
                                        modalImgEl.style.height = Math.round(maxH) + "px";
                                        modalImgEl.style.width = Math.round(maxH * imgRatio) + "px";
                                    }
                                }
                            }

                            window.addEventListener('resize', function () {
                                const modal = document.getElementById("imgModal");
                                const modalImgEl = document.getElementById("modalImgEl");
                                if (modal && modal.classList.contains("show") && modalImgEl && modalImgEl.naturalWidth) {
                                    fitModalImage(modalImgEl.naturalWidth, modalImgEl.naturalHeight);
                                    clampPosition();
                                    applyTransform();
                                }
                            });

                            function updateModalView() {
                                const imgData = allImagesData[currentImageIndex];
                                const modalImgEl = document.getElementById("modalImgEl");
                                const nameTxt = document.getElementById("modalImgName");
                                const counterTxt = document.getElementById("modalCounter");
                                const dlBtn = document.getElementById("modalDownloadBtn");

                                resetZoom();
                                nameTxt.innerText = imgData.name;
                                counterTxt.innerText = (currentImageIndex + 1) + " / " + allImagesData.length;

                                // Khóa kích thước hiển thị vừa vặn khung nhìn ngay tức thì (0ms)
                                const cardImg = document.querySelector("#" + imgData.cardId + " .gallery-img");
                                if (cardImg && cardImg.naturalWidth && cardImg.naturalHeight) {
                                    fitModalImage(cardImg.naturalWidth, cardImg.naturalHeight);
                                } else if (modalImgEl.naturalWidth && modalImgEl.naturalHeight) {
                                    fitModalImage(modalImgEl.naturalWidth, modalImgEl.naturalHeight);
                                }

                                // 1. Nạp ngay ảnh thumbnail đã có trong cache để hiển thị tức thì full màn hình (0ms)
                                let previewUrl = (imgData.thumbLink || "").replace(/-c(?=$|[?&])/, "");
                                modalImgEl.src = previewUrl || imgData.thumbLink;
                                modalImgEl.onload = function () {
                                    fitModalImage(this.naturalWidth, this.naturalHeight);
                                };

                                // 2. Tải ngầm ảnh độ nét cao (HD) rồi chuyển sang mượt mà không làm lệch 1 pixel
                                const highResUrl = imgData.hdLink || imgData.link;
                                hdPreloadCache.add(highResUrl);
                                const hdPreload = new Image();
                                hdPreload.src = highResUrl;
                                hdPreload.onload = function () {
                                    if (allImagesData[currentImageIndex].name === imgData.name) {
                                        modalImgEl.src = highResUrl;
                                        fitModalImage(this.naturalWidth, this.naturalHeight);
                                    }
                                };
                                preloadAdjacentImages(currentImageIndex);

                                // Link tải 1 ảnh trực tiếp nếu có
                                if (dlBtn) {
                                    dlBtn.href = "tcController?action=downloadOne&name=" + encodeURIComponent(imgData.name) + "&url=" + encodeURIComponent(imgData.link);
                                }
                                updateModalCheckButtonState();

                                // Cập nhật ô ghi chú cho ảnh hiện tại
                                const noteInput = document.getElementById("modalPhotoNoteInput");
                                const clearBtn = document.getElementById("btnClearPhotoNote");
                                const currentNote = getNoteForPhoto(imgData.name);
                                if (noteInput) {
                                    noteInput.value = currentNote;
                                }
                                if (clearBtn) {
                                    clearBtn.style.display = (currentNote && currentNote.trim()) ? "block" : "none";
                                }
                            }

                            function closeModal() {
                                document.getElementById("imgModal").classList.remove("show");
                                document.getElementById("imgModal").classList.remove("ui-hidden");
                                document.body.style.overflow = "auto";
                                resetZoom();
                                setTimeout(() => { 
                                    const modalImgEl = document.getElementById("modalImgEl");
                                    if (modalImgEl) {
                                        modalImgEl.src = ""; 
                                        modalImgEl.style.width = "";
                                        modalImgEl.style.height = "";
                                    }
                                }, 250);
                            }

                            function showNextImage(event) {
                                if (event) event.stopPropagation();
                                if (currentImageIndex < allImagesData.length - 1) {
                                    currentImageIndex++;
                                    updateModalView();
                                }
                            }

                            function showPreviousImage(event) {
                                if (event) event.stopPropagation();
                                if (currentImageIndex > 0) {
                                    currentImageIndex--;
                                    updateModalView();
                                }
                            }

                            function toggleModalSelection() {
                                const imgData = allImagesData[currentImageIndex];
                                const card = document.getElementById(imgData.cardId);
                                if (card) {
                                    toggleCardSelection(card);
                                    updateModalCheckButtonState();
                                }
                            }

                            function updateModalCheckButtonState() {
                                const imgData = allImagesData[currentImageIndex];
                                const card = document.getElementById(imgData.cardId);
                                const btn = document.getElementById('modalCheckBtn');
                                if (!btn) return;
                                if (card && card.classList.contains('selected')) {
                                    btn.className = "btn btn-neo btn-primary-glow";
                                    btn.innerHTML = '<i class="bi bi-check-circle-fill me-1"></i> Đã chọn';
                                } else {
                                    btn.className = "btn btn-neo btn-outline-light";
                                    btn.innerHTML = '<i class="bi bi-circle me-1"></i> Chọn';
                                }
                            }

                            // Tự động thử lại khi tải thumbnail bị Google bóp băng thông
                            function handleThumbError(imgEl) {
                                let retries = parseInt(imgEl.getAttribute('data-retries') || '0', 10);
                                if (retries < 3) {
                                    imgEl.setAttribute('data-retries', retries + 1);
                                    setTimeout(() => {
                                        let originalSrc = imgEl.src.split('&_r=')[0];
                                        imgEl.src = originalSrc + (originalSrc.includes('?') ? '&' : '?') + '_r=' + (retries + 1);
                                    }, 1200 * (retries + 1));
                                }
                            }

                            function downloadCurrentModalPhoto() {
                                const imgData = allImagesData[currentImageIndex];
                                window.location.href = "tcController?action=downloadOne&name=" + encodeURIComponent(imgData.name) + "&url=" + encodeURIComponent(imgData.link);
                            }

                            function quickDownloadSingle(event, index) {
                                event.stopPropagation();
                                const imgData = allImagesData[index];
                                window.location.href = "tcController?action=downloadOne&name=" + encodeURIComponent(imgData.name) + "&url=" + encodeURIComponent(imgData.link);
                            }

                            // ====================================================
                            // BÀN PHÍM PHÍM TẮT (KEYBOARD SHORTCUTS)
                            // ====================================================
                            function initKeyboardShortcuts() {
                                document.addEventListener('keydown', function (event) {
                                    // Bỏ qua toàn bộ phím tắt nếu người dùng đang nhập liệu trong ô input/textarea/editable
                                    const tag = (event.target && event.target.tagName) ? event.target.tagName.toUpperCase() : '';
                                    if (tag === 'INPUT' || tag === 'TEXTAREA' || (event.target && event.target.isContentEditable)) {
                                        return;
                                    }

                                    const cmpEl = document.getElementById("compareModal");
                                    if (cmpEl && cmpEl.classList.contains("show")) {
                                        if (event.key === "Escape") closeCompareModal();
                                        return;
                                    }
                                    const isModalOpen = document.getElementById("imgModal").classList.contains("show");
                                    if (!isModalOpen) return;

                                    if (event.key === "Escape") closeModal();
                                    if (event.key === "ArrowLeft") showPreviousImage();
                                    if (event.key === "ArrowRight") showNextImage();
                                    if (event.key === " " || event.code === "Space") {
                                        event.preventDefault();
                                        toggleModalSelection();
                                    }
                                    if (event.key === "+" || event.key === "=") zoomStep(0.25);
                                    if (event.key === "-" || event.key === "_") zoomStep(-0.25);
                                    if (event.key === "0") resetZoom();
                                });
                            }

                            // ====================================================
                            // QUẢN LÝ CHỌN ẢNH & TẢI THEO PHONG CÁCH GOOGLE DRIVE
                            // ====================================================
                            function toggleItemClick(event, btnElement) {
                                event.stopPropagation();
                                toggleCardSelection(btnElement.closest('.photo-card'));
                            }

                            function toggleCardSelection(card) {
                                if (!card) return;
                                const imgName = card.getAttribute('data-name');
                                const hasNote = imgName && photoNotes[imgName] && photoNotes[imgName].trim();

                                if (card.classList.contains('selected')) {
                                    // KHÓA BỎ CHỌN: Nếu ảnh đang có ghi chú riêng thì bắt buộc phải chọn!
                                    if (hasNote) {
                                        alert("⚠️ Ảnh \"" + getCleanPhotoName(imgName) + "\" đang có ghi chú: \"" + photoNotes[imgName].trim() + "\".\n\nẢnh có ghi chú dặn dò Studio thì bắt buộc phải chọn! Nếu bạn không muốn chọn ảnh này nữa, vui lòng xóa ghi chú của ảnh trước nhé.");
                                        return;
                                    }
                                    card.classList.remove('selected');
                                    selectedItems.delete(card);
                                } else {
                                    card.classList.add('selected');
                                    selectedItems.add(card);
                                    if (ALBUM_MAX_LIMIT > 0 && selectedItems.size > ALBUM_MAX_LIMIT && !hasWarnedOverLimit) {
                                        hasWarnedOverLimit = true;
                                        showClientToast("Bạn đã chọn " + selectedItems.size + "/" + ALBUM_MAX_LIMIT + " ảnh (vượt +" + (selectedItems.size - ALBUM_MAX_LIMIT) + " ảnh chọn thêm ngoài gói).", 4200);
                                    }
                                }
                                updateFloatingBar();
                                saveSelectionToStorage();
                                if (isShowingSelectedOnly) {
                                    if (!card.classList.contains('selected')) {
                                        const col = card.closest('.col-6') || card.parentElement;
                                        if (col) col.classList.add('d-none');
                                    }
                                    const countBadge = document.getElementById('totalImgBadge');
                                    if (countBadge) countBadge.innerText = selectedItems.size;
                                    const bannerCount = document.getElementById('picksBannerCount');
                                    if (bannerCount) bannerCount.innerText = selectedItems.size;
                                }
                            }

                            function selectCard(card) {
                                if (!card.classList.contains('selected')) {
                                    card.classList.add('selected');
                                    selectedItems.add(card);
                                    if (ALBUM_MAX_LIMIT > 0 && selectedItems.size > ALBUM_MAX_LIMIT && !hasWarnedOverLimit) {
                                        hasWarnedOverLimit = true;
                                        showClientToast("Bạn đã chọn " + selectedItems.size + "/" + ALBUM_MAX_LIMIT + " ảnh (vượt +" + (selectedItems.size - ALBUM_MAX_LIMIT) + " ảnh chọn thêm ngoài gói).", 4200);
                                    }
                                    saveSelectionToStorage();
                                }
                            }

                            function toggleSelectAll() {
                                const cards = document.querySelectorAll('.photo-card');
                                if (cards.length === 0) return;

                                const visibleCards = Array.from(cards).filter(c => !c.closest('div').classList.contains('d-none'));
                                const targetCards = visibleCards.length > 0 ? visibleCards : cards;
                                const allSelected = targetCards.every(c => c.classList.contains('selected'));

                                targetCards.forEach(card => {
                                    if (allSelected) {
                                        card.classList.remove('selected');
                                        selectedItems.delete(card);
                                    } else {
                                        if (!card.classList.contains('selected')) {
                                            card.classList.add('selected');
                                            selectedItems.add(card);
                                        }
                                    }
                                });
                                updateFloatingBar();
                                if (document.getElementById("imgModal").classList.contains("show")) updateModalCheckButtonState();
                                saveSelectionToStorage();
                            }

                            function clearSelection() {
                                document.querySelectorAll('.photo-card.selected').forEach(c => c.classList.remove('selected'));
                                selectedItems.clear();
                                updateFloatingBar();
                                if (document.getElementById("imgModal").classList.contains("show")) updateModalCheckButtonState();
                                saveSelectionToStorage();
                                if (isShowingSelectedOnly) toggleShowSelectedOnly();
                            }

                            // Cập nhật giao diện thanh tải nổi (Floating Bar) + tiến độ gói ảnh
                            function updateFloatingBar() {
                                const bar = document.getElementById('floatingBar');
                                if (!bar) return;
                                const count = selectedItems.size;
                                document.getElementById('selectedCount').innerText = count;

                                const limitBadge = document.getElementById('floatingLimitBadge');
                                const progTrack = document.getElementById('floatingProgressTrack');
                                const progFill = document.getElementById('floatingProgressFill');
                                const unitText = document.getElementById('floatingUnitText');

                                if (ALBUM_MAX_LIMIT > 0) {
                                    if (progTrack && progFill) {
                                        progTrack.style.display = 'block';
                                        const pct = Math.min(100, Math.round((count / ALBUM_MAX_LIMIT) * 100));
                                        progFill.style.width = pct + '%';
                                        progFill.className = 'floating-progress-fill' + (count > ALBUM_MAX_LIMIT ? ' is-over' : (count === ALBUM_MAX_LIMIT ? ' is-full' : ''));
                                    }
                                    if (limitBadge) {
                                        limitBadge.style.display = 'inline-block';
                                        if (count > ALBUM_MAX_LIMIT) {
                                            limitBadge.className = 'limit-status-pill is-over me-1';
                                            limitBadge.innerText = '/ ' + ALBUM_MAX_LIMIT + ' (+' + (count - ALBUM_MAX_LIMIT) + ')';
                                        } else {
                                            limitBadge.className = 'limit-status-pill me-1';
                                            limitBadge.innerText = '/ ' + ALBUM_MAX_LIMIT;
                                        }
                                    }
                                    if (unitText) unitText.style.display = 'none';
                                } else {
                                    if (progTrack) progTrack.style.display = 'none';
                                    if (limitBadge) limitBadge.style.display = 'none';
                                    if (unitText) unitText.style.display = 'inline';
                                }

                                const dlIcon = document.getElementById('dlBtnIcon');
                                const dlText = document.getElementById('dlBtnText');
                                const dlBtn = document.getElementById('btnSubmitDownload');

                                if (count === 1) {
                                    dlIcon.className = "bi bi-download me-2";
                                    dlText.innerText = "Tải 1 ảnh (Trực tiếp)";
                                    dlBtn.className = "btn btn-neo btn-primary-glow btn-icon-mobile text-nowrap";
                                } else {
                                    dlIcon.className = "bi bi-file-earmark-zip-fill me-2";
                                    dlText.innerText = "Tải " + count + " ảnh (Nén ZIP)";
                                    dlBtn.className = "btn btn-neo btn-success-glow btn-icon-mobile text-nowrap";
                                }

                                if (count > 0) bar.classList.add('active');
                                else bar.classList.remove('active');
                            }

                            // Gửi form tải ảnh đã chọn
                            function submitDownloadSelected() {
                                if (selectedItems.size === 0) return;

                                let dataString = "";
                                selectedItems.forEach(card => {
                                    let name = card.getAttribute('data-name');
                                    let link = card.getAttribute('data-link');
                                    if (link) dataString += name + "###SEP###" + link + "###ROW###";
                                });

                                const btn = document.getElementById('btnSubmitDownload');
                                if (btn) {
                                    btn.disabled = true;
                                    setTimeout(() => { btn.disabled = false; }, 4000);
                                }
                                showClientToast("Đang gom & nén " + selectedItems.size + " ảnh từ Google Drive, tệp sẽ tải xuống sau ít giây...", 5000);

                                document.getElementById('hiddenDataInput').value = dataString;
                                document.getElementById('downloadSelectedForm').submit();
                            }

                            let clientToastTimer = null;
                            function showClientToast(msg, durationMs = 3200) {
                                const el = document.getElementById('wsClientToast');
                                if (!el) return;
                                el.innerText = msg;
                                el.classList.add('show');
                                if (clientToastTimer) clearTimeout(clientToastTimer);
                                clientToastTimer = setTimeout(() => el.classList.remove('show'), durationMs);
                            }

                            function preloadAdjacentImages(idx) {
                                if (typeof allImagesData === 'undefined' || !allImagesData.length) return;
                                [idx + 1, idx - 1].forEach(nIdx => {
                                    if (nIdx >= 0 && nIdx < allImagesData.length) {
                                        const url = allImagesData[nIdx].hdLink || allImagesData[nIdx].thumbLink;
                                        if (url && !hdPreloadCache.has(url)) {
                                            hdPreloadCache.add(url);
                                            const img = new Image();
                                            img.src = url;
                                        }
                                    }
                                });
                            }

                            function initGalleryUxControls() {
                                const urlParams = new URLSearchParams(window.location.search);
                                const urlLimit = parseInt(urlParams.get('limit') || '0', 10);
                                if (urlLimit > 0) ALBUM_MAX_LIMIT = urlLimit;

                                if (localStorage.getItem('dark_gallery_mode') === '1') {
                                    document.body.classList.add('dark-gallery');
                                    const darkBtn = document.getElementById('btnDarkGallery');
                                    if (darkBtn) {
                                        darkBtn.classList.add('active');
                                        darkBtn.innerHTML = '<i class="bi bi-sun"></i> <span class="d-none d-sm-inline">Nền sáng</span>';
                                    }
                                }
                                applySavedDensity();
                            }

                            function toggleDarkGallery() {
                                const isDark = document.body.classList.toggle('dark-gallery');
                                localStorage.setItem('dark_gallery_mode', isDark ? '1' : '0');
                                const darkBtn = document.getElementById('btnDarkGallery');
                                if (darkBtn) {
                                    darkBtn.classList.toggle('active', isDark);
                                    darkBtn.innerHTML = isDark
                                        ? '<i class="bi bi-sun"></i> <span class="d-none d-sm-inline">Nền sáng</span>'
                                        : '<i class="bi bi-moon"></i> <span class="d-none d-sm-inline">Nền tối</span>';
                                }
                            }

                            const desktopDensities = [4, 6, 3];
                            const mobileDensities = [2, 3];
                            function applySavedDensity() {
                                const grid = document.getElementById('galleryContainer');
                                const lbl = document.getElementById('densityLabel');
                                if (!grid) return;
                                const isMob = window.innerWidth <= 768;
                                grid.classList.remove('cols-d-3', 'cols-d-4', 'cols-d-6', 'cols-m-2', 'cols-m-3');
                                if (isMob) {
                                    const mCols = parseInt(localStorage.getItem('gallery_density_mobile') || '2', 10);
                                    const val = mobileDensities.includes(mCols) ? mCols : 2;
                                    grid.classList.add('cols-m-' + val);
                                    if (lbl) lbl.innerText = val + ' cột';
                                } else {
                                    const dCols = parseInt(localStorage.getItem('gallery_density_desktop') || '4', 10);
                                    const val = desktopDensities.includes(dCols) ? dCols : 4;
                                    grid.classList.add('cols-d-' + val);
                                    if (lbl) lbl.innerText = val + ' cột';
                                }
                            }

                            function cycleGalleryDensity() {
                                const isMob = window.innerWidth <= 768;
                                if (isMob) {
                                    const cur = parseInt(localStorage.getItem('gallery_density_mobile') || '2', 10);
                                    const next = mobileDensities[(mobileDensities.indexOf(cur) + 1) % mobileDensities.length];
                                    localStorage.setItem('gallery_density_mobile', String(next));
                                } else {
                                    const cur = parseInt(localStorage.getItem('gallery_density_desktop') || '4', 10);
                                    const next = desktopDensities[(desktopDensities.indexOf(cur) + 1) % desktopDensities.length];
                                    localStorage.setItem('gallery_density_desktop', String(next));
                                }
                                applySavedDensity();
                            }

                            const naturalCollator = new Intl.Collator('vi', { numeric: true, sensitivity: 'base' });
                            function applyGallerySort(mode) {
                                const grid = document.getElementById('galleryContainer');
                                if (!grid) return;
                                const cols = Array.from(grid.querySelectorAll(':scope > .gallery-col-item'));
                                cols.sort((a, b) => {
                                    if (mode === 'default') {
                                        return parseInt(a.getAttribute('data-orig-idx'), 10) - parseInt(b.getAttribute('data-orig-idx'), 10);
                                    }
                                    const cardA = a.querySelector('.photo-card');
                                    const cardB = b.querySelector('.photo-card');
                                    const nameA = cardA ? (cardA.getAttribute('data-name') || '') : '';
                                    const nameB = cardB ? (cardB.getAttribute('data-name') || '') : '';
                                    if (mode === 'selected-first') {
                                        const selA = cardA && cardA.classList.contains('selected') ? 1 : 0;
                                        const selB = cardB && cardB.classList.contains('selected') ? 1 : 0;
                                        if (selA !== selB) return selB - selA;
                                        return parseInt(a.getAttribute('data-orig-idx'), 10) - parseInt(b.getAttribute('data-orig-idx'), 10);
                                    }
                                    return mode === 'name-desc'
                                        ? naturalCollator.compare(nameB, nameA)
                                        : naturalCollator.compare(nameA, nameB);
                                });
                                cols.forEach(c => grid.appendChild(c));
                            }

                            let compareIndices = [0, 1];
                            function openCompareFromViewer() {
                                closeModal();
                                openCompareModal(currentImageIndex);
                            }

                            function openCompareModal(anchorIdx) {
                                if (typeof allImagesData === 'undefined' || allImagesData.length < 2) {
                                    showClientToast("Album cần ít nhất 2 ảnh để so sánh!", 2600);
                                    return;
                                }
                                if (typeof anchorIdx === 'number' && anchorIdx >= 0) {
                                    compareIndices = [anchorIdx, (anchorIdx + 1) % allImagesData.length];
                                } else {
                                    const selIdx = [];
                                    selectedItems.forEach(c => {
                                        const m = c.id.match(/card-(\d+)/);
                                        if (m) selIdx.push(parseInt(m[1], 10));
                                    });
                                    if (selIdx.length >= 2) {
                                        compareIndices = [selIdx[0], selIdx[1]];
                                    } else if (selIdx.length === 1) {
                                        compareIndices = [selIdx[0], (selIdx[0] + 1) % allImagesData.length];
                                    } else {
                                        compareIndices = [0, 1];
                                    }
                                }
                                renderComparePane(0);
                                renderComparePane(1);
                                const modal = document.getElementById('compareModal');
                                if (modal) {
                                    modal.classList.add('show');
                                    document.body.style.overflow = 'hidden';
                                }
                            }

                            function closeCompareModal() {
                                const modal = document.getElementById('compareModal');
                                if (modal) modal.classList.remove('show');
                                document.body.style.overflow = 'auto';
                            }

                            function renderComparePane(pane) {
                                const idx = compareIndices[pane];
                                const imgData = allImagesData[idx];
                                if (!imgData) return;
                                const imgEl = document.getElementById('compareImg' + pane);
                                const nameEl = document.getElementById('compareName' + pane);
                                const btnEl = document.getElementById('compareSelectBtn' + pane);
                                const paneEl = document.getElementById('comparePane' + pane);
                                const card = document.getElementById(imgData.cardId);

                                if (imgEl) {
                                    imgEl.src = imgData.thumbLink;
                                    const hi = new Image();
                                    hi.src = imgData.hdLink || imgData.link;
                                    hi.onload = () => { if (compareIndices[pane] === idx) imgEl.src = hi.src; };
                                }
                                if (nameEl) nameEl.innerText = (idx + 1) + '. ' + imgData.name;
                                const isSel = card && card.classList.contains('selected');
                                if (paneEl) paneEl.classList.toggle('is-selected', !!isSel);
                                if (btnEl) {
                                    btnEl.className = isSel ? 'btn btn-sm btn-neo btn-primary-glow py-1 px-3' : 'btn btn-sm btn-outline-light py-1 px-3';
                                    btnEl.innerHTML = isSel ? '<i class="bi bi-check-circle-fill me-1"></i> Đang chọn' : '<i class="bi bi-circle me-1"></i> Chọn ảnh';
                                }
                            }

                            function stepComparePane(pane, delta) {
                                if (!allImagesData.length) return;
                                compareIndices[pane] = (compareIndices[pane] + delta + allImagesData.length) % allImagesData.length;
                                renderComparePane(pane);
                            }

                            function toggleCompareSelect(pane) {
                                const imgData = allImagesData[compareIndices[pane]];
                                const card = imgData ? document.getElementById(imgData.cardId) : null;
                                if (card) {
                                    toggleCardSelection(card);
                                    renderComparePane(pane);
                                }
                            }

                            function selectBothCompare() {
                                [0, 1].forEach(p => {
                                    const imgData = allImagesData[compareIndices[p]];
                                    const card = imgData ? document.getElementById(imgData.cardId) : null;
                                    if (card && !card.classList.contains('selected')) {
                                        selectCard(card);
                                    }
                                    renderComparePane(p);
                                });
                                updateFloatingBar();
                            }

                            function saveSelectionToStorage() {
                                let names = [];
                                selectedItems.forEach(card => names.push(card.getAttribute('data-name')));
                                if (names.length === 0) {
                                    localStorage.removeItem(STORAGE_KEY);
                                } else {
                                    localStorage.setItem(STORAGE_KEY, JSON.stringify(names));
                                }
                            }

                            function loadSelectionFromStorage() {
                                const data = localStorage.getItem(STORAGE_KEY);
                                if (data) {
                                    try {
                                        const names = JSON.parse(data);
                                        if (Array.isArray(names)) {
                                            names.forEach(name => {
                                                const imgObj = allImagesData.find(img => img.name === name);
                                                if (imgObj) {
                                                    const card = document.getElementById(imgObj.cardId);
                                                    if (card) {
                                                        card.classList.add('selected');
                                                        selectedItems.add(card);
                                                    }
                                                }
                                            });
                                        }
                                    } catch (e) {
                                        console.error("Lỗi đọc storage", e);
                                    }
                                }
                            }

                            function toggleShowSelectedOnly() {
                                isShowingSelectedOnly = !isShowingSelectedOnly;
                                const btn = document.getElementById('btnShowSelected');
                                const allCols = document.querySelectorAll('#galleryContainer > div:not(#noSearchResultMsg)');
                                const countBadge = document.getElementById('totalImgBadge');
                                const noResultMsg = document.getElementById('noSearchResultMsg');

                                // Nếu đang lọc ảnh ghi chú, tắt đi để chuyển sang xem ảnh đã chọn
                                if (isShowingSelectedOnly && isShowingNotedOnly) {
                                    resetNotedFilterButtons();
                                }

                                if (isShowingSelectedOnly) {
                                    btn.classList.remove('btn-outline-info');
                                    btn.classList.add('btn-info');
                                    btn.innerHTML = '<i class="bi bi-eye-slash me-1"></i> Hiện tất cả';

                                    let countSelected = 0;
                                    allCols.forEach(col => {
                                        const card = col.querySelector('.photo-card');
                                        if (!card || !card.classList.contains('selected')) {
                                            col.classList.add('d-none');
                                        } else {
                                            col.classList.remove('d-none');
                                            countSelected++;
                                        }
                                    });
                                    if (countBadge) countBadge.innerText = countSelected;
                                    if (noResultMsg) noResultMsg.style.display = (countSelected === 0) ? 'block' : 'none';
                                } else {
                                    btn.classList.add('btn-outline-info');
                                    btn.classList.remove('btn-info');
                                    btn.innerHTML = '<i class="bi bi-funnel me-1"></i> Xem ảnh đã chọn';

                                    allCols.forEach(col => col.classList.remove('d-none'));
                                    if (noResultMsg) noResultMsg.style.display = 'none';

                                    const filterInput = document.getElementById('txtFilterInput') || document.querySelector('input[name="txtFilter"]');
                                    if (filterInput && filterInput.value.trim() !== "") {
                                        filterInput.dispatchEvent(new Event('input'));
                                    } else if (countBadge && typeof allImagesData !== 'undefined') {
                                        countBadge.innerText = allImagesData.length;
                                    }
                                }
                            }

                            // Chức năng lọc chỉ xem các ảnh có ghi chú dặn dò (Dành cho thợ Retouch & Studio)
                            function toggleShowNotedOnly() {
                                isShowingNotedOnly = !isShowingNotedOnly;
                                const btn = document.getElementById('btnShowNoted');
                                const bannerBtn = document.getElementById('btnBannerFilterNoted');
                                const allCols = document.querySelectorAll('#galleryContainer > div:not(#noSearchResultMsg)');
                                const countBadge = document.getElementById('totalImgBadge');
                                const noResultMsg = document.getElementById('noSearchResultMsg');

                                // Nếu đang xem ảnh đã chọn, tắt đi để ưu tiên hiển thị các ảnh có ghi chú
                                if (isShowingNotedOnly && isShowingSelectedOnly) {
                                    isShowingSelectedOnly = false;
                                    const selBtn = document.getElementById('btnShowSelected');
                                    if (selBtn) {
                                        selBtn.classList.add('btn-outline-info');
                                        selBtn.classList.remove('btn-info');
                                        selBtn.innerHTML = '<i class="bi bi-funnel me-1"></i> Xem ảnh đã chọn';
                                    }
                                }

                                if (isShowingNotedOnly) {
                                    if (btn) {
                                        btn.classList.remove('btn-outline-warning');
                                        btn.classList.add('btn-warning', 'text-dark', 'fw-bold');
                                        btn.innerHTML = '<i class="bi bi-eye-slash-fill me-1"></i> Hiện tất cả ảnh';
                                    }
                                    if (bannerBtn) {
                                        bannerBtn.classList.remove('btn-outline-warning');
                                        bannerBtn.classList.add('btn-warning', 'text-dark', 'fw-bold');
                                        bannerBtn.innerHTML = '<i class="bi bi-eye-slash-fill me-1"></i> Hiện tất cả';
                                    }

                                    let countNoted = 0;
                                    allCols.forEach(col => {
                                        const card = col.querySelector('.photo-card');
                                        const photoName = card ? card.getAttribute('data-name') : '';
                                        const note = getNoteForPhoto(photoName);
                                        if (note && note.trim().length > 0) {
                                            col.classList.remove('d-none');
                                            countNoted++;
                                        } else {
                                            col.classList.add('d-none');
                                        }
                                    });

                                    if (countBadge) countBadge.innerText = countNoted;
                                    if (noResultMsg) {
                                        if (countNoted === 0) {
                                            noResultMsg.style.display = 'block';
                                            const title = noResultMsg.querySelector('h5');
                                            const sub = noResultMsg.querySelector('p');
                                            if (title) title.innerText = 'Chưa có ảnh nào có ghi chú dặn dò';
                                            if (sub) sub.innerText = 'Khách chưa để lại ghi chú riêng cho bức ảnh nào trong album này.';
                                        } else {
                                            noResultMsg.style.display = 'none';
                                        }
                                    }
                                } else {
                                    resetNotedFilterButtons();
                                    allCols.forEach(col => col.classList.remove('d-none'));
                                    if (noResultMsg) noResultMsg.style.display = 'none';

                                    const filterInput = document.getElementById('txtFilterInput') || document.querySelector('input[name="txtFilter"]');
                                    if (filterInput && filterInput.value.trim() !== "") {
                                        filterInput.dispatchEvent(new Event('input'));
                                    } else if (countBadge && typeof allImagesData !== 'undefined') {
                                        countBadge.innerText = allImagesData.length;
                                    }
                                }
                            }

                            function resetNotedFilterButtons() {
                                isShowingNotedOnly = false;
                                let noteKeys = [];
                                if (photoNotes && typeof photoNotes === 'object') {
                                    noteKeys = Object.keys(photoNotes).filter(k => photoNotes[k] && String(photoNotes[k]).trim().length > 0);
                                }
                                const btn = document.getElementById('btnShowNoted');
                                if (btn) {
                                    btn.classList.add('btn-outline-warning');
                                    btn.classList.remove('btn-warning', 'text-dark', 'fw-bold');
                                    btn.innerHTML = '<i class="bi bi-chat-left-dots-fill me-1"></i> Ảnh có ghi chú <span id="badgeBtnShowNoted" class="badge bg-warning text-dark rounded-pill ms-1" style="' + (noteKeys.length > 0 ? '' : 'display:none;') + '">' + noteKeys.length + '</span>';
                                }
                                const bannerBtn = document.getElementById('btnBannerFilterNoted');
                                if (bannerBtn) {
                                    bannerBtn.classList.add('btn-outline-warning');
                                    bannerBtn.classList.remove('btn-warning', 'text-dark', 'fw-bold');
                                    bannerBtn.innerHTML = '<i class="bi bi-funnel me-1"></i> Lọc ảnh ghi chú (' + noteKeys.length + ')';
                                }
                            }

                            function showAllPhotosFromBanner() {
                                if (isShowingSelectedOnly) {
                                    toggleShowSelectedOnly();
                                }
                                if (isShowingNotedOnly) {
                                    toggleShowNotedOnly();
                                }
                            }

                            // ====================================================
                            // TÌM KIẾM & BỘ LỌC TIẾNG VIỆT KHÔNG DẤU (FAST CLIENT SEARCH)
                            // ====================================================
                            function initClientSideSearch() {
                                const filterInput = document.getElementById('txtFilterInput') || document.querySelector('input[name="txtFilter"]');
                                const countBadge = document.getElementById('totalImgBadge');
                                const clearBtn = document.getElementById('btnClearFilter');
                                const noResultMsg = document.getElementById('noSearchResultMsg');

                                if (filterInput) {
                                    const doFilter = function () {
                                        if (isShowingSelectedOnly) toggleShowSelectedOnly();

                                        const val = filterInput.value.trim();
                                        if (clearBtn) clearBtn.style.display = val.length > 0 ? "block" : "none";

                                        const rawInput = removeVietnameseTones(val.toLowerCase());
                                        const keywords = rawInput.split(/[\s,]+/).filter(k => k.length > 0);
                                        const allCols = document.querySelectorAll('#galleryContainer > div:not(#noSearchResultMsg)');
                                        let visibleCount = 0;

                                        allCols.forEach(col => {
                                            const card = col.querySelector('.photo-card');
                                            if (!card) return;
                                            const originalName = card.getAttribute('data-name').toLowerCase();
                                            const noToneName = removeVietnameseTones(originalName);
                                            let isMatch = keywords.length === 0 ? true : keywords.some(key => noToneName.includes(key) || originalName.includes(key));

                                            if (isMatch) {
                                                col.classList.remove('d-none');
                                                visibleCount++;
                                            } else {
                                                col.classList.add('d-none');
                                            }
                                        });

                                        if (noResultMsg) {
                                            noResultMsg.style.display = (visibleCount === 0 && allCols.length > 0) ? "block" : "none";
                                        }

                                        if (countBadge) countBadge.innerText = visibleCount;
                                    };

                                    filterInput.addEventListener('input', doFilter);
                                    filterInput.addEventListener('keyup', doFilter);
                                    filterInput.addEventListener('keydown', function (e) {
                                        if (e.key === 'Enter') {
                                            e.preventDefault();
                                            filterInput.blur();
                                        }
                                    });

                                    // Lọc ngay khi mới tải trang nếu ô tìm kiếm có sẵn từ khóa
                                    if (filterInput.value.trim() !== '') {
                                        doFilter();
                                    }
                                }
                            }

                            function clearFilterText() {
                                const filterInput = document.getElementById('txtFilterInput') || document.querySelector('input[name="txtFilter"]');
                                if (filterInput) {
                                    filterInput.value = "";
                                    filterInput.dispatchEvent(new Event('input'));
                                    filterInput.focus();
                                }
                            }

                            function removeVietnameseTones(str) {
                                if (!str) return "";
                                str = str.replace(/à|á|ạ|ả|ã|â|ầ|ấ|ậ|ẩ|ẫ|ă|ằ|ắ|ặ|ẳ|ẵ/g, "a");
                                str = str.replace(/è|é|ẹ|ẻ|ẽ|ê|ề|ế|ệ|ể|ễ/g, "e");
                                str = str.replace(/ì|í|ị|ỉ|ĩ/g, "i");
                                str = str.replace(/ò|ó|ọ|ỏ|õ|ô|ồ|ố|ộ|ổ|ỗ|ơ|ờ|ớ|ợ|ở|ỡ/g, "o");
                                str = str.replace(/ù|ú|ụ|ủ|ũ|ư|ừ|ứ|ự|ử|ữ/g, "u");
                                str = str.replace(/ỳ|ý|ỵ|ỷ|ỹ/g, "y");
                                str = str.replace(/đ/g, "d");
                                str = str.replace(/\u0300|\u0301|\u0303|\u0309|\u0323/g, "");
                                return str;
                            }

                            // ====================================================
                            // RÚT GỌN LINK & COPY (ƯU TIÊN is.gd)
                            // ====================================================
                            async function copyTextToClipboard(text) {
                                if (!text) return false;
                                try {
                                    if (navigator.clipboard && navigator.clipboard.writeText) {
                                        await navigator.clipboard.writeText(text);
                                        return true;
                                    }
                                } catch (e) {}
                                try {
                                    const textArea = document.createElement("textarea");
                                    textArea.value = text;
                                    textArea.style.position = "fixed";
                                    textArea.style.left = "-9999px";
                                    textArea.style.top = "0";
                                    document.body.appendChild(textArea);
                                    textArea.focus();
                                    textArea.select();
                                    const ok = document.execCommand('copy');
                                    document.body.removeChild(textArea);
                                    if (ok) return true;
                                } catch (e) {}
                                return false;
                            }

                            async function shortenUrlClientSide(longUrl) {
                                if (!longUrl) return "";
                                try {
                                    // Thử is.gd trực tiếp từ trình duyệt
                                    const res = await fetch("https://is.gd/create.php?format=json&url=" + encodeURIComponent(longUrl));
                                    if (res.ok) {
                                        const data = await res.json();
                                        if (data && data.shorturl) return data.shorturl;
                                    }
                                } catch (e) {}
                                try {
                                    // Thử da.gd trực tiếp từ trình duyệt
                                    const res = await fetch("https://da.gd/s?url=" + encodeURIComponent(longUrl));
                                    if (res.ok) {
                                        const short = (await res.text()).trim();
                                        if (short.startsWith("http")) return short;
                                    }
                                } catch (e) {}
                                return longUrl;
                            }

                            async function shortenAndCopyLink() {
                                const btn = document.getElementById('btnShare');
                                const originalText = btn.innerHTML;
                                btn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span> Đang tạo link...';
                                btn.disabled = true;

                                // 1. Xác định Domain chuẩn (tránh localhost khi test)
                                let host = window.location.origin;
                                if (host.includes("localhost") || host.includes("127.0.0.1") || host.includes("192.168.")) {
                                    host = "https://web-lay-anh-2jjf.onrender.com";
                                }

                                // 2. Lấy Folder ID hiện tại
                                let folderId = (typeof FOLDER_ID !== 'undefined' && FOLDER_ID) ? FOLDER_ID : '';
                                if (!folderId) {
                                    const urlParams = new URLSearchParams(window.location.search);
                                    folderId = urlParams.get('id') || urlParams.get('txtLink') || '';
                                }

                                // 3. Xây dựng link sạch gọn gàng https://web-lay-anh-2jjf.onrender.com/?id=...
                                let cleanUrl = host + '/?id=' + encodeURIComponent(folderId);
                                if (selectedItems.size > 0) {
                                    let names = [];
                                    selectedItems.forEach(card => { names.push(card.getAttribute('data-name')); });
                                    cleanUrl += '&picks=' + encodeURIComponent(names.join(','));
                                }

                                try {
                                    const apiUrl = 'tcController?action=shorten&longUrl=' + encodeURIComponent(cleanUrl);
                                    let response = await fetch(apiUrl);
                                    if (response.ok) {
                                        let shortLink = (await response.text()).trim();
                                        if (shortLink && (shortLink.startsWith("http://") || shortLink.startsWith("https://")) 
                                            && !shortLink.toLowerCase().includes("error") 
                                            && shortLink !== cleanUrl) {
                                            await copyTextToClipboard(shortLink);
                                            alert("✅ Đã copy Link Rút Gọn (is.gd):\n" + shortLink + "\n\n(Khách bấm vào link sẽ mở thẳng album ảnh ngay lập tức!)");
                                            return;
                                        }
                                    }

                                    // Dự phòng trực tiếp từ client nếu server chưa kịp trả về link rút gọn
                                    const clientShort = await shortenUrlClientSide(cleanUrl);
                                    if (clientShort && clientShort !== cleanUrl) {
                                        await copyTextToClipboard(clientShort);
                                        alert("✅ Đã copy Link Rút Gọn (is.gd):\n" + clientShort + "\n\n(Khách bấm vào link sẽ mở thẳng album ảnh ngay lập tức!)");
                                        return;
                                    }

                                    throw new Error("Lỗi dịch vụ rút gọn");
                                } catch (err) {
                                    console.warn(err);
                                    await copyTextToClipboard(cleanUrl);
                                    alert("✅ Đã copy Link Album Gọn Gàng:\n" + cleanUrl + "\n\n(Khách bấm vào link sẽ mở thẳng album ảnh ngay lập tức!)");
                                } finally {
                                    btn.innerHTML = originalText;
                                    btn.disabled = false;
                                }
                            }

                            // ====================================================
                            // XỬ LÝ GHI CHÚ ẢNH (MODAL PHOTO NOTES)
                            // ====================================================
                            function handlePhotoNoteInput(val) {
                                if (typeof allImagesData === 'undefined' || !allImagesData[currentImageIndex]) return;
                                const imgData = allImagesData[currentImageIndex];
                                const trimmed = (val || "").trim();
                                if (trimmed) {
                                    photoNotes[imgData.name] = val;
                                    // Tự động chọn ảnh này nếu chưa được chọn
                                    const card = document.getElementById(imgData.cardId);
                                    if (card && !card.classList.contains("selected")) {
                                        selectCard(card);
                                        updateFloatingBar();
                                        updateModalCheckButtonState();
                                    }
                                } else {
                                    delete photoNotes[imgData.name];
                                }
                                saveNotesToStorage();
                                updateFloatingCommentUI();
                                const clearBtn = document.getElementById("btnClearPhotoNote");
                                if (clearBtn) clearBtn.style.display = trimmed ? "block" : "none";
                                const noteBadge = document.getElementById("card-note-badge-" + currentImageIndex);
                                if (noteBadge) noteBadge.style.display = trimmed ? "block" : "none";
                            }

                            function clearCurrentPhotoNote() {
                                const noteInput = document.getElementById("modalPhotoNoteInput");
                                if (noteInput) {
                                    noteInput.value = "";
                                    handlePhotoNoteInput("");
                                    noteInput.focus();
                                }
                            }

                            // ====================================================
                            // CHUẨN HÓA MÃ TÌM KIẾM WINDOWS EXPLORER (CÚ PHÁP "OR")
                            // ====================================================
                            function getCleanPhotoName(filename) {
                                if (!filename) return "";
                                // Cắt bỏ mọi đuôi file ảnh (.jpg, .jpeg, .png, .cr2, .cr3, .arw, .nef, .dng, .heic, v.v.)
                                return filename.replace(/\.[a-zA-Z0-9]+$/, "").trim();
                            }

                            function getOrSearchString() {
                                if (!selectedItems || selectedItems.size === 0) return "";
                                let cleanNames = [];
                                selectedItems.forEach(card => {
                                    let name = card.getAttribute('data-name');
                                    if (name) {
                                        let clean = getCleanPhotoName(name);
                                        if (clean && !cleanNames.includes(clean)) {
                                            cleanNames.push(clean);
                                        }
                                    }
                                });
                                return cleanNames.join(" OR ");
                            }

                            async function copyOrSearchString() {
                                if (selectedItems.size === 0) {
                                    alert("Vui lòng chọn ít nhất 1 ảnh trước!");
                                    return;
                                }
                                const orStr = getOrSearchString();
                                try {
                                    await navigator.clipboard.writeText(orStr);
                                    alert("✅ Đã copy mã tìm kiếm Windows Explorer:\n\n" + orStr + "\n\n(Dán vào ô tìm kiếm thư mục trên máy tính để tìm nhanh các file ảnh này!)");
                                } catch (err) {
                                    prompt("Sao chép mã tìm kiếm bên dưới:", orStr);
                                }
                            }

                            // ====================================================
                            // MODAL POPUP CHỐT DANH SÁCH ẢNH
                            // ====================================================
                            function openOrderModal() {
                                if (selectedItems.size === 0) {
                                    alert("Vui lòng chọn ít nhất 1 ảnh trước khi chốt danh sách!");
                                    return;
                                }

                                let notedCount = 0;
                                selectedItems.forEach(card => {
                                    let name = card.getAttribute('data-name');
                                    if (name && photoNotes[name] && photoNotes[name].trim()) {
                                        notedCount++;
                                    }
                                });

                                document.getElementById("modalSelectedCountBadge").innerText = ALBUM_MAX_LIMIT > 0 ? (selectedItems.size + " / " + ALBUM_MAX_LIMIT + " ảnh") : (selectedItems.size + " ảnh");
                                document.getElementById("modalNotedCountBadge").innerText = notedCount + " ảnh có ghi chú";
                                document.getElementById("modalOrCodePreview").innerText = getOrSearchString();

                                try {
                                    const savedCustomer = JSON.parse(localStorage.getItem("customer_info") || "{}");
                                    if (savedCustomer.name) document.getElementById("orderClientName").value = savedCustomer.name;
                                    if (savedCustomer.phone) document.getElementById("orderClientPhone").value = savedCustomer.phone;
                                } catch (e) {}

                                const isUpdate = !!localStorage.getItem("latest_submitted_order_" + FOLDER_ID) || new URLSearchParams(window.location.search).has('picks');
                                const titleEl = document.getElementById("orderModalTitle");
                                if (titleEl) {
                                    titleEl.innerText = isUpdate ? "Cập nhật danh sách ảnh chọn" : "Chốt danh sách ảnh chọn";
                                }
                                const submitBtn = document.getElementById("btnConfirmOrderSubmit");
                                if (submitBtn) {
                                    submitBtn.innerHTML = isUpdate ? '<i class="bi bi-check2-all me-2"></i> Xác nhận cập nhật & Gửi cho Studio' : '<i class="bi bi-send-fill me-2"></i> Xác nhận chốt & Gửi cho Studio';
                                }

                                const modal = document.getElementById("orderModal");
                                modal.classList.add("show");
                            }

                            function closeOrderModal(e) {
                                if (e && e.target && e.target.id !== "orderModal" && !e.target.closest('.btn-tool')) return;
                                const modal = document.getElementById("orderModal");
                                modal.classList.remove("show");
                            }

                            async function copyModalOrString() {
                                const orStr = getOrSearchString();
                                try {
                                    await navigator.clipboard.writeText(orStr);
                                    alert("✅ Đã sao chép mã:\n" + orStr);
                                } catch (err) {
                                    prompt("Sao chép mã bên dưới:", orStr);
                                }
                            }

                            function buildOrderMessage(clientName, clientPhone, generalNote) {
                                const isUpdate = !!localStorage.getItem("latest_submitted_order_" + FOLDER_ID) || new URLSearchParams(window.location.search).has('picks');
                                let msg = isUpdate ? "🔔 BẢN CẬP NHẬT CHỐT ẢNH MỚI NHẤT (Khách đã chỉnh sửa):\n" : "Chào Studio, mình gửi danh sách chọn ảnh:\n";
                                msg += "👤 Khách hàng: " + clientName + (clientPhone ? " - SĐT: " + clientPhone : "") + "\n";
                                msg += "📁 Tổng số ảnh chọn: " + selectedItems.size + " ảnh\n";
                                let host = window.location.origin;
                                if (host.includes("localhost") || host.includes("127.0.0.1") || host.includes("192.168.")) {
                                    host = "https://web-lay-anh-2jjf.onrender.com";
                                }
                                let shareUrl = host + "/?id=" + encodeURIComponent(FOLDER_ID);
                                if (selectedItems.size > 0) {
                                    let names = [];
                                    selectedItems.forEach(card => { names.push(card.getAttribute('data-name')); });
                                    shareUrl += "&picks=" + encodeURIComponent(names.join(','));
                                }
                                msg += "🔗 Link xem lại ảnh đã chọn: " + shareUrl + "\n";
                                if (generalNote) {
                                    msg += "📝 Dặn dò chung: " + generalNote + "\n";
                                }
                                msg += "🔍 Mã tìm kiếm (Windows Explorer):\n" + getOrSearchString() + "\n";

                                let notedList = [];
                                selectedItems.forEach(card => {
                                    let name = card.getAttribute('data-name');
                                    if (name && photoNotes[name] && photoNotes[name].trim()) {
                                        notedList.push("• " + getCleanPhotoName(name) + ": " + photoNotes[name].trim());
                                    }
                                });

                                if (notedList.length > 0) {
                                    msg += "\n📋 Ghi chú chi tiết từng tấm:\n" + notedList.join("\n");
                                }
                                return msg;
                            }

                            async function sendOrderViaZalo() {
                                const nameInput = document.getElementById("orderClientName");
                                const phoneInput = document.getElementById("orderClientPhone");
                                const noteInput = document.getElementById("orderGeneralNote");

                                const name = nameInput.value.trim();
                                const phone = phoneInput.value.trim();
                                if (!name) {
                                    alert("Vui lòng điền Họ tên của bạn!");
                                    nameInput.focus();
                                    return;
                                }

                                try {
                                    localStorage.setItem("customer_info", JSON.stringify({ name: name, phone: phone }));
                                } catch (e) {}

                                const fullMsg = buildOrderMessage(name, phone, noteInput.value.trim());
                                try {
                                    await navigator.clipboard.writeText(fullMsg);
                                } catch (e) {}

                                closeOrderModal();
                                alert("✅ Đã sao chép toàn bộ nội dung chốt ảnh mới!\n\nĐang mở Zalo chat với Studio (0388.520.391).\nBạn chỉ cần bấm 'Dán' (Ctrl+V) vào ô chat và gửi đi là xong!");
                                window.open("https://zalo.me/" + STUDIO_ZALO_PHONE, "_blank");
                            }

                            function submitOrderConfirmation() {
                                const nameInput = document.getElementById("orderClientName");
                                const phoneInput = document.getElementById("orderClientPhone");
                                const noteInput = document.getElementById("orderGeneralNote");

                                const name = nameInput.value.trim();
                                const phone = phoneInput.value.trim();
                                if (!name) {
                                    alert("Vui lòng điền Họ tên của bạn!");
                                    nameInput.focus();
                                    return;
                                }
                                if (!phone) {
                                    alert("Vui lòng điền Số điện thoại hoặc Zalo để Studio tiện liên hệ!");
                                    phoneInput.focus();
                                    return;
                                }

                                try {
                                    localStorage.setItem("customer_info", JSON.stringify({ name: name, phone: phone }));
                                } catch (e) {}

                                const now = new Date();
                                const orderId = "ORD-" + ("0" + now.getHours()).slice(-2) + ("0" + now.getMinutes()).slice(-2) + ("0" + now.getSeconds()).slice(-2);
                                const orderData = {
                                    orderId: orderId,
                                    folderId: FOLDER_ID,
                                    clientName: name,
                                    clientPhone: phone,
                                    generalNote: noteInput.value.trim(),
                                    selectedCount: selectedItems.size,
                                    orString: getOrSearchString(),
                                    notes: photoNotes,
                                    submittedAt: now.toISOString()
                                };

                                try {
                                    localStorage.setItem("latest_submitted_order_" + FOLDER_ID, JSON.stringify(orderData));
                                    localStorage.setItem("order_sub_" + FOLDER_ID + "_" + now.getTime(), JSON.stringify(orderData));
                                } catch (e) {}

                                currentClientName = name;
                                currentClientPhone = phone;
                                currentGeneralNote = noteInput.value.trim();
                                currentOrderId = orderId;
                                updateFloatingCommentUI();

                                // 1. Tự động lưu đơn chốt về Máy Chủ Trung Tâm (Central Server - Hoạt động trên mọi thiết bị & Facebook)
                                try {
                                    fetch("tcController?action=saveOrder", {
                                        method: "POST",
                                        headers: { "Content-Type": "application/json; charset=UTF-8" },
                                        body: JSON.stringify(orderData)
                                    }).then(r => r.json()).then(res => {
                                        console.log("Đã lưu đơn chốt về máy chủ trung tâm:", res);
                                    }).catch(err => console.warn("Lỗi lưu đơn về máy chủ:", err));
                                } catch (e) {}

                                // 2. Tự động đồng bộ đơn chốt dự phòng về Google Sheets cho Studio
                                if (typeof STUDIO_SCRIPT_URL !== 'undefined' && STUDIO_SCRIPT_URL) {
                                    try {
                                        fetch(STUDIO_SCRIPT_URL + "?action=save_order", {
                                            method: "POST",
                                            mode: "no-cors",
                                            headers: { "Content-Type": "application/json" },
                                            body: JSON.stringify(orderData)
                                        }).catch(err => console.log("Lỗi đồng bộ Sheet:", err));
                                    } catch (e) {}
                                }

                                closeOrderModal();
                                const isUpdate = !!localStorage.getItem("latest_submitted_order_" + FOLDER_ID) || new URLSearchParams(window.location.search).has('picks');
                                if (isUpdate) {
                                    alert("🎉 ĐÃ CẬP NHẬT DANH SÁCH ẢNH THÀNH CÔNG!\n\nStudio đã cập nhật danh sách " + selectedItems.size + " ảnh mới từ " + name + ".\nNếu muốn thông báo ngay cho Studio, bạn có thể bấm tiếp 'Gửi qua Zalo' nhé!");
                                } else {
                                    alert("🎉 XÁC NHẬN CHỐT DANH SÁCH THÀNH CÔNG!\n\nStudio đã ghi nhận " + selectedItems.size + " ảnh chọn từ " + name + ".\nStudio sẽ sớm liên hệ qua số " + phone + " để bàn giao ảnh đẹp cho bạn!");
                                }
                            }
                        </script>

                    </body>

                    </html>