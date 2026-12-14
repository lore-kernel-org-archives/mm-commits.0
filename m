Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223769;
	b=tk4EaM5t/P/ee8bE6eQ3yUPJVb+p0v7DIcExy7R0BEBoSDwNIKQvJpZ1wwsahH47PwMU
	 wHwNreBUhL35r7mm8dnrBrGEKR6O8dCLc0+1Wz84hXlcngNBrg5s48OUr6Mzzl/8jhlzz
	 uqH3P8CCNyKlYOmQlVUa/Nwh7wL/lSum1DilfjLlTjtXySldz8xTQQsadgXFaKMD+ZvYQ
	 4OFC9FnIWly6DtQxs4NF+1QW4irfslwRuql+B2ipe6jdo0i8Npaasa8YMWEynp+rlXMKv
	 wgFkWoY+scXp3UbLGHb0PwtKPyfR3sOSy3csjki3HjBEjy0wLZomOxghGYII4q7nxDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223769;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=uqUTbUSIm8QFuZKlWCRxjmiGMGeohOHz5aGMHDg5N24=;
	b=oYH6TQZukAnmCCTnEaV/F5fKqR8ll216oS0CZLer/DX4CwBJnDNbVpgk/rF9EcdnNj4a
	 az945eu0Nmhv+BlKvejDwHTH5xT3N0J9DlZSxQ25dKKjly264AiPjJBRVyycqeSq188Vx
	 Y/5CIhYIv09/GWLn3Sw7gRiEhm3WjuB2odVeSN3Lc3BQ7ApGi4lSntIqGDKoeG/Byvl4Y
	 SU0N1P70AgE79KwFf01Ji/+ezuzbqDBOFS4yCHQkLLXzqPwr7Hd2YOU2Xrvv3413Qvnr6
	 tZQMbtZoBWxMo6mIBARtMpQjo9/TuolLvexYlmXO74RzBrFYHCeRIGUJuSvGRmpSYSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AzPcspAA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF09606A31D;
	Mon, 14 Dec 2026 04:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AzPcspAA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E741F00936;
	Mon, 14 Dec 2026 04:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797223769;
	bh=uqUTbUSIm8QFuZKlWCRxjmiGMGeohOHz5aGMHDg5N24=;
	h=Date:From:To:Cc:Subject;
	b=AzPcspAAC55em+ZHwfYyfiTO9xLpHmFoK3HpQvYDZRnNc12JJfApANRZEUPcbHkhm
	 1bYZX0UT0Sr08lbqLQRYz7oxcRMFKiOOIG8icV731O8nrP3uaNa0OKWmUcasTEAix/
	 jARoblOcGHBdQWUVPy23tmFKZp/KEiUBlQYOa1ow=
Date: Sun, 13 Dec 2026 20:49:28 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org, mm-commits@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [GIT PULL] mm.git MM updates for 7.5-rc1, first batch
Message-Id: <20261213204928.054583c406935e88959c4b6c@linux-foundation.org>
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
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable


David, please merge this first batch of mm.git MM updates for the upcoming
merge window.

I know of no intra-MM conflicts.  I know of one upcoming conflict with
other trees:

fs/super.c, vs the vfs tree:
https://lore.kernel.org/all/axAWVwYB_NkDYXFa@sirena.org.uk/

Thanks.



