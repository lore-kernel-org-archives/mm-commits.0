Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685271;
	b=l5v++rFM9ILyFwweLW05Sbw0Ua+L8DHC8qWkEIpsGo1uJ4C9S0cvw/FWRh0BtTYsUfUy
	 yDAwJ0FVUm3lx9uo2NOv+10zbqAYDASAGEXfBw8Pu/s75MK3btG0DGS3dM4TglijQLAhW
	 rF5lJW+qdasXXiFD1L6qHPlcKVdb2kN419ATIPgN8XzFdi3IhvfAWeuzmRRg8AKzHuHuM
	 HpYkKgBcnsgSTDBH9RJMlYBPqcEMdBDQyuJf7UJk29juJrnSxQUSigYZXNRXRYyxst0T5
	 6TZowqSrT1zwwSrAGrYZDhRUrxPv1Jc3cQu7ESMwcSUXemFYEFRBYNgp7nV1QT/jokw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685271;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=467RyFCyNIKzarslHoZ0yIOtP8I1bVUUMaNMp7YrwA4=;
	b=J8jIoP6JXvA1r/8o8JfByprK7bskeO9iEULtz5Vxx5smn2DLWokTv4qS3GlHWvUgB/KA
	 atVixSRcdzLCHlqzYdMwKxrc9olYcDLBhRv8YBjw8WdV5sE6Flup3IRymIGQgORyQTpGV
	 bsMWk2s6d1WlkrecInKGyYKu5I1t43QWIEv+agUwzJieUY4elMpG4Ayqn2NS7hx/FCfHr
	 09giM2MJoCGbNQy59znKivhbF9/t/m4ny9JowGvNAl0ty9EJKoPXQQAv3fGrmxcVgyJvX
	 jc9A1bDLdQQ79z738jEF21UxCLmWB69zEhEgq/AU6wMMogHdgAgaesbkx7rRXA1IrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GvYaTjFz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D715606A31D
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 23:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GvYaTjFz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3DDF1F0093B;
	Mon,  7 Dec 2026 23:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796685270;
	bh=467RyFCyNIKzarslHoZ0yIOtP8I1bVUUMaNMp7YrwA4=;
	h=Date:To:From:Subject;
	b=GvYaTjFzSnOIgUaDF4kt42teptrB9Bv9I3cRgKLgL3RZ8Es5cX/FWF2nP7mxNoJAy
	 zTd8fJAnAJCyTslJY/4Z5E3qCvWVtXm5TLHZs4PGFJmDyf0u+Pv6TviiZnTKO8cL4r
	 rjha+X4Tbhb8RCAPzFg+j/eGQRXYCCYtI97sbC5s=
Date: Mon, 07 Dec 2026 15:14:30 -0800
To: mm-commits@vger.kernel.org,zenghui.yu@linux.dev,vbabka@kernel.org,
	surenb@google.com,rppt@kernel.org,peterx@redhat.com,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,jocolema@redhat.com,david@kernel.org,
	audra@redhat.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch removed from -mm tree
Message-Id: <20261207231430.D3DDF1F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: retain move-pmd coverage and verify huge PMDs
has been removed from the -mm tree.  Its filename was
     selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch

This patch was dropped because it was folded into selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm: retain move-pmd coverage and verify huge PMDs
Date: Fri, 13 Nov 2026 20:35:51 -0800

The move-pmd tests need room for a PMD-aligned range. John J.
Coleman's patch [1] provides two PMD spans, but replaces the 32 MiB
default with 4 MiB on 4K-page, 2MiB-PMD systems. With unaligned mmap
addresses, that reduces the test from about fifteen PMD-sized moves
to one. Retain 32 MiB as the minimum.

MADV_HUGEPAGE is advisory. If the source is PTE-mapped, a PMD-sized
UFFDIO_MOVE can succeed through move_pages_ptes() without exercising
the huge-PMD path. Collapse the first aligned source PMD and check its
mapping before either PMD test. Report a skip when a huge PMD cannot
be obtained, rather than reporting a pass for a PTE-only run.

