const organizationSelect = document.querySelector("#organizationSelect");
const categorySelect = document.querySelector("#categorySelect");
const responseHint = document.querySelector("#responseHint");

function filterCategories() {
    if (!organizationSelect || !categorySelect) {
        return;
    }

    const organizationId = organizationSelect.value;
    let firstVisibleValue = "";

    Array.from(categorySelect.options).forEach((option) => {
        if (!option.dataset.organization) {
            option.hidden = false;
            return;
        }

        const visible = option.dataset.organization === organizationId;
        option.hidden = !visible;
        if (visible && !firstVisibleValue) {
            firstVisibleValue = option.value;
        }
    });

    categorySelect.value = firstVisibleValue || "";
    updateResponseHint();
}

function updateResponseHint() {
    if (!categorySelect || !responseHint) {
        return;
    }

    const selected = categorySelect.selectedOptions[0];
    responseHint.textContent = selected && selected.dataset.response
        ? `Expected response time: ${selected.dataset.response}`
        : "Expected response time will appear after selecting complaint type.";
}

if (organizationSelect) {
    organizationSelect.addEventListener("change", filterCategories);
    categorySelect.addEventListener("change", updateResponseHint);
    filterCategories();
}