The following changes since commit 36727e33dc6a7655d52370afb22696a0b418d70c:

  myri10ge: fix arm64 build error (2026-12-07 12:31:04 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-stable-2026=
-12-13-20-23

for you to fetch changes up to 7e88edffe8d5810a4e2d64e6d46741918ce0ab80:

  selftests: cgroup: don't report success when socket() fails in tcp_client=
() (2026-12-12 00:50:16 -0800)

----------------------------------------------------------------
mm.git review status for linus..mm-stable

Everything:

Total patches:       468
Fixes: tags:         174
cc:stable patches:   62
Reviews/patch:       1.68
Reviewed rate:       85%

Excluding DAMON:

Total patches:       374
Fixes: tags:         172
cc:stable patches:   62
Reviews/patch:       1.71
Reviewed rate:       84%

Excluding DAMON and selftests:

Total patches:       324
Fixes: tags:         153
cc:stable patches:   62
Reviews/patch:       1.84
Reviewed rate:       85%

Summary of patch series in this merge:

- "zram: redesign zcomp and rework backends" (Sergey Senozhatsky):

  Separate compression and decompression streams to address priority
  inversion between readers and writers. Reduce the memory consumption of
  the compression backends and share decompression resources.

- "selftests/mm: add MADV_COLD and MADV_PAGEOUT contract tests"
  (Gregory Price (Meta)):

  Add comprehensive tests of MADV_COLD and MADV_PAGEOUT, covering partial
  THPs, shared mappings, range handling and file permissions.

- "mm/damon: let users report their data attribute findings" (SJ Park):

  Allow userspace and other kernel components to supply information about
  memory to DAMON. Make that information available to monitoring probes
  and memory management schemes.

- "zsmalloc: redesign object alloc API" (Sergey Senozhatsky):

  Embed zsmalloc object handles directly in their zram and zswap entries,
  eliminating an allocation and saving eight bytes per stored page.
  Combine object allocation and writing to reduce locking overhead.

- "mm/hugetlb: various fixes" (David Hildenbrand (Arm)):

  Fix a collection of HugeTLB reservation, pool accounting, truncation and
  allocation bugs. Correct the ordering of TLB invalidation and reverse
  mapping removal to preserve copy-on-write semantics.

- "KMSAN: Move per-page metadata out of struct page" (Muchun Song):

  Store KMSAN metadata in page extensions so reinitialization of gigantic
  HugeTLB page descriptors doesn't lose it. Restore the size of struct
  page to 64 bytes on x86-64 KMSAN kernels.

- "mm: Unify memmap initialization for compound pages" (Muchun Song):

  Share the initialization of compound ZONE_DEVICE and boot-time gigantic
  HugeTLB pages. Consolidate the associated pageblock and CMA initializatio=
n.

- "mm: Decouple folio-based vmemmap optimization from HugeTLB"
  (Muchun Song):

  Separate the generic folio vmemmap optimization and restoration
  operations from HugeTLB policy, preparing them for use by other
  compound-page users.

- "mm/vmalloc: Speed up ioremap, vmalloc and vmap with contiguous memory"
  (Wen Jiang):

  Speed up mapping physically contiguous memory by batching page-table
  updates and avoiding repeated walks. Enable large mappings for vmap()
  where the architecture and alignment permit.

- "userfaultfd: assorted fixes (part 1)" (Tal Zussman):

  Fix several userfaultfd bugs affecting write protection, access tracking,
  page movement and registration. Also fix incorrect handling of zeroing
  requests against private file mappings.

- "memcg: clean up memory.high enforcement" (Shakeel Butt):

  Simplify memory.high enforcement and perform reclaim for remote charges
  and kernel threads in the appropriate memory cgroup, rather than relying
  on the charging task's return to userspace.

- "mm/damon: treat DAMOS core filters as a primary target selection method"
  (SJ Park):

  Apply DAMOS core filters during initial target selection rather than
  repeatedly checking them in lower-level operations. Preserve the
  existing interpretation of the eligible_mem_bp quota goal.

- "Docs: damon: fix grammar and typos" (SJ Park):

  Improve the wording and readability of the DAMON documentation.

- "mm/mlock: make zero length requests a no-op and reject wrapping ranges"
  (Jose A. Perez de Azpillaga):

  Make zero-length mlock() and munlock() requests consistently do nothing.
  Reject overflowing address ranges and add selftests for both cases.

- "mm: convert further simple mmap hooks to mmap_prepare"
  (Lorenzo Stoakes (ARM)):

  Continue converting drivers and filesystems from the deprecated mmap()
  callback to mmap_prepare(). No functional changes are intended.

- "mm: Simplify device DAX vmemmap optimization plumbing" (Muchun Song):

  Simplify device DAX vmemmap optimization now that its state is recorded
  in memory-section metadata. Remove redundant architecture-specific
  checks and dev_pagemap arguments.

- "mm: zswap: reduce request contention on loads" (Usama Arif):

  Separate zswap compression and decompression requests so loads no longer
  wait for stores. Avoid the zswap request lock altogether when using
  synchronous decompressors.

- "zram: zsmalloc: speed up zspage free path" (Sergey Senozhatsky):

  Free the pages of a zspage in batches and move frequently updated zram
  statistics into per-CPU storage, reducing cacheline contention.

- "kselftest: mm: remove HPAGE_SIZE and HPAGE_SHIFT macro"
  (Yeoreum Yun):

  Replace hardcoded hugepage size assumptions in MM selftests with sizes
  obtained from the running kernel, fixing tests on non-4k-page systems.

- "mm: Simplify HugeTLB vmemmap optimization code" (Muchun Song):

  Remove obsolete checks, arguments and helpers from the HugeTLB vmemmap
  optimization code. Consolidate its checks for architecture support.

- "mm/mremap: fix accounting on a partial move" (Josef Bacik):

  Fix a HugeTLB reservation leak when moving part of a mapping and correct
  committed-memory accounting when removal of the old mapping fails.

- "mm/damon/core: iterate over installed probes instead of DAMON_MAX_PROBES"
  (SJ Park):

  Limit the work of merging and splitting DAMON regions to the probes
  which are actually installed.

- "mm/damon: add sz_ops_filter_passed_last DAMOS stat" (SJ Park):

  Report the amount of memory which passed a DAMOS operations-layer
  filter during the most recent application interval, so userspace need
  not calculate it from cumulative counters.

- "mm: Generalize page table allocation helpers" (Muchun Song):

  Generalize the common PTE, PMD and PUD allocators to accommodate
  architecture-specific initialization and page-table sizes. Correct the
  handling of kernel page-table allocation flags and descriptors.

- "mm/damon: various fixes and cleanup of code, test, and docs" (SJ Park):

  Fix MMU notifier range handling, 32-bit statistics overflow and
  unnecessary folio isolation during migration. Also improve DAMON's
  tests and documentation.

- "mm/swap, zswap: fix stale zswap data and swap-in bugs" (Kairui Song):

  Fix data corruption involving stale zswap entries and swap-file extent
  boundaries. Correct memory pressure accounting for swap-in operations.

- "memcg: Misc cleanup and perf improvement for TCP." (Kuniyuki Iwashima):

  Move expensive memory cgroup uncharging operations outside the per-CPU
  stock lock. Testing showed substantially improved TCP throughput on
  large machines, particularly under heavy connection loads.

- "mm: restore per-memcg reclaim for NONSLAB shrinkers under nokmem"
  (Qinyun Tan):

  Restore per-memory-cgroup reclaim of partially unmapped THPs and zswap
  entries when kernel memory accounting is disabled.

- "zram: fix pCPU stream access vs CPU-hotplug races"
  (Sergey Senozhatsky):

  Fix the lifetime and publication of per-CPU compression streams when
  CPUs are being brought online.

- "mm: reworked AI-generated VMA and mremap fixes"
  (Lorenzo Stoakes (ARM)):

  Fix several VMA and mremap() bugs which can cause memory corruption,
  deadlocks and incorrect memory accounting. Strengthen address-range
  and mapping protection checks.

- "mm: Track vmemmap optimization state in shared backing pages"
  (Muchun Song):

  Record vmemmap optimization state in the shared backing pages themselves.
  Eliminate separate HugeTLB state tracking and prepare for additional
  users of shared vmemmap backing.

- "mm/userfaultfd: recheck WP registration in the hugetlb UFFDIO_COPY retry"
  (Jose A. Perez de Azpillaga):

  Revalidate HugeTLB write-protection registration when retrying
  UFFDIO_COPY, preventing stale protection state. Add a regression test.

- "memcg: reduce cacheline contention from lruvec stat" (Joanne Koong):

  Separate frequently accessed memory cgroup statistics from LRU fields
  which are heavily modified. Improve concurrent page fault and freeing
  rates, particularly for shmem workloads.

- "mm/damon: update documents for mm-next onboarding" (SJ Park):

  Update MAINTAINERS and DAMON's maintainer documentation for the move
  to the separate DAMON tree and the MM integration tree.

- "mm/damon/tests: add KUnit coverage for age_ms filters" (SJ Park):

  Test DAMOS age filters, including invalid ranges, range boundaries and
  changes to monitoring intervals.

- "zram: a set of trivial code cleanups and tweaks" (Sergey Senozhatsky):

  Tidy zram's initialization, allocation and parameter validation code.
  Avoid unnecessary allocations on error paths.

- "mm: AI-generated fixes for coda, madvise, mprotect and PAGEMAP_SCAN"
  (Lorenzo Stoakes (ARM)):

  Fix Coda mapping lifetime handling, inappropriate OOM reporting,
  unbalanced MMU notifications and PAGEMAP_SCAN permission checking.

- "mm/damon/sysfs: refactor state input matching" (SJ Park):

  Simplify the handling of DAMON sysfs state commands by keeping command
  names and their associated values together.

- "mm: Enforce read-only shared vmemmap tail mappings" (Muchun Song):

  Make shared vmemmap tail mappings read-only when they are established,
  protecting device DAX metadata and eliminating a separate HugeTLB
  write-protection pass.

- "mm/damon: add paddr kunit and replace weird "same to" uses in design doc"
  (SJ Park):

  Add KUnit coverage of physical-address unit conversions and improve
  the wording of the DAMON design documentation.

- "mm/hugetlb: Fix CMA parsing, flags and usage accounting"
  (Kaitao Cheng):

  Fix HugeTLB CMA parameter parsing, preserve persistent folio flags
  when returning folios to the pool and correct NR_HUGETLB accounting.

- "mm/vmscan: remove obsolete offlined memcg reclaim handling"
  (T.J. Mercier):

  Remove special reclaim handling for offline memory cgroups, now that
  their LRU folios are reparented before offlining.

- "fs/proc: fix PAGEMAP_SCAN walk_end after a buffer refill"
  (Matthew Salsamendi):

  Correct the address returned by PAGEMAP_SCAN when continuing a walk
  after refilling its output buffer. Add regression coverage.

- "mm: Remove pagetable_dtor_free()" (Muchun Song):

  Remove redundant page-table destructor calls now that the common
  pagetable_free() path handles them.

- "mm/hugetlb_vmemmap: Fix HVO races and deadlock" (Muchun Song):

  Fix races in hardware-poison state handling and page-table splitting,
  and eliminate a possible reclaim deadlock during vmemmap optimization.

- "selftests/mm: fix userfaultfd tests with CONFIG_PTE_MARKER_UFFD_WP=3Dn"
  (Kalesh Singh):

  Run the userfaultfd write-protection tests appropriate to the memory
  types supported by the kernel configuration.

- "mm/zswap: batch the writeback IO" (Alexandre Ghiti):

  Batch and plug zswap writeback I/O during reclaim, allowing adjacent
  writes to be combined into larger requests.

- "userfaultfd: fixes for sashiko reports" (Mike Rapoport (Microsoft)):

  Fix synchronization when clearing userfaultfd state and preserve
  soft-dirty tracking when moving zero pages and THPs. Repair a selftest
  error path.

- "mm: multi-gen LRU: replace get_lruvec() with mem_cgroup_lruvec()"
  (Siddharth Chintamaneni):

  Remove MGLRU's private lruvec lookup helper in favor of the common
  memory cgroup helper.

- "word-at-a-time: let KASAN see load_unaligned_zeropad()" (Qiliang Yuan):

  Extend sanitizer checking to the inline assembly implementations of
  load_unaligned_zeropad() and add KUnit coverage.

- "mm, swap: keep hibernation swap slots out of the swap cache"
  (Kairui Song):

  Distinguish hibernation swap slots from ordinary swapped-out pages,
  preventing inappropriate swap readahead and caching of these slots.

- "mm/damon: cleanup region iterator and damon_reclaim user doc" (SJ Park):

  Simplify DAMON's region list iterators and improve the DAMON_RECLAIM
  documentation.

- "mm/damon: various improvements/cleanups for code, tests and comments"
  (SJ Park):

  Improve DAMON virtual-address migration efficiency and statistics.
  Remove redundant quota validation and tidy tests and comments.

- "mm: hugetlb: fix CMA-related issues" (Qi Zheng):

  Fix unnecessary early CMA reservations on 32-bit x86, permit long-term
  pinning of CMA-allocated HugeTLB folios and preserve allocation flags.

- "xarray: initialise the offset of a new root node" (Nickolai Zeldovich):

  Initialize root-node offsets so RCU readers cannot encounter stale
  offsets during tree expansion. Add a regression test.

- "mm/damon: introduce age_ms damos core filter type" (SJ Park):

  Allow DAMOS filters to select memory by age in milliseconds,
  independently of changes to the monitoring aggregation interval.

- "mm: fix memcg_data reads during a THP split" (Daejun Park):

  Correct the ordering of memory cgroup data initialization during THP
  splitting, preventing crashes in concurrent page-accounting readers.

- "selftests/mm: run the XFS-backed THP tests when xfs is a module"
  (Qiliang Yuan):

  Load the XFS module when needed by the THP tests and unload modules
  which the test script loaded when it finishes.

- "mm/damon/Kconfig: update documentation for features and kunit scopes"
  (SJ Park):

  Update DAMON's Kconfig descriptions to reflect its current facilities
  and clarify the scope of its KUnit tests.

- "mm: memcontrol: remove two unused helpers" (Tal Zussman):

  Remove two unused page-level memory cgroup API functions.

- "mm: only assert mmap and VMA locks if CONFIG_DEBUG_VM is set"
  (Lorenzo Stoakes (ARM)):

  Confine MM-specific locking assertions to debug kernels while retaining
  mmap_lock assertions when lockdep is enabled.

- "mm/hugetlb: clear the hugetlb flag before leaking a hwpoisoned folio"
  (Mani Tofigh):

  Fix handling of HugeTLB folios whose hardware-poison information could
  not be retained. Prevent memory offlining from looping indefinitely.

- "mm/damon: cleanup memcg_path_leak selftest and fix DAMON_RECLAIM age_ms"
  (SJ Park):

  Make DAMON_RECLAIM's minimum age work correctly with automatically
  adjusted monitoring intervals. Tidy a memory cgroup selftest.

- "mm/damon: aware attr-only mode in DAMOS quota region selection"
  (SJ Park):

  Use the monitored memory attributes when prioritizing regions for
  DAMOS quota enforcement in attribute-only monitoring mode.

- "fs/proc/task_mmu: smaps fixes for non-present and device-private PMDs"
  (Usama Arif):

  Correct accessed, dirty and proportional memory accounting in smaps
  for non-present and device-private PMD mappings.

- "mm/filemap: two smaller fixes" (David Hildenbrand (Arm)):

  Fix unnecessary fault retries involving userfaultfd markers and
  synchronize updates to the permitted page-cache folio order range.

- "mm/userfaultfd: fixes for unmap and fork events" (Chris Mason):

  Account memory allocated for userfaultfd unmap events to memory
  cgroups and fix a possible deadlock during fork event handling.

- "Docs/admin-guide/mm/damon: minor fixes" (SJ Park):

  Correct typos, copy-and-paste errors and an incorrect command example
  in the DAMON user documentation.

- "memcg: fix memcg stat updates made in NMI" (Shakeel Butt):

  Correct memory cgroup statistics updates from NMI context on
  architectures which require atomic operations for NMI safety.

- "mm/damon: add lru-active probe filter type" (SJ Park):

  Allow DAMON monitoring probes to determine the proportion of memory
  which is on active LRU lists.

- "mm: memcg: fix memory.high allocator throttling" (Hui Zhu):

  Fix arithmetic truncation and overflow which could defeat memory.high
  and memory.swap.high throttling, on both 32-bit and 64-bit kernels.

- "selftests: cgroup: fix error handling in test_memcontrol" (Hongfu Li):

  Correct several error paths in the memory cgroup selftests which could
  cause hangs or misleading test results.

- "kfence: fix pool allocation failure handling" (Jackie Liu):

  Correct cleanup when KFENCE pool initialization fails, avoiding
  references to memory which has already been freed.

- "tools/mm/thpmaps: fix THP statistics and mapping names" (Weilin Tong):

  Correct THP statistics for partial mappings and order-1 file folios.
  Preserve mapping names containing whitespace.

- "mm/vmalloc: harden remap_vmalloc_range_partial against NULL pages"
  (Ye Liu):

  Remove an unused mapping permission and check for missing backing pages
  before attempting to insert them into a userspace mapping.

Summary of the 125 singletons in this merge:

There are fixes for a number of potential crashes, hangs and memory
accounting errors in HugeTLB, userfaultfd, memory reclaim, secretmem,
readahead and list_lru. Fix an OOM livelock on NOMMU kernels and a few
memory leaks. Also fix several memory cgroup accounting omissions.

Bypass unnecessary swap readahead when reading from zswap, which reduced
kernel build time by about 16% in one memory-constrained test. Improve
the speed of dropping clean page cache, reduce kmemleak lock contention
and fix quadratic behavior in zram's writeback block allocation.

----------------------------------------------------------------
Adrian Huang (Lenovo) (5):
      mm/damon/core: remove unnecessary zero-initialization in damon_new_ct=
x()
      Docs/admin-guide/mm/damon: fix various typos
      Docs/admin-guide/mm/damon/lru_sort: fix copy-paste mistakes
      Docs/admin-guide/mm/damon/usage: fix incorrect option syntax in perf =
example
      fs/proc/task_mmu: avoid spurious seq_file warning on interrupted VMA =
lookup

Alexandre Ghiti (3):
      mm/zswap: batch the writeback IO of consecutive entries
      mm/zswap: plug the writeback IO of an LRU walk
      mm: bypass swap readahead for zswap

Alexis Bouzigues (1):
      mm: nommu: set MMF_OOM_SKIP in exit_mmap()

Andrew Morton (12):
      selftests/mm/memory-failure: check that fsync() reports hard-poisoned=
 dirty page-cache
      selftests/mm/memory-failure: truncate poisoned FUSE page-cache before=
 teardown
      selftests/mm/memory-failure: skip poisoned dirty page-cache on NILFS2
      selftest/mm/memory-failure: keep page-cache files linked until cleanup
      selftests/mm/memory-failure: skip hard dirty page-cache test on CephFS
      selftests/mm/memory-failure: close dirty page-cache files before unli=
nking them
      selftests/mm/memory-failure: extend page-cache test files with pwrite=
()
      selftests/mm/memory-failure: write the whole page-cache test file for=
 OMFS
      selftests/mm/memory-failure: accept EIO from close after poisoning di=
rty data
      selftests/mm/mlock2-tests: skip overflow tests in 32-on-64 compat mode
      lib/test_hmm: serialize chunk removal with migration
      mm/memory-failure: don't leave a filtered HugeTLB page poisoned

Ard Biesheuvel (1):
      alloc_tag: use __ prefixed ELF section names

Arijit Desai (1):
      mm/damon/reclaim: use age_ms filter for min_age

Aveline Noir (12):
      mm/damon/ops-common: align MMU notifier range when clearing PMD young=
 bit
      mm/damon/stat: avoid 32-bit overflow in idle percentiles
      mm/damon/{p,v}addr: skip folios already on the migration target node
      Docs/admin-guide/mm/damon/start: fix grammar
      Docs/admin-guide/mm/damon/stat: fix pronoun agreement
      Docs/admin-guide/mm/damon/usage: fix grammar
      Docs/admin-guide/mm/damon/lru_sort: fix remaining grammar
      Docs/mm/damon/design: fix grammar and typos
      Docs/mm/damon/api: fix verb form
      Docs/mm/damon/maintainer-profile: fix subject-verb agreement
      Docs/mm/damon/monitoring_intervals_tuning_example: fix grammar and ty=
pos
      mm/damon/paddr: add KUnit tests for addr_unit conversion

Avi Weiss (1):
      mm/page-writeback: avoid unnecessary strictlimit background wakeups

Baek Kyu, Kim (1):
      mm/secretmem: keep locked memory accounting until inode eviction

Baolin Wang (1):
      mm: mglru: use pte_table_clamped_end() helper to calculate the end

Barry Song (Xiaomi) (4):
      arm64/vmalloc: allow arch_vmap_pte_range_map_size() to batch multiple=
 CONT_PTE
      mm/vmalloc: extend page table walk to support larger page_shift sizes=
 and eliminate page table rewalk
      mm/vmalloc: map contiguous pages in batches for vmap() if possible
      mm/vmalloc: align vm_area so vmap() can batch mappings

Breno Leitao (4):
      mm: kmemleak: scan modified objects as soon as they are grayed
      tools/mm: add hwpoison-panic tool
      mm: split out memory-failure declarations from internal.h
      mm: kmemleak: drop kmemleak_lock in scan_block() when it is contended

Carlos L=F3pez (1):
      selftests/mm: pkeys: wait for the child in become_child()

Chris Down (2):
      selftests/mm: add UFFDIO_MOVE huge zeropage PMD regression test
      mm: use softleaf_migration_mkreadable() in change_protection()

Chris Mason (16):
      mm, swap: fix large swap-in across swap file extents
      hugetlbfs: do not grow a sealed file in mmap()
      mm/hugetlb: keep surplus folios that are reserved
      mm/hugetlb: fix reservation leak on min_size=3D mounts
      mm/vma: fix uncharge after failed stack relocation
      mm/mremap: apply the mmap() offset limits on expansion
      mm/mremap: respect guard gaps on in-place expansion
      mm/vma: make brk mappings non-executable under MDWE
      kfence: use a nofault store to zero the guard page
      mm/filemap: update the folio order range atomically
      mm/userfaultfd: account memory allocated for unmap events
      mm/userfaultfd: drop fork context reference outside event_wqh.lock
      mm/madvise: don't declare OOM for MADV_WILLNEED swapin
      mm/mprotect: fix unpaired notifier start at address 0
      mm: list_lru: fix XArray node leak at destroy
      mm: list_lru: charge per-memcg lists and XArray nodes

Christoph Lameter (1):
      mm: vmstat_kunit: add synthetic benchmark for mm stats

Chuanhua Han (1):
      mm/mglru: remove the unused scan_control argument of isolate_folio()

Daehyeon Ko (1):
      mm/hugetlb_cgroup: prevent use-after-free during cgroup offlining

Daejun Park (2):
      mm/huge_memory: set memcg_data before a split page leaves the folio
      mm/page_owner: also check PageTail before reading memcg_data

Darren Chang (2):
      selftests/cpu-hotplug: use $(id -u) instead of $UID for root check
      selftests/memory-hotplug: use $(id -u) instead of $UID for root check

David Hildenbrand (Arm) (12):
      mm/mprotect: don't skip uffd marker install when racing with PTE tabl=
e reclaim
      mm/userfaultfd: prevent poison marker loss
      mm/hugetlb: compare against persistent count when freeing lowmem foli=
os
      mm/hugetlb: preserve reservations when shrinking on HIGHMEM
      mm/hugetlb: account temporary folios separately
      mm/hugetlb: serialize page-cache allocations with truncation
      mm/memfd: recheck the page cache before allocating a hugetlb folio
      mm/hugetlb: count again if the reserve map shrank
      mm/hugetlb: account restored reservations before freeing folios
      mm/hugetlb: delay anon folio rmap removal until after the TLB flush
      mm/userfaultfd: reject DAX mappings
      mm/filemap: avoid retrying faults on uffd-wp markers

Donggeun Yoo (1):
      selftests/mm: add tests for UFFDIO_MOVE of a uffd-protected swap entry

Enze Li (6):
      docs: hugetlbpage.rst: clarify HugePages_Total in hugetlbpage.rst
      mm/hugetlb: drop unused mm parameter from unmap_ref_private()
      mm/hugetlb_cma: remove two unused include files
      mm/damon/core: use list_{next,prev}_entry() in damon_{next,prev}_regi=
on()
      Docs/mm/damon/design: replace "same to" with "same as"
      selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()

Eric Li (1):
      mm/userfaultfd: check exclusivity of the page being moved

Florian Schmaus (1):
      test_maple_tree: test maple_range_64 node below the root in RCU mode

Gabriel Krisman Bertazi (1):
      shmem: report casefold setting in mount options

Gopal Malaviya (1):
      mm/readahead: don't skip the fallback after aligning index down

Gregory Price (Meta) (9):
      mm/mempolicy: convert mempolicy refcnt to refcount_t
      selftests/mm: add MADV_COLD and MADV_PAGEOUT contract tests
      selftests/mm: check MADV_COLD and MADV_PAGEOUT range handling
      selftests/mm: check that MADV_COLD and MADV_PAGEOUT reject hugetlb
      selftests/mm: check that MADV_COLD and MADV_PAGEOUT preserve shared m=
emory
      selftests/mm: check MADV_COLD and MADV_PAGEOUT on partly advised THPs
      selftests/mm: check MADV_PAGEOUT file permissions
      selftests/mm: check that unauthorized MADV_PAGEOUT skips large file f=
olios
      mm/hmm: reject shadow-stack mappings

Herbert Xu (1):
      crypto: acomp - enforce MAX_SYNC_COMP_REQSIZE

Hongfu Li (10):
      mm/hugetlb: charge hugetlb cgroup and memcg in alloc_hugetlb_folio_re=
serve()
      selftests/mm: mlock2-tests: fix fclose(NULL) in is_vmflag_set()
      selftests/mm: protection_keys: use _exit() in aarch64 ptrace tracee
      mm/hugetlb: fix NR_HUGETLB accounting for kept surplus folios
      hugetlbfs: don't update i_size and ctime when fallocate() is interrup=
ted
      hugetlbfs: report MF_DELAYED from hugetlbfs_error_remove_folio()
      selftests: cgroup: fix unsigned comparison in the 50M charge checks
      selftests: cgroup: stop sending uninitialized stack memory in tcp_ser=
ver()
      selftests: cgroup: check the initial memory.current read in tcp_clien=
t()
      selftests: cgroup: don't report success when socket() fails in tcp_cl=
ient()

Hui Zhu (5):
      mm/vmstat: annotate data race in zone_page_state_snapshot()
      mm/mglru: use a smaller batch in fill/drain_evictable()
      mm: mglru: reset the mm iteration cursor in try_to_inc_max_seq_nowalk=
()
      mm: memcg: fix zero throttle delay on 32-bit kernels
      mm: memcg: fix memory.high throttle lost to u64 overflow

Hungyu Lin (3):
      mm/page-writeback: avoid overflow when reporting BDI byte limits
      mm: skip empty finite ranges in truncate_pagecache_range
      hugetlbfs: report inode limits without a memory subpool

Ian Rogers (1):
      mm/backing-dev: pass "%s" format string to device_create() in bdi_reg=
ister_va()

Jackie Liu (2):
      kfence: fix pool cleanup on metadata allocation failure
      kfence: clear the pool pointer before freeing pages

Jaeyeon Lee (1):
      selftests/damon/sysfs.py: stop obsolete_target shells hanging the test

James Houghton (2):
      hugetlb: don't restore vmemmap of non-HVOed folios on bulk restore er=
ror
      mm/maccess: check nmi_uaccess_okay() in user nofault helpers

Jason Angelov (3):
      mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS in damos_tes=
t_commit_filter()
      mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS in damos_fil=
ter_for_ops()
      mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS interval cha=
nges

Jin Huang (1):
      hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint

Jingyi Sun (1):
      mm/page-writeback: avoid 32-bit truncation of balanced_dirty_ratelimit

Jinjie Ruan (1):
      Docs/admin-guide/mm/damon/reclaim: document how to disable watermarks

Joanne Koong (2):
      memcg: reduce cacheline contention between lruvec stat updates and LR=
U lists
      memcg: don't go through the lruvec for folio and kmem lruvec stat upd=
ates

Johannes Weiner (1):
      mm/swap: keep the swap-in pressure window open across a batch

John J. Coleman (1):
      selftests/mm: allocate nr_pages based on pmd size for uffd pmd_move t=
ests

JonasZhou (1):
      mm/vmalloc: avoid false sharing with drain_vmap_work

Jose A. Perez de Azpillaga (6):
      mm/userfaultfd: recheck WP registration in the hugetlb UFFDIO_COPY re=
try
      selftests/mm: add a uffd test for re-registering during UFFDIO_COPY
      Documentation/userfaultfd: document RWP behavior when the PTE is drop=
ped
      mm/mlock: make a zero length request a no-op whatever the alignment
      mm/mlock: reject ranges that cannot be represented
      selftests/mm: test mlock() and munlock() range normalisation

Josef Bacik (9):
      mm/zswap: drop the stale zswap entry of a zero folio
      mm/swap: account synchronous swap reads as memory stall
      mm/mremap: fix hugetlb reservation leak on partial move
      selftests/mm: test a partial mremap() of hugetlb memory
      mm/mremap: reaccount on unmap failure only if accounted
      mm/mremap: restore VMA_ACCOUNT_BIT if the unmap fails
      selftests/mm: test mremap() with an old size of 0
      zram: lz4/lz4hc: accept dictionaries of more than 64 KiB
      mm/hugetlb: keep surplus folios when the pool shrinks

Joshua Hahn (1):
      mm/percpu: clean up callers of pcpu_obj_full_size()

Kaitao Cheng (4):
      mm/hugetlb_cma: fix incorrect hugetlb_cma_size assignment on malforme=
d input
      mm/hugetlb: preserve persistent flags when returning folios to the po=
ol
      mm/hugetlb: fix NR_HUGETLB accounting for unused surplus folios
      mm/hugetlb: account NR_HUGETLB at folio state transitions

Kalesh Singh (2):
      selftests/mm: uffd-wp-mremap: skip unsupported shmem and hugetlb cases
      selftests/mm: uffd-unit-tests: filter required features per memory ty=
pe

Karl Mehltretter (1):
      userfaultfd: docs: fix an error code, two names and the POLLERR cause

Kuniyuki Iwashima (4):
      memcg: remove unnecessary READ_ONCE() under memcg_stock.lock
      memcg: reduce nesting in consume_stock() and refill_stock()
      memcg: annotate slow paths in consume_stock() and refill_stock()
      memcg: uncharge pages outside memcg_stock.lock in refill_stock()

Lorenzo Stoakes (ARM) (21):
      mm/vma: predicate vma_assert_stabilised() on CONFIG_DEBUG_VM
      mm: only assert mmap locks if CONFIG_DEBUG_VM or lockdep is set
      mm: only assert VMA locks if CONFIG_DEBUG_VM is set
      mm: convert WARN_ON_ONCE()'s to VM_WARN_ON_ONCE() in VMA lock code
      mm/madvise: zap markers from guard regions
      xen/privcmd: convert mmap hook to mmap_prepare
      KVM: PPC: Book3S: convert spapr TCE mmap hook to mmap_prepare
      mshv_vtl: convert mmap hooks to mmap_prepare
      x86/sgx: convert vepc mmap hook to mmap_prepare
      udf: convert mmap hook to mmap_prepare
      xen: convert xenstore interface mmap hooks to mmap_prepare
      soc: aspeed: convert LPC and P2A control mmap hooks to mmap_prepare
      soc: qcom: rmtfs_mem: convert mmap hook to mmap_prepare
      tee: convert shm mmap hook to mmap_prepare
      misc: bcm-vk: convert mmap hook to mmap_prepare
      ptp: vmclock: convert mmap hook to mmap_prepare
      vhost-vdpa: convert mmap hook to mmap_prepare
      mm/vma: error out on invalid bounds in unmapped_area_topdown()
      mm/vma: lock VMAs before taking mm_all_locks_mutex
      coda: never point a file's f_mapping at a container's mapping
      fs/proc/task_mmu: write-protect only with ptrace attach

Mani Tofigh (2):
      mm/memory-failure: don't unpoison a leaked raw_hwp_unreliable folio
      mm/hugetlb: clear the hugetlb flag before leaking a hwpoisoned folio

Manuel Ebner (3):
      mm/damon/reclaim: fix typo and grammar
      Docs/admin-guide/mm/damon/lru_sort: fix grammar and style
      Docs/admin-guide/mm/damon/reclaim: improve language

Mattathias Pinchover (6):
      mm/damon/core: introduce sz_ops_filter_passed_last stat
      mm/damon/sysfs-schemes: add sz_ops_filter_passed_last file
      mm/damon/tests/core-kunit: test sz_ops_filter_passed_last
      Docs/mm/damon/design: update for sz_ops_filter_passed_last
      Docs/admin-guide/mm/damon/usage: update for sz_ops_filter_passed_last
      Docs/ABI/damon: update for sz_ops_filter_passed_last

Matthew Salsamendi (2):
      fs/proc/task_mmu: reset walk_end before each pagemap walk
      selftests/mm: cover PAGEMAP_SCAN refill and HugeTLB retry

Mauricio Faria de Oliveira (1):
      mm/page_owner: document shell usage of page_owner filters

Mike Rapoport (Microsoft) (7):
      mm/cma: simplify cma_declare_contiguous_multi()
      mm/secretmem: disable memfd_secret() if secretmem_init() fails
      mm/cma: fix handling of free ranges that cross 4G for multi-range are=
as
      userfaultfd: write-lock the VMA before clearing its uffd state
      userfaultfd: mark zero pages moved by UFFDIO_MOVE soft-dirty
      userfaultfd: mark THPs moved by UFFDIO_MOVE soft-dirty
      selftests/mm: free the test context when uffd_test_ctx_init() fails

Mohamad Raizudeen (1):
      mm: zswap: remove dead length check in zswap_store_page()

Muchun Song (60):
      mm/sparse-vmemmap: map shared vmemmap tail pages as read-only
      powerpc/mm: map shared vmemmap tail pages as read-only
      mm/hugetlb_vmemmap: remove vmemmap_wrprotect_hvo()
      mm/hugetlb_vmemmap: remove hugetlb_vmemmap_optimize_bootmem_folios()
      mm: generalize kernel PTE table allocation
      mm: generalize PMD page table allocation
      mm: generalize PUD page table allocation
      mm: remove pagetable_dtor_free()
      mm: remove redundant pagetable_dtor() calls
      mm: hugetlb_vmemmap: remove HugeTLB-specific vmemmap optimization mac=
ros
      mm: hugetlb_vmemmap: unify VMEMMAP_{SPLIT,REMAP}_NO_TLB_FLUSH
      mm: hugetlb_vmemmap: simplify vmemmap head page handling
      mm: hugetlb_vmemmap: generalize vmemmap page allocation
      mm: hugetlb_vmemmap: unify writable vmemmap page preparation
      mm: hugetlb_vmemmap: rename vmemmap_remap_pte() to vmemmap_optimize_p=
te()
      mm: hugetlb_vmemmap: simplify shared tail page handling
      mm: hugetlb_vmemmap: move alloc_vmemmap_page_list() next to its free =
helper
      mm: hugetlb_vmemmap: make vmemmap optimization folio-oriented
      mm: hugetlb_vmemmap: make vmemmap restoration folio-oriented
      mm: hugetlb_vmemmap: unify vmemmap range restoration
      mm: hugetlb_vmemmap: make vmemmap PTE conversion folio-oriented
      mm/hugetlb: fix validation of unsupported HugeTLB orders
      powerpc/mm: make vmemmap_populate_compound_pages() static
      powerpc/mm: drop powerpc vmemmap_can_optimize()
      loongarch/mm: disable device DAX vmemmap optimization
      mm/sparse-vmemmap: drop vmemmap_can_optimize()
      mm/sparse-vmemmap: drop @pgmap from vmemmap population APIs
      mm/hugetlb_vmemmap: fix HWPoison state races during optimization
      mm/hugetlb_vmemmap: fix PMD split TLB flush race
      mm/hugetlb_vmemmap: fix deadlock during PMD split
      mm/list_lru: fix potential infinite loop on xa node allocation failure
      mm/mm_init: verify zones for template-initialized pages
      mm/mm_init: factor out common struct page initialization
      mm/mm_init: simplify zone device page initialization
      mm/mm_init: factor out compound page initialization
      mm/hugetlb: drop boot-time HVO handling for gigantic folios
      mm/hugetlb: initialize all struct pages for bootmem hugepages
      mm/hugetlb: use common compound page initialization helper
      mm/mm_init: make __init_single_page() static
      mm/cma: centralize CMA pageblock initialization
      mm/cma: localize init_cma_pageblock() to cma.c
      mm/mm_init: move pageblock migratetype init to memmap helpers
      kmsan: encapsulate per-page metadata access
      mm/page_ext: fix client data alignment
      mm/page_ext: always use vmalloc for section page extensions
      mm/page_ext: use common allocation and initialization entry points
      mm/page_ext: allocate page extensions early for SPARSEMEM
      mm/page_ext: inline unchecked page extension lookup
      kmsan: fix metadata loss during HugeTLB struct page reinitialization
      mm/hugetlb_vmemmap: remove the vmemmap savings boot message
      mm/hugetlb_vmemmap: fold vmemmap_should_optimize() into its callers
      mm/hugetlb_vmemmap: drop the redundant hstate argument
      mm/hugetlb_vmemmap: open-code free_vmemmap_page()
      mm/hugetlb_vmemmap: drop obsolete restore refcount warning
      mm/vmemmap-optimization: centralize the vmemmap optimization support =
check
      mm/memory-failure: fix races when handling free HugeTLB folios
      mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
      xen/grant-table: reject compound pages in xen_page_foreign
      mm/vmemmap-optimization: track optimization state in shared vmemmap p=
ages
      mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized

Muhammad Mahdi Amirpour (1):
      selftests/mm: handle child status safely in khugepaged

Nickolai Zeldovich (2):
      lib/test_xarray: check the offset of new root nodes
      xarray: initialise the offset of a new root node

Nilay Vaish (1):
      lib/test_hmm: fix alloc tag leak when splitting device-private folios

Nitin Gote (1):
      mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()

Qi Zheng (4):
      x86: hugetlb: disable default CMA reservations on 32-bit kernel
      mm: gup: allow long-term pins of CMA-allocated HugeTLB folios
      mm: hugetlb: fix GFP mask propagation to CMA
      mm: hugetlb: allocate larger early CMA pages first

Qiliang Yuan (5):
      selftests/mm: track the modules run_vmtests.sh loads
      selftests/mm: load xfs before checking for it in run_vmtests.sh
      word-at-a-time: check the first byte in load_unaligned_zeropad()
      kasan/test: cover load_unaligned_zeropad()
      mm/filemap: clear page cache marks once when removing a folio

Qingshuang Fu (1):
      selftests/proc: include linux/mman.h for MREMAP_DONTUNMAP

Qinyun Tan (4):
      mm: list_lru: index per-memcg lists by memory CSS ID
      mm: list_lru: keep per-memcg lists with nokmem for NONSLAB-backed lrus
      mm: thp: restore SHRINKER_NONSLAB on the deferred split shrinker
      mm: zswap: mark the zswap shrinker SHRINKER_NONSLAB

Runli (1):
      mm/bpf: always flush memcg stats when explicitly requested

SJ Park (58):
      mm/damon/core: copy only installed probe in damon_split_region_at()
      mm/damon/core: add DAMOS_FILTER_TYPE_AGE_MS
      mm/damon/sysfs-schemes: support DAMOS_FILTER_TYPE_AGE_MS
      Docs/mm/damon/design: update for age_ms damos core filter type
      Docs/admin-guide/mm/damon/usage: update for age_ms damos core filter
      mm/damon/api: define DAMON_FILTER_TYPE_ACTIVE
      mm/damon/ops-common: implement DAMON_FILTER_TYPE_ACTIVE operation
      mm/damon/sysfs: support LRU-activeness based DAMON filter setup
      Docs/mm/damon/design: update for DAMON_FILTER_TYPE_ACTIVE
      MAINTAINERS: change DAMON SCM tree to mm/damon.git
      Docs/mm/damon/maintainer-profile: use damon.git for patch baselines
      Docs/mm/damon/maintainer-profile: drop 'SCM Trees' section
      Docs/mm/damon/maintainer-profile: update key cycle dates for damon.git
      mm/damon/api: introduce struct damon_report
      mm/damon/core: implement data attribute report queue
      mm/damon/core: introduce damon_submit_report()
      mm/damon/sysfs: add admin/reports/ directory
      mm/damon/sysfs: add reports/producers/ directory
      mm/damon/sysfs: add producers/nr_producers file
      mm/damon/sysfs: implement report producer directory
      mm/damon/sysfs: implement report producer type and state files
      Docs/mm/damon/design: update for report system
      Docs/admin-guide/mm/damon/usage: update for report producer sysfs
      Docs/ABI/damon: update for report producer sysfs files
      mm/damon/core: introduce DAMON_FILTER_TYPE_REPORT_MADE
      mm/damon/core: introduce damon_report_exist()
      mm/damon/paddr: support REPORT_MADE type probe filter
      mm/damon/sysfs: add filter_report_type file under probe filter direct=
ory
      mm/damon/sysfs: support REPORT_MADE type probe filter setup
      Docs/mm/damon/design: update for report_made probe filter type
      Docs/admin-guide/mm/damon/usage: update for REPORT_MADE probe filter
      Docs/ABI/damon: update for REPORT_MADE probe filter
      mm/damon/api: introduce user_report report type
      mm/damon/sysfs: add user_report support for report type input
      mm/damon/sysfs: implement report producer addr_{start,end} files
      mm/damon/sysfs: implement submit command for report producer
      selftests/damon/sysfs.sh: add basic tests for admin/reports/
      Docs/mm/damon/design: update for user report support
      Docs/admin-guide/mm/damon/usage: update for user_report report support
      Docs/ABI/damon: update for user_report report support
      mm/damon/sysfs: define damon_sysfs_cmd_name type and array
      mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
      mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
      mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS
      mm/damon/Kconfig: update for features other than access monitoring
      mm/damon/Kconfig: clarify kunit scope of kunit configs
      mm/damon/vaddr: advance migration attempt in folio level for filter o=
ut
      mm/damon/vaddr: use damos->last_applied for migrate action
      mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold} act=
