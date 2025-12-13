<!-- MODAL AJOUTER (Global) -->
<div class="modal fade" id="addEventModal" tabindex="-1" aria-labelledby="addEventModalLabel"
    aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg" style="border-radius: 24px; overflow: hidden;">
            <div class="modal-header border-0 p-4"
                style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white;">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle bg-white bg-opacity-25 p-2 d-flex align-items-center justify-content-center"
                        style="width: 48px; height: 48px;">
                        <i class="bi bi-plus-lg fs-4"></i>
                    </div>
                    <div>
                        <h5 class="modal-title fw-bold mb-0" id="addEventModalLabel">New Event
                        </h5>
                        <p class="mb-0 small opacity-75">Create a new event for your community
                        </p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="?page=event_add_action" enctype="multipart/form-data">
                <div class="modal-body p-4 p-lg-5">
                    <div class="row g-4">
                        <!-- Image Upload Section -->
                        <div class="col-12">
                            <label class="form-label fw-bold text-secondary small text-uppercase mb-2">Event
                                Cover</label>
                            <div class="upload-zone p-4 border-2 border-dashed rounded-4 text-center position-relative"
                                style="border-color: #e5e7eb; background: #f9fafb; transition: all 0.3s ease;"
                                id="dropZone">
                                <input type="file" name="image"
                                    class="position-absolute top-0 start-0 w-100 h-100 opacity-0 cursor-pointer"
                                    accept="image/*" onchange="previewImage(this, 'preview-add-global')"
                                    style="z-index: 10;">
                                <div id="preview-add-global-container" class="d-none">
                                    <img id="preview-add-global" src="" alt="Preview"
                                        class="rounded-3 shadow-sm"
                                        style="max-height: 200px; object-fit: cover;">
                                    <div class="mt-2 text-primary small fw-semibold">Click to
                                        change image</div>
                                </div>
                                <div id="upload-placeholder-add-global">
                                    <div class="mb-3">
                                        <i class="bi bi-cloud-arrow-up text-primary"
                                            style="font-size: 3rem; opacity: 0.5;"></i>
                                    </div>
                                    <h6 class="fw-bold text-dark">Drop your image here, or
                                        browse</h6>
                                    <p class="text-muted small mb-0">Supports: JPG, PNG, WEBP
                                    </p>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-12">
                            <label class="form-label fw-bold text-secondary small text-uppercase">Event
                                Title</label>
                            <div class="input-group">
                                <span
                                    class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                        class="bi bi-type-h1"></i></span>
                                <input type="text" name="titre"
                                    class="form-control bg-light border-start-0 rounded-end-3 py-3 fw-semibold"
                                    placeholder="e.g., Annual Tech Conference 2024" required>
                            </div>
                        </div>

                        <div class="col-12">
                            <label
                                class="form-label fw-bold text-secondary small text-uppercase">Category</label>
                            <input type="hidden" name="category_id" id="selectedCategoryInput" required>

                            <!-- Search Filter & Quick Add -->
                            <div class="mb-3">
                                <div class="d-flex gap-2">
                                    <div class="input-group input-group-sm flex-grow-1">
                                        <span class="input-group-text bg-light border-end-0"><i
                                                class="bi bi-search"></i></span>
                                        <input type="text" id="categorySearchInput"
                                            class="form-control bg-light border-start-0"
                                            placeholder="Filter categories..." onkeyup="filterCategories()">
                                    </div>
                                    <button type="button" class="btn btn-sm btn-outline-success"
                                        onclick="toggleAddCategory()">
                                        <i class="bi bi-plus-lg"></i>
                                    </button>
                                </div>

                                <!-- Quick Add Form -->
                                <div id="addCategoryForm" class="mt-2 d-none">
                                    <div class="input-group input-group-sm">
                                        <input type="text" id="newCategoryName" class="form-control"
                                            placeholder="New category name...">
                                        <button type="button" class="btn btn-success"
                                            onclick="createNewCategory()">Save</button>
                                    </div>
                                </div>
                            </div>

                            <div class="d-flex flex-wrap gap-2" id="categoryTagsContainer"
                                style="max-height: 150px; overflow-y: auto;">
                                <?php
                                if (!isset($categories)) {
                                    if (isset($pdo)) {
                                        require_once __DIR__ . '/../../models/Categorie.php';
                                        $catModel = new Categorie($pdo);
                                        $categories = $catModel->getAll();
                                    }
                                }

                                if (isset($categories)) {
                                    foreach ($categories as $cat) {
                                        echo '<button type="button" class="btn btn-outline-primary rounded-pill btn-sm px-3 category-tag" 
                                                    data-id="' . $cat['id'] . '"
                                                    onclick="selectCategory(this, ' . $cat['id'] . ')">' .
                                            htmlspecialchars($cat['nom']) .
                                            '</button>';
                                    }
                                }
                                ?>
                            </div>
                            <script>
                                function filterCategories() {
                                    let input = document.getElementById('categorySearchInput');
                                    let filter = input.value.toLowerCase();
                                    let tags = document.querySelectorAll('.category-tag');

                                    tags.forEach(tag => {
                                        let text = tag.textContent || tag.innerText;
                                        if (text.toLowerCase().indexOf(filter) > -1) {
                                            tag.style.display = "";
                                        } else {
                                            tag.style.display = "none";
                                        }
                                    });
                                }

                                function selectCategory(btn, id) {
                                    // Update hidden input
                                    document.getElementById('selectedCategoryInput').value = id;

                                    // Visual update
                                    document.querySelectorAll('.category-tag').forEach(b => {
                                        b.classList.remove('active', 'bg-primary', 'text-white');
                                        b.classList.add('btn-outline-primary');
                                    });

                                    btn.classList.remove('btn-outline-primary');
                                    btn.classList.add('active', 'bg-primary', 'text-white');
                                }

                                function toggleAddCategory() {
                                    let form = document.getElementById('addCategoryForm');
                                    form.classList.toggle('d-none');
                                    if (!form.classList.contains('d-none')) {
                                        document.getElementById('newCategoryName').focus();
                                    }
                                }

                                function createNewCategory() {
                                    let nameInput = document.getElementById('newCategoryName');
                                    let name = nameInput.value.trim();
                                    if (!name) return;

                                    fetch('?page=category_ajax_create', {
                                            method: 'POST',
                                            headers: {
                                                'Content-Type': 'application/json'
                                            },
                                            body: JSON.stringify({
                                                nom: name
                                            })
                                        })
                                        .then(response => response.json())
                                        .then(data => {
                                            if (data.success) {
                                                // Create new button
                                                let container = document.getElementById('categoryTagsContainer');
                                                let btn = document.createElement('button');
                                                btn.type = 'button';
                                                btn.className = 'btn btn-outline-primary rounded-pill btn-sm px-3 category-tag';
                                                btn.setAttribute('data-id', data.id);
                                                btn.onclick = function() {
                                                    selectCategory(this, data.id);
                                                };
                                                btn.innerText = data.nom;

                                                // Add to container
                                                container.appendChild(btn);

                                                // Select it
                                                selectCategory(btn, data.id);

                                                // Clean up
                                                nameInput.value = '';
                                                toggleAddCategory();

                                                // Scroll to bottom
                                                container.scrollTop = container.scrollHeight;
                                            } else {
                                                alert('Error: ' + data.message);
                                            }
                                        })
                                        .catch(err => console.error(err));
                                }
                            </script>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold text-secondary small text-uppercase">Date</label>
                            <div class="input-group">
                                <span
                                    class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                        class="bi bi-calendar-event"></i></span>
                                <input type="date" name="date_event"
                                    class="form-control bg-light border-start-0 rounded-end-3 py-3" required>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold text-secondary small text-uppercase">Time</label>
                            <div class="input-group">
                                <span
                                    class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                        class="bi bi-clock"></i></span>
                                <input type="time" name="heure"
                                    class="form-control bg-light border-start-0 rounded-end-3 py-3">
                            </div>
                        </div>

                        <div class="col-12">
                            <label
                                class="form-label fw-bold text-secondary small text-uppercase">Description</label>
                            <div class="input-group">
                                <span
                                    class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                        class="bi bi-text-paragraph"></i></span>
                                <textarea name="description"
                                    class="form-control bg-light border-start-0 rounded-end-3 py-3" rows="4"
                                    placeholder="Describe your event details..." required></textarea>
                            </div>
                        </div>

                        <div class="col-12">
                            <label
                                class="form-label fw-bold text-secondary small text-uppercase">Location</label>
                            <div class="input-group">
                                <span
                                    class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                        class="bi bi-geo-alt"></i></span>
                                <input type="text" name="lieu"
                                    class="form-control bg-light border-start-0 rounded-end-3 py-3"
                                    placeholder="e.g., Grand Hall, Building A" required>
                            </div>
                        </div>

                        <div class="col-12">
                            <label
                                class="form-label fw-bold text-secondary small text-uppercase d-flex justify-content-between">
                                Max Participants
                                <span class="badge bg-primary rounded-pill" id="capacityValue">50</span>
                            </label>
                            <div class="d-flex align-items-center gap-3 p-3 bg-light rounded-3 border">
                                <i class="bi bi-person text-muted"></i>
                                <input type="range" class="form-range" name="capacite" min="10" max="1000"
                                    step="10" value="50" id="capacityRange"
                                    oninput="document.getElementById('capacityValue').textContent = this.value">
                                <i class="bi bi-people-fill text-primary"></i>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer border-top-0 p-4 bg-light bg-opacity-50">
                    <button type="button" class="btn btn-light border-0 px-4 py-2 fw-semibold rounded-3"
                        data-bs-dismiss="modal">Cancel</button>
                    <button type="submit"
                        class="btn px-5 py-2 fw-bold text-white rounded-3 shadow-sm hover-lift"
                        style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none;">
                        <i class="bi bi-plus-lg me-2"></i> Create Event
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>