Link: https://lore.kernel.org/r/20261113040045.1439391-1-jocolema@redhat.com [1]
Fixes: a2bf6a9ca805 ("selftests/mm: add UFFDIO_MOVE ioctl test")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: John J. Coleman <jocolema@redhat.com>
  Link: https://lore.kernel.org/20261115153013.1801047-1-jocolema@redhat.com
Cc: Audra Mitchell <audra@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: "Zenghui Yu (Huawei)" <zenghui.yu@linux.dev>
---
This is a fixup on top of John J. Coleman's patch [1].

My LLM-driven live-kernel runtime testbot said:

Result: PASS. On a two-node x86-64 7.4.0-rc1 guest, all three
move-pmd selftests passed with and without the patch. A kprobe
recorded 3 entries into move_pages_huge_pmd() without the patch
and 17 with it, confirming the additional huge-PMD path coverage.

A targeted allocation failure made MADV_COLLAPSE return ENOMEM;
the patched test skipped as expected, while its no-fault control
passed. An independent UFFDIO_MOVE partial-progress and cleanup
probe passed. No test failure was observed.

 tools/testing/selftests/mm/uffd-unit-tests.c |   25 ++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

--- a/tools/testing/selftests/mm/uffd-unit-tests.c~selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds
+++ a/tools/testing/selftests/mm/uffd-unit-tests.c
@@ -2124,8 +2124,28 @@ static void uffd_move_test(uffd_global_t
 	uffd_move_test_common(gopts, targs, gopts->page_size, uffd_move_handle_fault);
 }
 
+/*
+ * A PMD-sized UFFDIO_MOVE can also move PTEs. Make sure these tests
+ * start with a huge PMD, rather than passing through the PTE path.
+ */
+static bool uffd_move_pmd_ready(uffd_global_test_opts_t *gopts)
+{
+	unsigned long pmd_size = pmd_psize();
+	char *src = ALIGN_UP(gopts->area_src, pmd_size);
+
+	if (madvise(src, pmd_size, MADV_COLLAPSE) ||
+	    !check_huge_anon(src, pmd_size, 1, pmd_size)) {
+		uffd_test_skip("could not obtain a huge PMD for the source");
+		return false;
+	}
+
+	return true;
+}
+
 static void uffd_move_pmd_test(uffd_global_test_opts_t *gopts, uffd_test_args_t *targs)
 {
+	if (!uffd_move_pmd_ready(gopts))
+		return;
 	if (madvise(gopts->area_dst, gopts->nr_pages * gopts->page_size, MADV_HUGEPAGE))
 		err("madvise(MADV_HUGEPAGE) failure");
 	uffd_move_test_common(gopts, targs, pmd_psize(),
@@ -2225,6 +2245,8 @@ static void uffd_move_pmd_huge_zeropage_
 
 static void uffd_move_pmd_split_test(uffd_global_test_opts_t *gopts, uffd_test_args_t *targs)
 {
+	if (!uffd_move_pmd_ready(gopts))
+		return;
 	if (madvise(gopts->area_dst, gopts->nr_pages * gopts->page_size, MADV_NOHUGEPAGE))
 		err("madvise(MADV_NOHUGEPAGE) failure");
 	uffd_move_test_common(gopts, targs, pmd_psize(),
@@ -2493,7 +2515,8 @@ static int set_pmd_pagesize_nr_pages(uff
 		return -1;
 	}
 
-	gopts->nr_pages = (2 * pmd_pagesize) / gopts->page_size;
+	gopts->nr_pages = MAX(UFFD_TEST_MEM_SIZE, 2 * pmd_pagesize) /
+			  gopts->page_size;
 
 	return 0;
 }
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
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
selftests-mm-test-mlock-and-munlock-range-normalisation-fix.patch
selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit-fix.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