ion
      mm/damon/sysfs-schemes: drop redundant and racy zero target_value che=
ck
      selftests/damon/damos_apply_interval: remove unused variables
      selftests/damon: remove unused imports of sys and time modules
      mm/damon: update file intro comments to call DAMON just DAMON
      mm/damon/core: expose damon_has_probe_weights()
      mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
      mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
      mm/damon/core: apply damos core filter in __damos_valid_target()
      mm/damon/api: clarify node_eligible_mem_bp is access pattern-eligible

Sang-Heon Jeon (1):
      arch_numa: fix broken NUMA emulation with dummy_numa_init()

Sarthak Sharma (1):
      tools/mm: add page_owner_filter to .gitignore

Sasha Levin (4):
      selftests/proc: cast the PROCMAP_QUERY address through uintptr_t
      selftests/mm: fix pointer width warnings on 32-bit architectures
      selftests/mm: uffd-wp-mremap: keep the THP sizes in unsigned long
      kselftest: alloc_tag: use the ll64 types on powerpc64

Sergey Senozhatsky (39):
      zram: prefix backends printk-s
      zram: remove debugfs entry on init failure
      zram: reset writeback state in zram_reset_device()
      zram: move mark_slot_accessed() under existing slot lock sections
      zram: remove stale WARN_ON() from zram_read_page()
      zram: zstd: do not allocate empty C/D-dictionaries
      zram: lz4hc: pre-initialize dictionary stream in setup_params
      zram: lz4: use LZ4_decompress_safe_usingDict()
      zram: lz4hc: use LZ4_decompress_safe_usingDict()
      zram: zstd: do not use kvzalloc() for zstd allocations
      zram: split zcomp into separate R/W streams
      zram: introduce shared decompression streams
      zram: allocate bounce buffer for spanning objects
      zram: borrow idle decompression streams in exclusive mode
      zram: use a singleton compression context for recompression
      zram: drop stale comment in write_incompressible_page()
      zram: drop get_slot_handle() and set_slot_handle()
      zsmalloc: return handle from obj_allocated()
      zsmalloc: switch handle type to struct zs_handle
      zram: check mem_limit before allocating zsmalloc object
      zram: allocate zsmalloc object under slot lock
      zswap: do not free the entry if its pool is NULL
      zsmalloc: encode 1-based obj_idx so valid obj is never 0
      zsmalloc: embed struct zs_handle into zram and zswap entries
      zsmalloc: fold zs_obj_write() into zs_store()
      zsmalloc: populate new zspage outside class->lock in zs_store()
      zram: fix quadratic writeback bitmap search
      zsmalloc: free a zspage's pages in one batch
      zram: keep the hot statistics per CPU
      zram: do not modify cont sysfs store buffers
      zram: avoid rollback UAF in zcomp_cpu_up_prepare()
      zram: publish streams under lock in zcomp_cpu_up_prepare()
      zram: allocate comp only if it is supported
      zram: validate level before allocation in zstd_setup_params()
      zram: defer wb_ctl allocation in writeback_store()
      zram: remove out label in recompress_store()
      zram: create debugfs dir after register_blkdev() in zram_init()
      zram: respect 80-cols limit in zram_meta_alloc()
      zram: rename mark_idle() to mark_slots_idle()

