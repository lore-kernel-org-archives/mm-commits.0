Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991595;
	b=yxbIfOmVWNf+9LZMORtpYel2+GNyNht1M8L20CYhXd44+GP6N4Jqs3GEmi2E1kAlRJ0u
	 gvf/nhoOhd8b0gg0KhmAsvJCW7m92dVeo87AolYn2zfsq6F2rx2tnUNyJzoKdiEcjb1Ma
	 yh6xWmrJU9w0MNUzG7zdeAYNyNDRicUBbFdLu7FPSMDJ9FgcdoGOq7w2NEKyYkMKO4gsL
	 mzqVSRcORAuGbfCHmJCy392d9Ut0r+/HhBG0HlT5nV7q+W5E4CJuhLSXwwIJKdacsBN0Z
	 mcBdIp5u0ohB9U/9lK2rxbUZ1hELcKQy12VFA/l5dcYGQ9sBN47jSeNnrrduOTrzOgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991595;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=qi8FXCMAKpuKVnj2aj3iVqBgGKibB7he/RL5pR1dAsA=;
	b=VyMv62xNusuBQEPA2xVJs+5L0L1whMelT41IIsS19tmpWkptF2rKgcWDYvVBFroy8+vy
	 sx1Ia5jphboyaG/AdcRKvkp/3coSuj1liOukeqtnU6NU1lLjvv5LpdXV9KRIsbt2m7iiy
	 O8ClbNhXhUEGOQcTmkrs261Y30rBEl4hvzsfWkWfj3cRlmkzWBkVWGHwt+f/xFDLvtVUh
	 u2U2qUOFOgAnFEogzUA6mtJ3pTnt57wCJc0BeLy9Qo7Yj4RNfbhpN3SizLN/8PZSLpJc4
	 hF1PzkqrZ8/Tg81pSI+4N+5ZwX9OrBIGkMFkvUQ6CWbLC1y3lFJj1ZDdlBcck/IfQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vXKCcPhZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED0D606A332
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 22:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vXKCcPhZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9C3A1F0089A;
	Sun, 29 Nov 2026 22:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795991595;
	bh=qi8FXCMAKpuKVnj2aj3iVqBgGKibB7he/RL5pR1dAsA=;
	h=Date:To:From:Subject;
	b=vXKCcPhZ6WtTw3nMHKczbJYq2/H1xtLL4GJWVVLkL3tczH0+5o69HDXN+ru/gICrO
	 C+W8TKwpBJ2bqrmGOYcskRMmeTTYygab3T9SnNfoN2H1cOyohznU4FkqO/HpByR8Jx
	 5V9uQ3psQSNFUsEWCl3FS5KE5lnTKS4PSBMx3a9E=
Date: Sun, 29 Nov 2026 14:33:14 -0800
To: mm-commits@vger.kernel.org,vishal.l.verma@intel.com,iweiny@kernel.org,
	dave.jiang@intel.com,alison.schofield@intel.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + nvdimm-btt-separate-map-locks-by-smp-cache-line.patch added to mm-nonmm-unstable branch
Message-Id: <20261129223314.E9C3A1F0089A@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: nvdimm/btt: separate map locks by SMP cache line
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     nvdimm-btt-separate-map-locks-by-smp-cache-line.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/nvdimm-btt-separate-map-locks-by-smp-cache-line.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: nvdimm/btt: separate map locks by SMP cache line
Date: Sun, 29 Nov 2026 14:15:31 -0800

Where SMP_CACHE_BYTES exceeds L1_CACHE_BYTES, BTT's map locks can share
a cache line. Concurrent operations protected by different map locks
then cause avoidable cache-line transfers between CPUs. This affects
performance, not the correctness of the locks.

struct aligned_lock pads each element to L1_CACHE_BYTES, but the shared
cache line can be larger. Align the type to SMP_CACHE_BYTES on SMP and
remove the redundant padding member. The array allocation size is a
multiple of the element size; kmalloc() guarantees the corresponding
alignment for that size. On !SMP, each element shrinks to the size of
spinlock_t, reducing the memory consumed by the map-lock array.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Vishal Verma <vishal.l.verma@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>

 drivers/nvdimm/btt.h |    8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

--- a/drivers/nvdimm/btt.h~nvdimm-btt-separate-map-locks-by-smp-cache-line
+++ a/drivers/nvdimm/btt.h
@@ -7,6 +7,7 @@
 #ifndef _LINUX_BTT_H
 #define _LINUX_BTT_H
 
+#include <linux/cache.h>
 #include <linux/types.h>
 
 #define BTT_SIG_LEN 16
@@ -122,11 +123,8 @@ struct free_entry {
 };
 
 struct aligned_lock {
-	union {
-		spinlock_t lock;
-		u8 cacheline_padding[L1_CACHE_BYTES];
-	};
-};
+	spinlock_t lock;
+} ____cacheline_aligned_in_smp;
 
 /**
  * struct arena_info - handle for an arena
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mm-vma-drop-mm-asynchronously-in-vma_start_read-fix.patch
mm-vma-drop-mm-asynchronously-in-vma_start_read-fix-2.patch
kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test-fix.patch
selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests-fix.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix-2.patch
mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats-fix.patch
mm-prevent-pre-content-bypass-through-mremap-and-remap_file_pages.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-memory-failure-truncate-poisoned-fuse-page-cache-before-teardown.patch
selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix.patch
selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch
selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch
selftests-mm-memory-failure-extend-page-cache-test-files-with-pwrite.patch
selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch
selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
ocfs2-unregister-the-jbd2-shrinker-before-journal-shutdown.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
kernfs-fix-a-race-on-the-count-of-mmapped-files.patch
kernfs-path-lookup-scalability-improvements.patch
kernfs-path-lookup-scalability-improvements-fix.patch
kernfs-make-getattr-lockless.patch
kernfs-make-getattr-lockless-fix.patch
kernfs-open-and-close-plain-files-without-the-open-file-mutex.patch
kernfs-keep-the-kernfs_open_node-for-a-while-after-the-last-close.patch
kernfs-open-and-close-files-with-release-without-the-open-file-mutex.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

