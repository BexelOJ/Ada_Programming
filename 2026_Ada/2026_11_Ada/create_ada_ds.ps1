
# ============================================================
# ADA DATA STRUCTURES - DIRECTORY AND FILE GENERATOR
# Platform : Windows 10
# Date     : 2026-11-28
# ============================================================

param(
    [string]$Root = $PSScriptRoot
)

$Created = 0
$Skipped = 0

function Create-Group {
    param(
        [string]$Directory,
        [string[]]$Files
    )

    $Target = Join-Path $Root $Directory

    New-Item -ItemType Directory -Path $Target -Force |
        Out-Null

    foreach ($File in $Files) {

        $FilePath = Join-Path $Target $File

        if (Test-Path $FilePath) {
            Write-Host "[SKIP]   $FilePath" -ForegroundColor Yellow
            $script:Skipped++
        }
        else {
            New-Item -ItemType File -Path $FilePath |
                Out-Null

            Write-Host "[CREATE] $FilePath" -ForegroundColor Green
            $script:Created++
        }
    }
}

# ============================================================
# 01. FUNDAMENTALS
# ============================================================

Create-Group "01_Fundamentals" @(
    "ada_20261128_ds_array_01.adb"
    "ada_20261128_ds_array_02.adb"
    "ada_20261128_ds_multidimensional_array_01.adb"
    "ada_20261128_ds_constrained_array_01.adb"
    "ada_20261128_ds_unconstrained_array_01.adb"
    "ada_20261128_ds_dynamic_array_01.adb"
    "ada_20261128_ds_record_01.adb"
    "ada_20261128_ds_enumeration_01.adb"
    "ada_20261128_ds_variant_record_01.adb"
    "ada_20261128_ds_array_of_records_01.adb"
)

# ============================================================
# 02. LINEAR DATA STRUCTURES
# ============================================================

Create-Group "02_Linear" @(
    "ada_20261128_ds_singly_linked_list_01.adb"
    "ada_20261128_ds_singly_linked_list_02.adb"
    "ada_20261128_ds_doubly_linked_list_01.adb"
    "ada_20261128_ds_circular_linked_list_01.adb"
    "ada_20261128_ds_stack_01.adb"
    "ada_20261128_ds_stack_02.adb"
    "ada_20261128_ds_queue_01.adb"
    "ada_20261128_ds_circular_queue_01.adb"
    "ada_20261128_ds_deque_01.adb"
    "ada_20261128_ds_priority_queue_01.adb"
)

# ============================================================
# 03. ASSOCIATIVE DATA STRUCTURES
# ============================================================

Create-Group "03_Associative" @(
    "ada_20261128_ds_hash_table_01.adb"
    "ada_20261128_ds_hash_collision_01.adb"
    "ada_20261128_ds_hash_chaining_01.adb"
    "ada_20261128_ds_hash_open_addressing_01.adb"
    "ada_20261128_ds_set_01.adb"
    "ada_20261128_ds_map_01.adb"
    "ada_20261128_ds_dictionary_01.adb"
)

# ============================================================
# 04. TREES
# ============================================================

Create-Group "04_Trees" @(
    "ada_20261128_ds_binary_tree_01.adb"
    "ada_20261128_ds_binary_search_tree_01.adb"
    "ada_20261128_ds_tree_traversal_01.adb"
    "ada_20261128_ds_avl_tree_01.adb"
    "ada_20261128_ds_red_black_tree_01.adb"
    "ada_20261128_ds_min_heap_01.adb"
    "ada_20261128_ds_max_heap_01.adb"
    "ada_20261128_ds_b_tree_01.adb"
    "ada_20261128_ds_b_plus_tree_01.adb"
    "ada_20261128_ds_trie_01.adb"
)

# ============================================================
# 05. GRAPHS
# ============================================================

Create-Group "05_Graphs" @(
    "ada_20261128_ds_graph_01.adb"
    "ada_20261128_ds_adjacency_matrix_01.adb"
    "ada_20261128_ds_adjacency_list_01.adb"
    "ada_20261128_ds_bfs_01.adb"
    "ada_20261128_ds_dfs_01.adb"
    "ada_20261128_ds_dijkstra_01.adb"
    "ada_20261128_ds_bellman_ford_01.adb"
    "ada_20261128_ds_floyd_warshall_01.adb"
    "ada_20261128_ds_kruskal_01.adb"
    "ada_20261128_ds_prim_01.adb"
    "ada_20261128_ds_topological_sort_01.adb"
)

# ============================================================
# 06. ADVANCED DATA STRUCTURES
# ============================================================

Create-Group "06_Advanced" @(
    "ada_20261128_ds_disjoint_set_01.adb"
    "ada_20261128_ds_segment_tree_01.adb"
    "ada_20261128_ds_fenwick_tree_01.adb"
    "ada_20261128_ds_sparse_table_01.adb"
    "ada_20261128_ds_suffix_array_01.adb"
    "ada_20261128_ds_suffix_tree_01.adb"
    "ada_20261128_ds_bloom_filter_01.adb"
    "ada_20261128_ds_skip_list_01.adb"
    "ada_20261128_ds_rope_01.adb"
)

# ============================================================
# 07. CONCURRENT DATA STRUCTURES
# ============================================================

Create-Group "07_Concurrent" @(
    "ada_20261128_ds_protected_stack_01.adb"
    "ada_20261128_ds_protected_queue_01.adb"
    "ada_20261128_ds_concurrent_queue_01.adb"
    "ada_20261128_ds_bounded_buffer_01.adb"
    "ada_20261128_ds_producer_consumer_01.adb"
    "ada_20261128_ds_thread_safe_list_01.adb"
)

# ============================================================
# 08. ADA STANDARD CONTAINERS
# ============================================================

Create-Group "08_Ada_Containers" @(
    "ada_20261128_ds_containers_vectors_01.adb"
    "ada_20261128_ds_containers_doubly_linked_lists_01.adb"
    "ada_20261128_ds_containers_hashed_sets_01.adb"
    "ada_20261128_ds_containers_ordered_sets_01.adb"
    "ada_20261128_ds_containers_hashed_maps_01.adb"
    "ada_20261128_ds_containers_ordered_maps_01.adb"
    "ada_20261128_ds_containers_bounded_vectors_01.adb"
    "ada_20261128_ds_containers_bounded_hashed_maps_01.adb"
    "ada_20261128_ds_containers_bounded_ordered_maps_01.adb"
    "ada_20261128_ds_containers_synchronized_queues_01.adb"
)

# ============================================================
# SUMMARY
# ============================================================

Write-Host ""
Write-Host "============================================================"
Write-Host " ADA DATA STRUCTURES - GENERATION COMPLETE"
Write-Host "============================================================"

Write-Host "Root Directory : $Root"
Write-Host "Directories    : 8"
Write-Host "Files Created  : $Created"
Write-Host "Files Skipped  : $Skipped"
Write-Host "Total Files    : $($Created + $Skipped)"

Write-Host "============================================================"

