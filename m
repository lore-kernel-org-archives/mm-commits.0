Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398291;
	b=4IRn/6EQ4n5fVuIgrgTPDYAajkXb6xHwhCmFfx//K/cQSFyRDXc0WI6yS7Eit3LC5qDw
	 HyJNMjXtbwxNOmGVoWyXGw4I3+JyyQtUtmYkaM2usHTiy66WAfkh4hZO6w+2FIl7OxwI9
	 Cv+eYWyLjGkMzNpMzcvA0QLEbtMk5CJ01dghyDG5N8W851TAnMW32D+sFB/O5QKBC01hX
	 bjtJ3Fpa3BqXQ32M+9Q1PoSuD5SPQmQm8RCIEMK/1mxWnry3GAv/3YmcjYd8aWCC+HuuX
	 p0TW1VcGb7C7OgF0bGvbuqQzI+gCmAtyB3usb8aocbZz5fr26tFThR+iPYcayyOB2Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398291;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=Is74Qs0G/NO8Bj3+GjEmGKiCWw87KsLsjxhIAsRD+v8=;
	b=t4MFFYamIYXGRSYBGxMyCOpz1yQ/NxW9MaW/5GT9fUYD8PaSDXnK0XXU8HGc7reA96ZN
	 b9HKch0hR5SzJDMTCKFMYS7ipADyUaiHD4JdUBLockzMi+MUmpM9ML4uWjB08Ei0NP1t9
	 XLqPhK97DsU8S5zZ5b+lIPkswfjdnDsay7SAptj+FJ75UCjxJbHJ4UsppU1mI+r9H5M+8
	 lUpsX6iCUQkDFpG/i/Y5EoZJYMRNRMjCfXigH7m9xe98OH1dQ6eCytezpu91gqwL85+yC
	 AgEsNepnwioytARLM4cdhesOrso0Dy0fLk+de75wmzcOEJMGk5GEAER4m0jOiYZIOkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tB7Im9oa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F19C606A31D;
	Wed, 16 Dec 2026 05:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tB7Im9oa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E2C1F01562;
	Wed, 16 Dec 2026 05:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797398290;
	bh=Is74Qs0G/NO8Bj3+GjEmGKiCWw87KsLsjxhIAsRD+v8=;
	h=Date:From:To:Cc:Subject;
	b=tB7Im9oaCEKhktgBzw4jrRQbusylZF1x+1wSgGP+c1Mtuuwrox7ETj0osllJhJTZ8
	 ffGvzm4eQhqCwEf8VZeG7VtOboEAuZ/5OPNx+HC1Kp8VjnRIdO1lhUG49gJ2Wya6Mm
	 dqzpYQzZKRsNIfNfl0+EhPppHBV6OdRnH6iF/IPQ=
Date: Tue, 15 Dec 2026 21:18:10 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org, mm-commits@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [GIT PULL] mm.git MM updates for 7.5-rc1, second batch
Message-Id: <20261215211810.b9a46f1cc30610e419f33b1b@linux-foundation.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit


David, please merge this followup batch of merge window material.

This is the messy bit.  Numerous rejects against other MM trees which
you've already encountered and dealt with.  And I'm presently seeing
five upcoming conflicts versus non-MM trees.  Those, along with Mark
and Sasha's resolutions are:

fs/super.c, vs fs-next tree:
https://lore.kernel.org/axAWVwYB_NkDYXFa@sirena.org.uk/

kernel/fork.c, vs fs-next tree:
https://lore.kernel.org/ayAFeRxgM0RAyQjm@sirena.org.uk/

mm/alloc_tag.c, vs fs-next tree:
https://lore.kernel.org/ayAFbiq0ReugLA_F@sirena.org.uk/

tools/testing/selftests/cgroup/test_memcontrol.c, vs cgroup tree:
https://lore.kernel.org/ayAoMsUpNdgoESEg@sirena.org.uk/

mm/alloc_tag, vs fs-next tree:
https://lore.kernel.org/20261213184407.1714862-1-sashal@kernel.org


Thanks.