Shakeel Butt (8):
      memcg: move memory.high enforcement out of try_charge_memcg()
      memcg: force charges from reclaim before trying the limits
      memcg: use high_work for kernel threads
      memcg: use high_work for remote charges
      memcg: simplify high limit handling after a charge
      memcg: warn when memory cgroup IDs run out
      memcg: add NMI stat deltas before marking the css updated
      memcg: make memcg_uncharge_kmem() NMI safe

Shardul Bankar (1):
      lib: xarray: free unused spare node in xas_create_range()

Shubhang Kaushik (Ampere) (2):
      mm/damon/ops-common: align MMU notifier range when clearing PTE young=
 bit
      mm/vmalloc: reject overflowing vm_map_ram page counts

Siddharth Chintamaneni (2):
      mm: multi-gen LRU: use mem_cgroup_lruvec() in get_lruvec()
      mm: multi-gen LRU: remove get_lruvec()

Stian Halseth (1):
      fs/proc/task_mmu: fix lost maps entries above 2^63

Suhaas Joshi (1):
      mm/damon/core: use only installed probe in damon_merge_two_regions()

Suren Baghdasaryan (1):
      selftests/proc: use RSS in /proc/pid/smaps_rollup tearing tests

Suseendran Bhaskaran (1):
      mm/zswap: validate dlen and normalize comp_ret on compression success

