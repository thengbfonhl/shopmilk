(function () {
    "use strict";

    function initializeProductImagePreview() {
        var fileInput = document.querySelector('input[name="imageFile"]');
        var preview = document.getElementById("productImagePreview");
        if (!fileInput || !preview) {
            return;
        }

        var currentPreviewUrl = null;
        var initialImageUrl = preview.getAttribute("data-initial-src");

        fileInput.addEventListener("change", function () {
            var selectedFile = fileInput.files && fileInput.files[0];
            if (!selectedFile) {
                preview.src = initialImageUrl;
                return;
            }

            if (currentPreviewUrl) {
                window.URL.revokeObjectURL(currentPreviewUrl);
            }
            currentPreviewUrl = window.URL.createObjectURL(selectedFile);
            preview.src = currentPreviewUrl;
        });
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", initializeProductImagePreview);
    } else {
        initializeProductImagePreview();
    }
})();