The following changes since commit 7e88edffe8d5810a4e2d64e6d46741918ce0ab80:

  selftests: cgroup: don't report success when socket() fails in tcp_client() (2026-12-12 00:50:16 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-stable-2026-12-15-20-58

for you to fetch changes up to 68d9de88d78d51fdc175aef5cb7b8be61336bc86:

  selftests: cgroup: fix pipe fd leak in test_memcg_sock() (2026-12-15 16:27:12 -0800)

----------------------------------------------------------------
mm.git review status for mm-stable-2026-12-15..mm-stable

Everything:

Total patches:       174
Fixes: tags:         76
cc:stable patches:   39
Reviews/patch:       2.03
Reviewed rate:       89%

Excluding DAMON:

Total patches:       171
Fixes: tags:         73
cc:stable patches:   37
Reviews/patch:       2.02
Reviewed rate:       89%

Excluding DAMON and selftests:

Total patches:       169
Fixes: tags:         72
cc:stable patches:   36
Reviews/patch:       2.03
Reviewed rate:       89%

Summary of patch series in this merge:

- "mm/mglru: frequency guided promotion (MGLRU-FG) and flag cleanup"
  (Kairui Song):

  Use access frequency to promote hot folios to younger generations.
  Improve active working set estimates and free up a page flag.

- "mm: Centralize vmemmap optimization code" (Muchun Song):

  Move the vmemmap remapping and shared tail page code out of hugetlb and
  sparse-vmemmap so other users can share it.

- "mm: mglru: fix swappiness behavior" (Barry Song (Xiaomi)):

  Use swappiness and refault rates to decide how much anonymous and file
  memory to scan.  Allow reclaim to reach the youngest generation under
  pressure to avoid premature OOMs.

- "alloc_tag: Introduce selective tracing for MAP" (Abhishek Bapat):

  Allow userspace to select allocation sites via /proc/allocinfo and trace
  individual allocations and frees at those sites.

- "mm/hugetlb: various fixes (2)" (David Hildenbrand (Arm)):

  Fix hugetlb reservation leaks, races involving shared PMD tables and a
  deadlock between hole punching and memory failure handling.  Correct
  several errors in hugetlb and cgroup accounting.

- "mm/vmscan: move tracepoints to mm/ and add MGLRU tracepoints"
  (Ridong Chen):

  Add tracepoints for MGLRU scanning and aging so we can tell which memcg
  and generations reclaim is working on and how much it scanned.

- "mm: Generalize HVO vmemmap population" (Muchun Song):

  Teach the generic vmemmap code to handle PMD mappings spanning sections.
  Use it on powerpc radix and fix uninitialized struct pages for
  ZONE_DEVICE memory.

- "mm: continue vma_flags_t conversion" (Lorenzo Stoakes (ARM)):

  Convert more VMA flag users in core MM, procfs, coredumps, uprobes, perf
  and the security modules to the bitmap interfaces.

- "mm/vma: ensure VMA flag operations are constant-folded"
  (Lorenzo Stoakes (ARM)):

  Get GCC and Clang to fold operations on constant VMA flags at compile
  time instead of building the bitmap on the stack at runtime.

- "alloc_tag: fixes for module tag area handling and the show_mem()
  report" (Suren Baghdasaryan):

  Fix error handling and leaks when reserving and releasing module tag
  areas.  Avoid unsafe locking when show_mem() reports allocation
  profiling data from interrupt context.

- "mm: batch of (urgentish?) fixes in oomk, cachestat, dev-migrate,
  percpu" (Lorenzo Stoakes (ARM)):

  Avoid killing a second process while the first OOM victim still has
  pages queued for freeing.  Fix cachestat() counts across folio splits
  and collapse, and spurious per-CPU allocation failures.

- "mm: multi-gen LRU: reduce memcg rotation overhead" (Max Kellermann):

  Make insertion at the tail of the memcg list constant time and avoid
  unnecessary rotations.  Fix soft lockups and RCU stalls on machines with
  tens of thousands of cgroups.