T.J. Mercier (3):
      mm/vmscan: remove redundant !mem_cgroup_online() checks
      mm/mglru: stop rotating offlined memcgs to the old generation
      mm: workingset: compare shadow nodes node-wide without kmem accounting

Tal Zussman (10):
      mm: memcontrol: remove mod_memcg_page_state()
      mm: memcontrol: remove page_memcg_check()
      mm/userfaultfd: store the child's new uffd context in the wait queue =
entry
      userfaultfd: use anonymous memory for UFFDIO_ZEROPAGE on private file=
 mappings
      userfaultfd: refuse UFFDIO_MOVE into a non-present huge destination P=
MD
      fs/proc/task_mmu: downgrade writable migration entries in PAGEMAP_SCA=
N write-protect
      fs/proc/task_mmu: write-protect device-private THPs in PAGEMAP_SCAN
      mm/huge_memory: build the moved huge zero PMD from the destination VMA
      mm/mremap: resolve uffd state when the context is dropped, not during=
 the move
      mm/userfaultfd: check the hugetlb alignment of every VMA in the pre-s=
can

Usama Arif (6):
      mm: zswap: use separate compression and decompression requests
      mm: zswap: use stack requests for synchronous decompression
      mm/shmem: bypass swap readahead for zswap
      fs/proc/task_mmu: read the PMD once in smaps_pmd_entry()
      fs/proc/task_mmu: don't read young/dirty from a non-present PMD in sm=
