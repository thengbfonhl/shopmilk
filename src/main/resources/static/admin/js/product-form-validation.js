(function () {
    "use strict";

    function initializeProductFormValidation() {
        var form = document.querySelector("form.product-form-validation");
        var nameInput = document.getElementById("productName");
        var descriptionInput = document.getElementById("productDescription");
        if (!form || !nameInput || !descriptionInput) {
            return;
        }

        function setError(input, message) {
            var errorId = input.id + "ClientError";
            var error = document.getElementById(errorId);
            if (!error && message) {
                error = document.createElement("span");
                error.id = errorId;
                error.className = "text-danger client-validation-error";
                error.style.display = "block";
                error.style.marginTop = "5px";
                input.insertAdjacentElement("afterend", error);
            }
            if (error) {
                error.textContent = message || "";
                error.style.display = message ? "block" : "none";
            }
            input.setAttribute("aria-invalid", message ? "true" : "false");
        }

        function validateName() {
            var value = nameInput.value.trim();
            if (!value) {
                setError(nameInput, "Vui lòng nhập tên!");
                return false;
            }
            if (value.length > 100) {
                setError(nameInput, "Tên sản phẩm không được vượt quá 100 ký tự!");
                return false;
            }
            setError(nameInput, "");
            return true;
        }

        function validateDescription() {
            if (descriptionInput.value.length > 255) {
                setError(descriptionInput, "Mô tả không được vượt quá 255 ký tự!");
                return false;
            }
            setError(descriptionInput, "");
            return true;
        }

        nameInput.addEventListener("input", validateName);
        descriptionInput.addEventListener("input", validateDescription);
        form.addEventListener("submit", function (event) {
            var isNameValid = validateName();
            var isDescriptionValid = validateDescription();
            if (!isNameValid || !isDescriptionValid) {
                event.preventDefault();
            }
        });

        if (nameInput.value.length > 100) {
            validateName();
        }
        if (descriptionInput.value.length > 255) {
            validateDescription();
        }
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", initializeProductFormValidation);
    } else {
        initializeProductFormValidation();
    }
})();