- "mm/mglru: deactivate anon folios into the oldest generation"
  (Ridong Chen):

  Put deactivated anonymous folios in the oldest generation so MADV_COLD
  and DAMOS_LRU_DEPRIO move them closer to eviction.

- "mm: kmemleak: fix the disable-time cleanup races" (Catalin Marinas):

  Serialize cleanup with concurrent changes to the object tree and stop
  dumping object contents once kmemleak has stopped tracking frees.

- "MAINTAINERS: remove inactive mm maintainers and reviewers"
  (Lorenzo Stoakes (ARM)):

  Update the MM entries to remove inactive maintainers and reviewers from
  the lists of people to whom patches are sent.

- "mm/mglru: fix a few reclaim issues" (Barry Song (Xiaomi)):

  Account for reparented folios outside the parent's generation range,
  avoid a reclaim versus compaction deadlock and restore vmpressure
  notifications for global reclaim.

- "mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss"
  (SJ Park):

  Avoid looping forever when walking physical address ranges whose page
  frame numbers won't fit in an unsigned long on some 32-bit systems.

- "userfaultfd: UFFDIO_MOVE fixes" (Mike Rapoport (Microsoft)):

  Keep clean THPs clean across UFFDIO_MOVE so MADV_FREE still works.
  Treat write-protected holes as holes instead of failing with -EFAULT.

Summary of the 30 singletons in this merge:

Fix a deadlock between legacy memcg reclaim and filesystem freeze and a
livelock when offlining a memcg under MGLRU.  Avoid OOM kills in idle
cgroups during zswap writeback.  Prevent silent data loss after a hugetlb
copy-on-write failure followed by a VMA split or mremap().  Widen mm_count
to avoid freeing an mm still in use on 64-bit machines.

Prefetching folios during MGLRU scanning improved random 4K pread()
throughput by 6.1% in an eight-thread test on an arm64 tablet with all
threads reclaiming from the same memcg.

----------------------------------------------------------------
Abhishek Bapat (5):
      alloc_tag: add trace events for tracing allocations
      alloc_tag: introduce IOCTLs to toggle allocation tracepoints
      alloc_tag: add a flags field to allocinfo_filter
      alloc_tag: extend allocinfo_filter to support tracing queries
      alloc_tag: add a test for trace state toggle and filtering

Adrian Huang (Lenovo) (1):
      mm/early_ioremap: remove unnecessary KERN_WARNING

Andrew Morton (1):
      mips: rename unroll() to avoid a Clang loop pragma collision

Aveline Noir (1):
      mm/hugetlb: serialize subpool release with folio reserve restoration

Barry Song (Xiaomi) (7):
      mm/mglru: avoid placing rejected folios below populated gen
      mm/mglru: run aging when one type is drained
      mm/mglru: restrict eviction accounting to eligible zones
      mm/mglru: reduce LRU lock contention by shrinking folio batches in inc_min_seq
      mm/mglru: make swappiness=1 file reclaim more aggressive
      mm/swap: remove unused swap_entry_order()
      mm/mglru: allow drained aging at extreme swappiness under higher pressure

Bo Zhang (1):
      mm/mglru: avoid scan anon while swapcache is low for GFP_NOIO allocation

Catalin Marinas (3):
      mm: kmemleak: take kmemleak_lock in the disable-time object cleanup
      mm: kmemleak: do not hex dump objects once free tracking has stopped
      mm: kmemleak: annotate the lockless accesses to the enable flags

Chris Mason (18):
      mm: cachestat: count each page only once
      mm: cachestat: restart the walk after each entry
      percpu: queue the balance work on an unbound workqueue
      mm/hmm: refuse secretmem VMAs in hmm_range_fault()
      mm/mglru: count all generations as evictable
      mm/mglru: test PG_lru before taking a folio reference
      mm/mglru: report root reclaim to memory.pressure_level
      mm/hugetlb: fix truncated copy result in UFFDIO_COPY
      hugetlbfs: fix deadlock between hole punching and memory failure
      hugetlbfs: recheck the vma range after the lock wait
      mm/hugetlb: don't zap non-present entries when unmapping a folio
      hugetlbfs: seal SHM_HUGETLB files against growth
      mm/hugetlb: unshare PMDs of a split VMA if allocating its lock fails
      mm/hugetlb_cgroup: track in-use folios per cgroup
      mm/hugetlb: resolve protnone faults without a uffd bit
      mm/execmem: make sure freed memory is removed from busy_areas
      mm: make mm_count an atomic_long_t
      mm/mglru: reparent without aging the parent memcg