aps
      fs/proc/task_mmu: account device-private PMDs as present in smaps

Wake Liu (1):
      selftests/memfd: rename local union semun to avoid bionic clash

Warren Xiong (1):
      selftests/mm: check mprotect return values in soft-dirty test

Wei Yang (1):
      mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()

Weilin Tong (4):
      tools/mm/thpmaps: fix partial THP anon/file accounting
      tools/mm/thpmaps: fix missing order-1 file THP statistics
      tools/mm/thpmaps: fix missing mapping names
      tools/mm/thpmaps: handle carriage returns and non-UTF-8 filenames

Wen Jiang (6):
      arm64/mm: add vmap_pte_set_huge() and vmap_pte_clear_huge()
      powerpc/8xx: add vmap_pte_set_huge()
      mm/vmalloc: use vmap_pte_set_huge()/vmap_pte_clear_huge() for PTE-lev=
el block mappings
      arm64/hugetlb: drop the init_mm special case in clear_flush()
      mm/vmalloc: extract vmap_set_ptes() to consolidate PTE mapping logic
      mm/vmalloc: extract vm_shift() to consolidate mapping shift selection

Xionggui Chen (1):
      selftests/mm: handle implicit read permissions in madv_populate

Xu Rao (1):
      zram: avoid duplicate slots in batched writeback

Xuewen Wang (2):
      mm: shrinker: stop counting when the seq buffer overflows
      tools/mm: page-types: flush pending idle bitmap bits after walking

Xueyuan Chen (3):
      mm/zsmalloc: remove CONFIG_ZSMALLOC_STAT
      mm/vmpressure: exclude costly-order reclaim from socket pressure acco=
unting
      mm/memcontrol: expose anon and file reclaim statistics in memory.stat

Ye Liu (2):
      mm/vmalloc: drop VM_DMA_COHERENT from remap_vmalloc_range_partial
      mm/vmalloc: reject NULL pages in remap_vmalloc_range_partial

Yeoreum Yun (3):
      kselftest: mm: rename read_pmd_pagesize() to pmd_psize()
      kselftest: mm: remove HPAGE_SIZE and HPAGE_SHIFT macro
      kselftest: mm: introduce size_to_shift() helper

Yifan Feng (1):
      tools/mm/page_owner_sort: fix slab allocator labelling

Yili Zhang (1):
      mm: hugetlb_vmemmap: fix OOM during head page allocation

Youngjun Park (3):
      mm, swap: only allow swapped-out slots into the swap cache
      mm, swap: give hibernation swap slots their own swap table entry type
      mm, swap: drop the swap cache guard and reclaim in swap_free_hibernat=
ion_slot()

Zelin Deng (1):
      mm: vmscan: fix inverted free page check in allow_direct_reclaim()

Zenghui Yu (Huawei) (2):
      selftests/mm: skip collapse_compound_extreme() on THP allocation fail=
