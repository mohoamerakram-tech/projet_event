              <!-- MODAL MODIFIER (Premium) -->
              <div class="modal fade" id="editModal<?= $e['id'] ?>" tabindex="-1">
                  <div class="modal-dialog modal-lg modal-dialog-centered">
                      <div class="modal-content border-0 shadow-lg" style="border-radius: 24px; overflow: hidden;">
                          <div class="modal-header border-0 p-4"
                              style="background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%); color: white;">
                              <div class="d-flex align-items-center gap-3">
                                  <div
                                      class="rounded-circle bg-white bg-opacity-25 p-2 d-flex align-items-center justify-content-center"
                                      style="width: 48px; height: 48px;">
                                      <i class="bi bi-pencil-square fs-4"></i>
                                  </div>
                                  <div>
                                      <h5 class="modal-title fw-bold mb-0">Edit Event</h5>
                                      <p class="mb-0 small opacity-75">Update event details</p>
                                  </div>
                              </div>
                              <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                          </div>
                          <form method="POST" action="?page=event_edit_action&id=<?= $e['id'] ?>" enctype="multipart/form-data">
                              <div class="modal-body p-4 p-lg-5">
                                  <div class="row g-4">
                                      <!-- Image Upload Section -->
                                      <div class="col-12">
                                          <label class="form-label fw-bold text-secondary small text-uppercase mb-2">Event Cover</label>
                                          <div class="upload-zone p-4 border-2 border-dashed rounded-4 text-center position-relative"
                                              style="border-color: #e5e7eb; background: #f9fafb; transition: all 0.3s ease;">
                                              <input type="file" name="image"
                                                  class="position-absolute top-0 start-0 w-100 h-100 opacity-0 cursor-pointer"
                                                  accept="image/*" onchange="previewImage(this, 'preview-edit-<?= $e['id'] ?>')"
                                                  style="z-index: 10;">

                                              <div id="preview-edit-<?= $e['id'] ?>-container"
                                                  class="<?= !empty($e['image']) ? '' : 'd-none' ?>">
                                                  <img id="preview-edit-<?= $e['id'] ?>"
                                                      src="<?= !empty($e['image']) ? 'uploads/' . htmlspecialchars($e['image']) : '' ?>"
                                                      alt="Preview" class="rounded-3 shadow-sm" style="max-height: 200px; object-fit: cover;">
                                                  <div class="mt-2 text-primary small fw-semibold">Click to change image</div>
                                              </div>

                                              <div id="upload-placeholder-edit-<?= $e['id'] ?>"
                                                  class="<?= !empty($e['image']) ? 'd-none' : '' ?>">
                                                  <div class="mb-3">
                                                      <i class="bi bi-cloud-arrow-up text-primary" style="font-size: 3rem; opacity: 0.5;"></i>
                                                  </div>
                                                  <h6 class="fw-bold text-dark">Drop your image here, or browse</h6>
                                                  <p class="text-muted small mb-0">Supports: JPG, PNG, WEBP</p>
                                              </div>
                                          </div>
                                      </div>

                                      <div class="col-md-12">
                                          <label class="form-label fw-bold text-secondary small text-uppercase">Event Title</label>
                                          <div class="input-group">
                                              <span class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                                      class="bi bi-type-h1"></i></span>
                                              <input type="text" name="titre"
                                                  class="form-control bg-light border-start-0 rounded-end-3 py-3 fw-semibold"
                                                  value="<?= htmlspecialchars($e['titre']) ?>" required>
                                          </div>
                                      </div>

                                      <div class="col-12">
                                          <label class="form-label fw-bold text-secondary small text-uppercase">Category</label>
                                          <input type="hidden" name="category_id" id="selectedCategoryInputEdit<?= $e['id'] ?>" value="<?= $e['category_id'] ?? '' ?>" required>

                                          <!-- Search Filter & Quick Add -->
                                          <div class="mb-3">
                                              <div class="d-flex gap-2">
                                                  <div class="input-group input-group-sm flex-grow-1">
                                                      <span class="input-group-text bg-light border-end-0"><i class="bi bi-search"></i></span>
                                                      <input type="text" id="categorySearchInputEdit<?= $e['id'] ?>" class="form-control bg-light border-start-0"
                                                          placeholder="Filter categories..."
                                                          onkeyup="filterCategoriesEdit(<?= $e['id'] ?>)">
                                                  </div>
                                                  <button type="button" class="btn btn-sm btn-outline-success" onclick="toggleAddCategoryEdit(<?= $e['id'] ?>)">
                                                      <i class="bi bi-plus-lg"></i>
                                                  </button>
                                              </div>

                                              <!-- Quick Add Form -->
                                              <div id="addCategoryFormEdit<?= $e['id'] ?>" class="mt-2 d-none">
                                                  <div class="input-group input-group-sm">
                                                      <input type="text" id="newCategoryNameEdit<?= $e['id'] ?>" class="form-control" placeholder="New category name...">
                                                      <button type="button" class="btn btn-success" onclick="createNewCategoryEdit(<?= $e['id'] ?>)">Save</button>
                                                  </div>
                                              </div>
                                          </div>

                                          <div class="d-flex flex-wrap gap-2" id="categoryTagsContainerEdit<?= $e['id'] ?>" style="max-height: 150px; overflow-y: auto;">
                                              <?php
                                                if (isset($categories)) {
                                                    foreach ($categories as $cat) {
                                                        $isSelected = (isset($e['category_id']) && $e['category_id'] == $cat['id']);
                                                        $btnClass = $isSelected ? 'btn-primary text-white' : 'btn-outline-primary';
                                                        $activeClass = $isSelected ? 'active' : '';

                                                        echo '<button type="button" class="btn ' . $btnClass . ' ' . $activeClass . ' rounded-pill btn-sm px-3 category-tag-edit-' . $e['id'] . '" 
                                          onclick="selectCategoryEdit(this, ' . $cat['id'] . ', ' . $e['id'] . ')">' .
                                                            htmlspecialchars($cat['nom']) .
                                                            '</button>';
                                                    }
                                                }
                                                ?>
                                          </div>
                                      </div>

                                      <div class="col-md-6">
                                          <label class="form-label fw-bold text-secondary small text-uppercase">Date</label>
                                          <div class="input-group">
                                              <span class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                                      class="bi bi-calendar-event"></i></span>
                                              <input type="date" name="date_event"
                                                  class="form-control bg-light border-start-0 rounded-end-3 py-3"
                                                  value="<?= htmlspecialchars($e['date_event']) ?>" required>
                                          </div>
                                      </div>

                                      <div class="col-md-6">
                                          <label class="form-label fw-bold text-secondary small text-uppercase">Time</label>
                                          <div class="input-group">
                                              <span class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                                      class="bi bi-clock"></i></span>
                                              <input type="time" name="heure"
                                                  class="form-control bg-light border-start-0 rounded-end-3 py-3"
                                                  value="<?= !empty($e['heure']) ? date('H:i', strtotime($e['heure'])) : '' ?>">
                                          </div>
                                      </div>

                                      <div class="col-12">
                                          <label class="form-label fw-bold text-secondary small text-uppercase">Description</label>
                                          <div class="input-group">
                                              <span class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                                      class="bi bi-text-paragraph"></i></span>
                                              <textarea name="description" class="form-control bg-light border-start-0 rounded-end-3 py-3"
                                                  rows="4" required><?= htmlspecialchars($e['description']) ?></textarea>
                                          </div>
                                      </div>

                                      <div class="col-12">
                                          <label class="form-label fw-bold text-secondary small text-uppercase">Location</label>
                                          <div class="input-group">
                                              <span class="input-group-text bg-light border-end-0 rounded-start-3 ps-3 text-muted"><i
                                                      class="bi bi-geo-alt"></i></span>
                                              <input type="text" name="lieu" class="form-control bg-light border-start-0 rounded-end-3 py-3"
                                                  value="<?= htmlspecialchars($e['lieu']) ?>" required>
                                          </div>
                                      </div>

                                      <!-- NEW: Capacity Slider (Added correctly) -->
                                      <div class="col-12">
                                          <label class="form-label fw-bold text-secondary small text-uppercase d-flex justify-content-between">
                                              Max Participants
                                              <span class="badge bg-primary rounded-pill" id="capacityValueEdit<?= $e['id'] ?>"><?= $e['capacite'] ?? 50 ?></span>
                                          </label>
                                          <div class="d-flex align-items-center gap-3 p-3 bg-light rounded-3 border">
                                              <i class="bi bi-person text-muted"></i>
                                              <input type="range" class="form-range" name="capacite" min="10" max="1000" step="10"
                                                  value="<?= $e['capacite'] ?? 50 ?>"
                                                  id="capacityRangeEdit<?= $e['id'] ?>"
                                                  oninput="document.getElementById('capacityValueEdit<?= $e['id'] ?>').textContent = this.value">
                                              <i class="bi bi-people-fill text-primary"></i>
                                          </div>
                                      </div>
                                      <!-- End Capacity Slider -->

                                  </div>
                              </div>
                              <div class="modal-footer border-top-0 p-4 bg-light bg-opacity-50">
                                  <button type="button" class="btn btn-light border-0 px-4 py-2 fw-semibold rounded-3"
                                      data-bs-dismiss="modal">Cancel</button>
                                  <button type="submit" class="btn px-5 py-2 fw-bold text-white rounded-3 shadow-sm hover-lift"
                                      style="background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%); border: none;">
                                      <i class="bi bi-check-lg me-2"></i> Save Changes
                                  </button>
                              </div>
                          </form>
                      </div>
                  </div>
              </div>