Chuanhua Han (1):
      mm/mglru: fix the outdated can_swap field of the aging command

David Hildenbrand (Arm) (25):
      mm/hugetlb: restore the reservation if vma_needs_reservation() fails
      mm/hugetlb: restore the reservation when racing with another reservation
      mm/hugetlb: return the reservation to the subpool on error
      mm/hugetlb: report reservations that we actually added from hugetlb_reserve_pages()
      mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
      mm/hugetlb: always mark new page cache folios migratable
      mm/memfd: mark new hugetlb folios migratable
      mm/hugetlb: free surplus folios of other nodes on free
      mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
      fs/proc/task_mmu: don't clear VM_SOFTDIRTY on hugetlb VMAs
      hugetlbfs: fix integer overflow when punching holes
      hugetlbfs: don't zero poisoned pages in a hole punch
      hugetlbfs: don't overflow the pseudo VMA address in fallocate()
      hugetlbfs: don't overflow the end of the unmap range on 32-bit
      mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON
      hugetlbfs: zero all hugetlbfs-specific fields of new inodes
      mm/rmap: don't fail unmapping hugetlb folios from private VMAs
      mm/hugetlb: only check PMD table sharing for PMD-sized folios
      mm/migrate: check hugetlb PMD sharing in move_pages()
      mm/hugetlb: don't share page tables of a VMA during mprotect()
      mm/hugetlb: don't unshare PMDs without PMD table sharing
      mm/hugetlb: count migration entries at fork and unmap
      mm/hugetlb: stop accounting HugetlbPages once PMD tables were shared
      mm/hugetlb_cgroup: charge faults to mm->owner
      mailmap: map old mail addresses of active MM contributors

Enze Li (1):
      mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()

Gaofei Lyu (2):
      mm/mglru: run aging when pages are rare outside the youngest gen
      mm/mglru: avoid prolonged anon reclaim with swappiness=200

Harry Yoo (Meta) (1):
      mm: memcg: always move nr_pages on reparenting for all zones

Hongfu Li (1):
      mm/hugetlb: always wait for free_hpage_work in test_pages_isolated()

Hui Zhu (1):
      Revert "mm: memcg: skip the RCU lock when the memcg is not dying"

Jianyue Wu (1):
      mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap

Jin Huang (1):
      selftests: cgroup: fix pipe fd leak in test_memcg_sock()

Kairui Song (25):
      mm/mglru: report evictable sizes per type
      mm/mglru: extract lruvec_populated_min_seq() helper
      mm/mglru: reclaim from the oldest populated gen
      mm/mglru: lift the forced protection of reclaimer
      mm/mglru: skip zones above reclaim_idx instead of rotating them
      mm/mglru: return for unavailable anon reclaim earlier
      mm/mglru: balance anon and file scan budget by refault rate
      mm/mglru: lift youngest gen protection for higher priority
      mm/memcontrol: allow update of LRU statistic without holding LRU lock
      mm/memcontrol: avoid potential counter leak when reparenting local stats
      mm/memcg: add folio-based lruvec live helper
      mm/mglru: make generation page counters atomic
      mm/mglru: frequency guided workingset promotion (MGLRU-FG)
      mm/mglru: make folio lru referenced times count a generic API
      mm/mglru: move add/del LRU size accounting out of lru_gen_update_size()
      mm/mglru, gup: mark folios referenced via a fast helper
      mm/mglru, smaps: convert to LRU refs based operations for MGLRU
      mm/damon: convert to LRU refs based operations for MGLRU
      mm/khugepaged: convert to LRU refs based operations for MGLRU
      mm/madvise: adapt for LRU refs based operations for MGLRU
      mm: factor out folio_mark_accessed_vma()
      mm/huge_memory: mark folio as accessed more accurately on split
      mm/mglru: make PG_workingset helpers work based on folio LRU refs
      mm/mglru: folio LRU refs based active/inactive number accounting
      mm/mglru: make folio_inc_lru_refs lruvec lockless