ure
      mm/page_alloc: remove unneeded forward declaration of __free_pages_ok=
()

Zhang Chujun (1):
      selftests/memfd: close fd in sysctl helpers

Zhao Gongyi (1):
      mm/readahead: read folio order limits under the invalidate lock

Zhengchuan Liang (1):
      mm/hugetlb: stop hashing address_space pointers for fault mutexes

Ziheng Wei (1):
      lib/test_hmm: hold devmem_lock in dmirror_fops_release()

zhangchujun (2):
      mm: page_owner: use %u to print the stack depot handle
      selftests/cgroup: test_zswap: check malloc() return value

 Documentation/ABI/testing/sysfs-kernel-mm-damon    |  50 ++
 Documentation/admin-guide/blockdev/zram.rst        |   4 +-
 Documentation/admin-guide/cgroup-v2.rst            |  20 +-
 Documentation/admin-guide/mm/damon/lru_sort.rst    | 104 +--
 Documentation/admin-guide/mm/damon/reclaim.rst     |  51 +-
 Documentation/admin-guide/mm/damon/start.rst       |  18 +-
 Documentation/admin-guide/mm/damon/stat.rst        |  14 +-
 Documentation/admin-guide/mm/damon/usage.rst       |  95 +-
 Documentation/admin-guide/mm/hugetlbpage.rst       |   5 +-
 Documentation/admin-guide/mm/pagemap.rst           |   4 +-
 Documentation/admin-guide/mm/slab.rst              |   2 +-
 Documentation/admin-guide/mm/userfaultfd.rst       |  98 ++-
 Documentation/core-api/memory-allocation.rst       |   2 +-
 Documentation/dev-tools/kmsan.rst                  |   8 +-
 Documentation/filesystems/proc.rst                 |   1 +
 Documentation/mm/damon/api.rst                     |   2 +-
 Documentation/mm/damon/design.rst                  | 171 ++--
 Documentation/mm/damon/maintainer-profile.rst      |  59 +-
 .../damon/monitoring_intervals_tuning_example.rst  |  28 +-
 Documentation/mm/hugetlbfs_reserv.rst              |  30 +-
 Documentation/mm/multigen_lru.rst                  |   4 +-
 Documentation/mm/page_owner.rst                    |  18 +
 Documentation/mm/vmemmap_dedup.rst                 |   3 +-
 Documentation/mm/zsmalloc.rst                      |  26 +-
 Documentation/translations/zh_CN/mm/zsmalloc.rst   |   2 +-
 MAINTAINERS                                        |  39 +-
 arch/arm/include/asm/word-at-a-time.h              |   5 +
 arch/arm64/include/asm/pgtable.h                   |   6 +
 arch/arm64/include/asm/vmalloc.h                   |  12 +-
 arch/arm64/include/asm/word-at-a-time.h            |   4 +
 arch/arm64/mm/hugetlbpage.c                        |   5 +-
 arch/arm64/mm/mmu.c                                |  32 +-
 arch/loongarch/include/asm/pgalloc.h               |  48 -
 arch/loongarch/include/asm/pgtable.h               |   1 -
 arch/loongarch/mm/init.c                           |   7 +-
 arch/m68k/include/asm/mcf_pgalloc.h                |   5 +-
 arch/m68k/mm/motorola.c                            |   2 +-
 arch/mips/include/asm/pgalloc.h                    |  40 -
 arch/parisc/include/asm/pgalloc.h                  |  17 -
 arch/powerpc/include/asm/book3s/64/radix.h         |  12 -
 arch/powerpc/include/asm/nohash/32/pte-8xx.h       |   4 +
 arch/powerpc/include/asm/word-at-a-time.h          |   4 +
 arch/powerpc/kvm/book3s_64_vio.c                   |   6 +-
 arch/powerpc/mm/book3s64/mmu_context.c             |   1 -
 arch/powerpc/mm/book3s64/pgtable.c                 |   1 -
 arch/powerpc/mm/book3s64/radix_pgtable.c           |  26 +-
 arch/powerpc/mm/init_64.c                          |   2 +
 arch/powerpc/mm/mem.c                              |   5 +-
 arch/powerpc/mm/nohash/8xx.c                       |  29 +
 arch/powerpc/mm/pgtable-frag.c                     |   2 -
 arch/riscv/include/asm/word-at-a-time.h            |   4 +
 arch/riscv/mm/init.c                               |   6 +-
 arch/s390/configs/debug_defconfig                  |   1 -
 arch/s390/configs/defconfig                        |   1 -
 arch/s390/include/asm/pgalloc.h                    |   4 -
 arch/s390/include/asm/tlb.h                        |   5 +-
 arch/s390/include/asm/word-at-a-time.h             |   4 +
 arch/s390/mm/init.c                                |   5 +-
 arch/s390/mm/pgalloc.c                             |   4 +-
 arch/sh/mm/pgtable.c                               |   2 +-
 arch/sparc/mm/init_64.c                            |   1 -
 arch/x86/include/asm/word-at-a-time.h              |   4 +
 arch/x86/kernel/cpu/sgx/virt.c                     |  15 +-
 arch/x86/mm/hugetlbpage.c                          |   2 +-
 arch/x86/mm/init_64.c                              |   5 +-
 arch/x86/mm/pat/set_memory.c                       |  10 +-
 arch/x86/mm/pgtable.c                              |   5 +-
 crypto/acompress.c                                 |  18 +-
 drivers/block/zram/backend_842.c                   |   6 +-
 drivers/block/zram/backend_deflate.c               |  98 ++-
 drivers/block/zram/backend_lz4.c                   |  89 +-
 drivers/block/zram/backend_lz4hc.c                 | 107 +--
 drivers/block/zram/backend_lzo.c                   |   6 +-
 drivers/block/zram/backend_lzorle.c                |   6 +-
 drivers/block/zram/backend_zstd.c                  | 153 ++--
 drivers/block/zram/zcomp.c                         | 371 ++++++--
 drivers/block/zram/zcomp.h                         |  53 +-
 drivers/block/zram/zram_drv.c                      | 426 +++++----
 drivers/block/zram/zram_drv.h                      |  38 +-
 drivers/gpu/drm/ci/arm.config                      |   2 +-
 drivers/gpu/drm/ci/arm64.config                    |   2 +-
 drivers/gpu/drm/ci/x86_64.config                   |   2 +-
 drivers/hv/mshv_vtl_main.c                         |  14 +-
 drivers/misc/bcm-vk/bcm_vk_dev.c                   |  20 +-
 drivers/ptp/ptp_vmclock.c                          |  19 +-
 drivers/soc/aspeed/aspeed-lpc-ctrl.c               |  20 +-
 drivers/soc/aspeed/aspeed-p2a-ctrl.c               |  22 +-
 drivers/soc/qcom/rmtfs_mem.c                       |  22 +-
 drivers/tee/tee_shm.c                              |  14 +-
 drivers/vhost/vdpa.c                               |  23 +-
 drivers/xen/privcmd.c                              |  11 +-
 drivers/xen/xenbus/xenbus_dev_backend.c            |  14 +-
 drivers/xen/xenfs/xenstored.c                      |  14 +-
 fs/coda/file.c                                     |  14 +-
 fs/hugetlbfs/inode.c                               |  29 +-
 fs/proc/task_mmu.c                                 | 128 ++-
 fs/udf/file.c                                      |   8 +-
 include/asm-generic/codetag.lds.h                  |  14 +-
 include/asm-generic/pgalloc.h                      |  41 +-
 include/asm-generic/tlb.h                          |   7 +-
 include/linux/alloc_tag.h                          |  11 +-
 include/linux/cma.h                                |   5 +-
 include/linux/damon.h                              |  67 +-
 include/linux/huge_mm.h                            |   4 +-
 include/linux/hugetlb.h                            |  24 +-
 include/linux/kmsan.h                              |   2 +
 include/linux/leafops.h                            |  51 ++
 include/linux/memcontrol.h                         |  82 +-
 include/linux/memory_hotplug.h                     |   8 +-
 include/linux/mempolicy.h                          |   5 +-
 include/linux/mm.h                                 | 117 +--
 include/linux/mm_types.h                           |  12 -
 include/linux/mmap_lock.h                          |  42 +-
 include/linux/mmzone.h                             |  24 +-
 include/linux/page-flags.h                         |  13 +-
 include/linux/page_ext.h                           |  61 +-
 include/linux/pagemap.h                            |  11 +-
 include/linux/pgtable.h                            |  29 +
 include/linux/swap_ops.h                           |  10 +
 include/linux/userfaultfd_k.h                      |   9 +-
 include/linux/vmemmap-optimization.h               |  48 +-
 include/linux/vmstat.h                             |   8 +-
 include/linux/zsmalloc.h                           |  36 +-
 include/linux/zswap.h                              |   6 +
 include/trace/events/mmflags.h                     |   9 +-
 include/xen/grant_table.h                          |   2 +-
 lib/Kconfig.kmsan                                  |   1 +
 lib/test_hmm.c                                     |  48 +-
 lib/test_maple_tree.c                              |  13 +
 lib/test_xarray.c                                  |  64 ++
 lib/xarray.c                                       |  13 +-
 mm/Kconfig                                         |  22 +-
 mm/Makefile                                        |   1 +
 mm/alloc_tag.c                                     |   6 +-
 mm/arch_numa.c                                     |   2 +-
 mm/backing-dev.c                                   |   3 +-
 mm/bpf_memcontrol.c                                |   5 +-
 mm/cma.c                                           | 333 +++----
 mm/damon/Kconfig                                   |  43 +-
 mm/damon/core.c                                    | 225 ++++-
 mm/damon/ops-common.c                              |  39 +-
 mm/damon/ops-common.h                              |   2 +-
 mm/damon/paddr.c                                   |  21 +-
 mm/damon/reclaim.c                                 |  32 +-
 mm/damon/stat.c                                    |   5 +-
 mm/damon/sysfs-schemes.c                           |  24 +-
 mm/damon/sysfs.c                                   | 511 ++++++++++-
 mm/damon/tests/.kunitconfig                        |   4 +
 mm/damon/tests/core-kunit.h                        | 482 +++++-----
 mm/damon/tests/paddr-kunit.h                       |  56 ++
 mm/damon/tests/sysfs-kunit.h                       |   2 +-
 mm/damon/tests/vaddr-kunit.h                       |   2 +-
 mm/damon/vaddr.c                                   |  45 +-
 mm/filemap.c                                       |  12 +-
 mm/hmm.c                                           |  15 +-
 mm/huge_memory.c                                   |  69 +-
 mm/hugetlb.c                                       | 749 ++++++++--------
 mm/hugetlb_cgroup.c                                |  34 +-
 mm/hugetlb_cma.c                                   |   9 +-
 mm/hugetlb_internal.h                              |  24 +
 mm/hugetlb_sysfs.c                                 |   2 +-
 mm/hugetlb_vmemmap.c                               | 577 +++++-------
 mm/hugetlb_vmemmap.h                               |  61 +-
 mm/hwpoison-inject.c                               |   1 +
 mm/internal.h                                      |  40 +-
 mm/kasan/kasan_test_c.c                            |  24 +
 mm/kfence/core.c                                   |  15 +-
 mm/khugepaged.c                                    |  11 +-
 mm/kmemleak.c                                      |  52 +-
 mm/kmsan/shadow.c                                  | 199 +++--
 mm/ksm.c                                           |   1 +
 mm/list_lru.c                                      |  75 +-
 mm/maccess.c                                       |   9 +
 mm/madvise.c                                       |  47 +-
 mm/memcontrol.c                                    | 446 +++++-----
 mm/memfd.c                                         |  17 +
 mm/memory-failure.c                                |  88 +-
 mm/memory-failure.h                                |  36 +
 mm/memory.c                                        |  22 +-
 mm/memory_hotplug.c                                |  17 +-
 mm/mempolicy.c                                     |  14 +-
 mm/memremap.c                                      |   4 +-
 mm/migrate_device.c                                |   2 +-
 mm/mlock.c                                         |  29 +-
 mm/mm_init.c                                       | 278 +++---
 mm/mm_init.h                                       |  13 +-
 mm/mmap.c                                          |   4 +-
 mm/mmap_lock.c                                     |   6 +-
 mm/mmu_gather.c                                    |  16 +-
 mm/mprotect.c                                      |  63 +-
 mm/mremap.c                                        | 125 +--
 mm/nommu.c                                         |   1 +
 mm/page-writeback.c                                |  19 +-
 mm/page_alloc.c                                    |   3 +-
 mm/page_ext.c                                      | 221 ++---
 mm/page_io.c                                       |  94 +-
 mm/page_owner.c                                    |   9 +-
 mm/page_vma_mapped.c                               |   1 +
 mm/percpu.c                                        |  63 +-
 mm/readahead.c                                     |  20 +-
 mm/rmap.c                                          |   5 +-
 mm/secretmem.c                                     |  34 +-
 mm/shmem.c                                         |  15 +-
 mm/shrinker_debug.c                                |   5 +
 mm/sparse-vmemmap.c                                |  90 +-
 mm/sparse.c                                        |   6 +-
 mm/swap.h                                          |  25 +
 mm/swap_state.c                                    |  13 +-
 mm/swap_table.h                                    |  14 +
 mm/swapfile.c                                      |  30 +-
 mm/tests/vmstat_kunit.c                            | 157 ++++
 mm/truncate.c                                      |  10 +-
 mm/userfaultfd.c                                   | 177 ++--
 mm/vma.c                                           |  75 +-
 mm/vma.h                                           |   3 +-
 mm/vma_exec.c                                      |  22 +-
 mm/vmalloc.c                                       | 302 +++++--
 mm/vmpressure.c                                    |  18 +-
 mm/vmscan.c                                        | 110 +--
 mm/workingset.c                                    |  11 +-
 mm/zsmalloc.c                                      | 373 ++++----
 mm/zswap.c                                         | 269 ++++--
 tools/mm/.gitignore                                |   2 +
 tools/mm/Makefile                                  |   2 +
 tools/mm/memory-failure/hwpoison-panic.c           | 359 ++++++++
 tools/mm/page-types.c                              |  38 +-
 tools/mm/page_owner_sort.c                         |   3 +-
 tools/mm/thpmaps                                   |  13 +-
 .../selftests/alloc_tag/allocinfo_ioctl_test.c     |   1 +
 tools/testing/selftests/cgroup/test_memcontrol.c   |  11 +-
 tools/testing/selftests/cgroup/test_zswap.c        |   2 +
 .../selftests/cpu-hotplug/cpu-on-off-test.sh       |   2 +-
 .../selftests/damon/damos_apply_interval.py        |   2 -
 tools/testing/selftests/damon/sysfs.py             |  12 +-
 tools/testing/selftests/damon/sysfs.sh             |  52 ++
 .../selftests/damon/sysfs_memcg_path_leak.sh       |   8 +-
 .../selftests/damon/sysfs_no_op_commit_break.py    |   1 -
 .../sysfs_update_schemes_tried_regions_hang.py     |   1 -
 tools/testing/selftests/memfd/memfd_test.c         |  16 +-
 .../selftests/memory-hotplug/mem-on-off-test.sh    |   2 +-
 tools/testing/selftests/mm/Makefile                |   2 +
 tools/testing/selftests/mm/cow.c                   |   2 +-
 tools/testing/selftests/mm/folio_split_race_test.c |   2 +-
 tools/testing/selftests/mm/guard-regions.c         |  10 +-
 tools/testing/selftests/mm/hmm-tests.c             |  26 +-
 tools/testing/selftests/mm/hugetlb-mremap.c        |  69 +-
 tools/testing/selftests/mm/khugepaged.c            |  89 +-
 tools/testing/selftests/mm/khugepaged_race.c       |   2 +-
 tools/testing/selftests/mm/khugepaged_sync_check.c |   2 +-
 .../testing/selftests/mm/ksft_madv_cold_pageout.sh |   4 +
 tools/testing/selftests/mm/ksm_tests.c             |  16 +-
 tools/testing/selftests/mm/madv_cold_pageout.c     | 971 +++++++++++++++++=