Lorenzo Stoakes (ARM) (28):
      mm/vma: fix mk_vma_flags() failing to constant-fold
      mm/vma: ensure constant-folding of VMA flag operations
      mm/mmap: free gathered pages before MMF_OOM_SKIP
      percpu: fix contig hints that are too low
      percpu: search the whole reserved chunk
      mm/filemap: convert fault and readahead logic to use vma_flags_t
      mm/madvise: convert madvise_vma_behavior() to use vma_flags_t
      mm: convert miscellaneous VMA flag tests to use vma_flags_t
      fs/proc/task_mmu: convert VMA flag tests to use vma_flags_t
      fs/coredump: convert vma_dump_size() to use vma_flags_t
      uprobes: convert VMA flag tests to use vma_flags_t
      perf: convert VMA flag tests to use vma_flags_t
      apparmor: convert VMA flag tests to use vma_flags_t
      ima: convert VMA flag tests to use vma_flags_t
      ipe: convert VMA flag tests to use vma_flags_t
      MAINTAINERS: remove inactive per-cpu maintainers
      MAINTAINERS: remove inactive memory failure reviewer
      MAINTAINERS: remove inactive GUP reviewers
      MAINTAINERS: remove inactive migration reviewers
      MAINTAINERS: remove inactive MGLRU reviewers
      MAINTAINERS: remove inactive swap reviewer
      MAINTAINERS: remove inactive KSM reviewer
      MAINTAINERS: remove inactive slab reviewers
      MAINTAINERS: remove inactive zswap reviewer
      MAINTAINERS: remove inactive KHO reviewer
      MAINTAINERS: remove inactive THP reviewers
      MAINTAINERS: remove inactive VMA reviewers
      MAINTAINERS: remove inactive rmap reviewer

Max Kellermann (5):
      include/linux/rculist_nulls: add hlist_nulls_add_behind_last_rcu()
      mm/vmscan: move code to lru_gen_{add,del}_memcg()
      mm/mglru: cache the last memcg node, make tail insertion constant time
      mm/mglru: avoid redundant rotations of young memcgs
      mm/mglru: reschedule between memcg reclaim attempts

Mike Rapoport (Microsoft) (3):
      userfaultfd: keep clean THPs clean in UFFDIO_MOVE
      userfaultfd: move write-protected holes like holes in UFFDIO_MOVE
      MAINTAINERS: add tree for execmem, secretmem and userfaultfd

Mingyu Li (1):
      mm/hugetlb: restore -ENOMEM on UFFDIO_COPY allocation failure

Muchun Song (16):
      mm/sparse-vmemmap: use page-table constructors for runtime tables
      mm/sparse-vmemmap: align page-table helpers with core MM
      mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
      mm/sparse-vmemmap: support PMD mappings spanning sections
      powerpc/mm: remove radix-specific vmemmap PMD overrides
      powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
      powerpc/mm: reuse generic HVO vmemmap population
      mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
      mm/hugetlb_vmemmap: rename vmemmap page list helpers
      mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
      mm/vmemmap-optimization: move folio vmemmap remapping helpers
      mm/vmemmap-optimization: move common helpers out of sparse-vmemmap
      mm/vmemmap-optimization: make vmemmap_shared_tail_page() static
      MAINTAINERS: add vmemmap optimization reviewers
      mm/hugetlb_vmemmap: disable HVO with KMSAN
      mm/vmemmap-optimization: remove the single replacement page assumption

Nikolai Dokutovich (1):
      percpu: add kernel-doc summary for pcpu_block_refresh_hint()

Ridong Chen (12):
      mm/memcontrol: drop unused vmscan tracepoint include
      mm/vmscan: move vmscan tracepoints to a local header
      mm/vmscan: move struct scan_control to a dedicated header
      mm/vmscan: pass scan_control to the vmscan tracepoints
      mm/mglru: add tracepoint for scan_folios()
      mm/mglru: add lruvec_gen_size() helper
      mm/mglru: add tracepoint for aging
      mm/mglru: pass a seq range to lru_gen_add_folio()
      mm/mglru: deactivate anon folios into the oldest generation
      mm/mglru: rename the generation offset in lru_gen_folio_seq()
      mm/mglru: skip the flags cmpxchg when nothing changes
      mm/mglru: prefetch the previous folio in scan_folios()

SJ Park (2):
      mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
      mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()

Suren Baghdasaryan (3):
      alloc_tag: preserve the error when reserving a module tag area fails
      alloc_tag: do not leak module tag areas when removing them fails
      mm/show_mem: avoid unsafe locking when reporting allocation profiling

Tejun Heo (1):
      mm/vmscan: fix legacy memcg reclaim deadlock against filesystem freeze

Uladzislau Rezki (Sony) (1):
      mm/vmalloc: fix __GFP_NOFAIL retry after mapping failure

Warren Xiong (1):
      selftests/mm: check errno for MAP_FIXED_NOREPLACE collisions

Xuewen Wang (1):
      lib/test_vmalloc: check vrealloc page counts and data ranges