++++
 tools/testing/selftests/mm/madv_populate.c         |   5 +
 tools/testing/selftests/mm/memory-failure.c        | 128 ++-
 tools/testing/selftests/mm/migration.c             |   8 +-
 tools/testing/selftests/mm/mkdirty.c               |   2 +-
 tools/testing/selftests/mm/mlock2-tests.c          | 248 +++++-
 tools/testing/selftests/mm/mremap_test.c           |  64 +-
 tools/testing/selftests/mm/pagemap_ioctl.c         |  63 +-
 tools/testing/selftests/mm/prctl_thp_disable.c     |   4 +-
 tools/testing/selftests/mm/process_madv.c          |   2 +-
 tools/testing/selftests/mm/protection_keys.c       |  20 +-
 tools/testing/selftests/mm/run_vmtests.sh          |  42 +-
 tools/testing/selftests/mm/soft-dirty.c            |   8 +-
 tools/testing/selftests/mm/split_huge_page_test.c  |   2 +-
 tools/testing/selftests/mm/transhuge-stress.c      |  25 +-
 tools/testing/selftests/mm/uffd-common.c           |  55 +-
 tools/testing/selftests/mm/uffd-unit-tests.c       | 423 ++++++++-
 tools/testing/selftests/mm/uffd-wp-mremap.c        |  19 +-
 tools/testing/selftests/mm/vm_util.c               |  71 +-
 tools/testing/selftests/mm/vm_util.h               |  38 +-
 .../powerpc/primitives/linux/instrumented.h        |   3 +
 tools/testing/selftests/proc/proc-maps-race.c      |  89 +-
 tools/testing/vma/include/dup.h                    |  20 +-
 274 files changed, 9534 insertions(+), 4651 deletions(-)
 create mode 100644 mm/damon/tests/paddr-kunit.h
 create mode 100644 mm/memory-failure.h
 create mode 100644 mm/tests/vmstat_kunit.c
 create mode 100644 tools/mm/memory-failure/hwpoison-panic.c
 create mode 100755 tools/testing/selftests/mm/ksft_madv_cold_pageout.sh
 create mode 100644 tools/testing/selftests/mm/madv_cold_pageout.c
 create mode 100644 tools/testing/selftests/powerpc/primitives/linux/instru=
mented.h