Yosry Ahmed (3):
      mm: zswap: rename mem_cgroup_zswap_writeback_enabled()
      mm: zswap: add folio_memcg_zswap_writeback_enabled()
      mm: zswap: avoid OOM kills during zswap writeback

 .mailmap                                           |   78 +-
 CREDITS                                            |    5 +
 Documentation/admin-guide/mm/multigen_lru.rst      |   23 +-
 Documentation/filesystems/proc.rst                 |    3 +-
 Documentation/mm/allocation-profiling.rst          |   73 +
 Documentation/mm/hugetlbfs_reserv.rst              |    4 +-
 MAINTAINERS                                        |   37 +-
 arch/mips/include/asm/r4kcache.h                   |    2 +-
 arch/mips/include/asm/unroll.h                     |    2 +-
 arch/powerpc/kvm/book3s_hv_uvmem.c                 |   10 +-
 arch/powerpc/mm/book3s64/radix_pgtable.c           |  167 +--
 arch/x86/kernel/tboot.c                            |    2 +-
 drivers/firmware/efi/efi.c                         |    2 +-
 fs/Kconfig                                         |    1 +
 fs/btrfs/compression.c                             |    1 +
 fs/coredump.c                                      |   16 +-
 fs/erofs/zdata.c                                   |    3 +-
 fs/hugetlbfs/inode.c                               |   56 +-
 fs/proc/task_mmu.c                                 |   60 +-
 fs/proc/task_nommu.c                               |    4 +-
 fs/super.c                                         |    7 +
 include/linux/alloc_tag.h                          |  114 +-
 include/linux/codetag.h                            |    5 +-
 include/linux/fs/super.h                           |    1 +
 include/linux/huge_mm.h                            |    4 +-
 include/linux/hugetlb.h                            |   26 +-
 include/linux/hugetlb_cgroup.h                     |   30 +-
 include/linux/ksm.h                                |    4 +-
 include/linux/leafops.h                            |   11 +
 include/linux/memcontrol.h                         |   86 +-
 include/linux/mm.h                                 |  111 +-
 include/linux/mm_inline.h                          |  456 ++++--
 include/linux/mm_types.h                           |   20 +-
 include/linux/mmzone.h                             |  165 ++-
 include/linux/oom.h                                |    9 +
 include/linux/page-flags.h                         |    2 -
 include/linux/rculist_nulls.h                      |   36 +-
 include/linux/sched/mm.h                           |    8 +-
 include/linux/userfaultfd_k.h                      |   24 +-
 include/linux/vmemmap-optimization.h               |   41 +-
 include/trace/events/alloc_tag.h                   |  122 ++
 include/uapi/linux/alloc_tag.h                     |   37 +-
 kernel/bounds.c                                    |    2 +-
 kernel/events/core.c                               |   26 +-
 kernel/events/uprobes.c                            |   12 +-
 kernel/fork.c                                      |    2 +-
 lib/test_hmm.c                                     |    4 +-
 lib/test_vmalloc.c                                 |  104 +-
 mm/Makefile                                        |    2 +
 mm/alloc_tag.c                                     |  276 +++-
 mm/damon/core.c                                    |   15 +-
 mm/damon/paddr.c                                   |   11 +-
 mm/damon/vaddr.c                                   |    2 +-
 mm/debug.c                                         |    4 +-
 mm/early_ioremap.c                                 |    2 +-
 mm/execmem.c                                       |   18 +-
 mm/filemap.c                                       |   70 +-
 mm/folio.c                                         |  114 +-
 mm/gup.c                                           |    6 +-
 mm/hmm.c                                           |   10 +-
 mm/huge_memory.c                                   |   18 +-
 mm/hugetlb.c                                       |  446 ++++--
 mm/hugetlb_cgroup.c                                |   66 +-
 mm/hugetlb_cma.c                                   |    1 +
 mm/hugetlb_vmemmap.c                               |  406 +-----
 mm/hugetlb_vmemmap.h                               |   24 -
 mm/init-mm.c                                       |    2 +-
 mm/internal.h                                      |    3 +-
 mm/khugepaged.c                                    |   12 +-
 mm/kmemleak.c                                      |   73 +-
 mm/ksm.c                                           |    8 +-
 mm/madvise.c                                       |   99 +-
 mm/memcontrol.c                                    |   44 +-
 mm/memfd.c                                         |    1 +
 mm/memory.c                                        |    4 +-
 mm/mempolicy.c                                     |    6 +-
 mm/migrate.c                                       |   33 +-
 mm/mmap.c                                          |    9 +-
 mm/mmap_lock.c                                     |    6 +-
 mm/mmu_notifier.c                                  |    4 +-
 mm/mremap.c                                        |    2 +-
 mm/msync.c                                         |    4 +-
 mm/oom_kill.c                                      |    8 +-
 mm/page_alloc.c                                    |    4 +-
 mm/page_io.c                                       |    6 +-
 mm/pagewalk.c                                      |    2 +-
 mm/percpu.c                                        |   84 +-
 mm/rmap.c                                          |   10 +-
 mm/show_mem.c                                      |   35 +-
 mm/shrinker.c                                      |    2 +-
 mm/slub.c                                          |    6 +-
 mm/sparse-vmemmap.c                                |  320 ++---
 mm/swap.h                                          |    2 -
 include/trace/events/vmscan.h => mm/trace_vmscan.h |  198 ++-
 mm/userfaultfd.c                                   |    2 +-
 mm/vma.c                                           |    2 +-
 mm/vma.h                                           |    6 +-
 mm/vmalloc.c                                       |    6 +-
 mm/vmemmap-optimization.c                          |  560 ++++++++
 mm/vmscan.c                                        | 1471 ++++++++++++--------
 mm/vmscan.h                                        |  135 ++
 mm/workingset.c                                    |   47 +-
 mm/zswap.c                                         |   36 +-
 security/apparmor/lsm.c                            |    2 +-
 security/integrity/ima/ima_main.c                  |    2 +-
 security/ipe/hooks.c                               |    2 +-
 .../selftests/alloc_tag/allocinfo_ioctl_test.c     |  114 +-
 tools/testing/selftests/cgroup/test_memcontrol.c   |    9 +-
 tools/testing/selftests/mm/map_fixed_noreplace.c   |    8 +
 tools/testing/vma/include/dup.h                    |   98 +-
 tools/testing/vma/include/stubs.h                  |    6 +-
 111 files changed, 4474 insertions(+), 2528 deletions(-)
 create mode 100644 include/trace/events/alloc_tag.h
 rename include/trace/events/vmscan.h => mm/trace_vmscan.h (75%)
 create mode 100644 mm/vmemmap-optimization.c
 create mode 100644 mm/vmscan.h


