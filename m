Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520878;
	b=nDH2CEQxtBMQ5lJEEkLXDR/KtAhGqSYlN4aIhKPCKPJvYlmxp3tAemqJWvm7dNRNC2Hp
	 FzuTHY7Ap6XDq8jh8q/DV5p69/pNhaKJiBgSs84uqrz1sR0+DOovuF4TuD0wact1yd+LV
	 PtMNEwaNj+kgTd74eCL0bUd88pY3DVFHlbf5hgvZlGs5UC5dCntNCB2fYOdoE6ND+UEEG
	 ZZHFT+eHvrfud8bShrms09Ocz6yXl+5j9lU5/AggzLIvW6vuowcHBlFSuMKhUtkJt+KSb
	 KyOeuDEQQAB6FH6wuRXA73ExzOVD/hutbs7Qr2p0Xffb9yOcCOBvRb0X2YpaQzIgfUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520878;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=OOn9V1P/OS0+qzigFYb2N9V3+Xc/AYQpk0BkUdnLamU=;
	b=dyVzUoEWmt+bT4APkp4jUMeX4phuT8NYQk/4oZF9WB87l2UXmVVRfPgeO4XLrSh7dvRZ
	 z6XBS30KhAPLNLaGNIzaK0tlQXoRQpHNNTEH1BfFmSjCUhFdT2mNDDtfcezfCOeL/RvFx
	 hESlygn3I8JEnutMkcXs9iLoHq+OoqVc9mMzNQd3KeJrqasnUU3X5eUP5jZEcJWo2Q1lC
	 rwsdbGtBOAxZ1U4kCdLYIyty9KMjYoyJBT/Gy3nZTxLQQffd7Zp2fb8DjNqnDb12wFNWI
	 ajo+HXpkE2wFBPeKFvzy06XlYhJwf0PUxCGvR750iJCg8vOCZ/ptCW+UquqtqbCuC5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wK6cjVnR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A83606A31F
	for <mm-commits@vger.kernel.org>; Sun,  6 Dec 2026 01:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wK6cjVnR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097E91F0092B;
	Sun,  6 Dec 2026 01:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796520878;
	bh=OOn9V1P/OS0+qzigFYb2N9V3+Xc/AYQpk0BkUdnLamU=;
	h=Date:To:From:Subject;
	b=wK6cjVnRcUp8Cs6ErlPnUCIliKkSH17kQpfpEXTUESphShKYCnXp+ZbyZJkcSIQzs
	 URNL4pT/yCytr+Cyqv16ZRGRxbulRnqjcQncrrzcZIk1oH9lLDgki+XwHKfqwUKhfD
	 53EUIXycw25T/ih4QgbRgGwCpol55t/2CpYCpDgQ=
Date: Sat, 05 Dec 2026 17:34:37 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,linmiaohe@huawei.com,david@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch added to mm-new branch
Message-Id: <20261206013438.097E91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/memory-failure: don't leave a filtered HugeTLB page poisoned
has been added to the -mm mm-new branch.  Its filename is
     mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
Subject: mm/memory-failure: don't leave a filtered HugeTLB page poisoned
Date: Sat, 05 Dec 2026 14:50:00 -0800

When hwpoison_filter() rejects an error in a HugeTLB page,
memory_failure() returns -EOPNOTSUPP but leaves the page marked as
poisoned.

The filter rejects a page when a tester has used the hwpoison-inject
module's corrupt-filter-* debugfs files to limit a memory failure test to
one filesystem, one memcg or pages with certain flags, and the page is not
one of those.  Nothing else registers a filter, so only such tests are
affected.  Found by reading the code.

Depending on where the error was, the folio stays poisoned, or a tail page
still has PG_hwpoison set when the folio is later freed to the page
allocator.  free_pages_prepare() only refuses a PG_hwpoison page at order
0, so that page goes onto the free lists.  When it is later allocated, a
kernel with page checking enabled (CONFIG_DEBUG_VM, init_on_alloc,
init_on_free) quietly discards the allocated block and retries, so the
memory is lost.  Other kernels hand the page out with PG_hwpoison set.

A/B testing result: the same hwpoison filter rejected injections into four
distinct HugeTLB folios on adjacent A and B kernels.  On A, injections
into the head of both a free and a mapped folio left KPF_HWPOISON set.  On
B, the head flag was clear after those injections.  Tail injections did
not leave the head flag set on A, so the observed A failure concerns the
head cases.

Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/memory-failure.c |   36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

--- a/mm/memory-failure.c~mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned
+++ a/mm/memory-failure.c
@@ -2003,6 +2003,38 @@ static int hugetlb_update_hwpoison(struc
 	return ret;
 }
 
+/**
+ * hugetlb_undo_hwpoison - undo hugetlb_update_hwpoison() for a filtered error
+ * @folio: the hugetlb folio which hugetlb_update_hwpoison() marked
+ *
+ * hwpoison_filter() rejected the error for which hugetlb_update_hwpoison()
+ * returned 0.  @folio was not poisoned before that call, so all of the
+ * HWPoison state which it has now came from that call.  Remove it.
+ *
+ * folio_clear_hugetlb_hwpoison() must not be used for this.  It is for a
+ * folio which is being freed to the page allocator: it moves PG_hwpoison to
+ * the raw error pages, and it does nothing if the folio's vmemmap is
+ * optimized.  Here @folio stays a hugetlb folio.  Only its first four struct
+ * pages are written and those are never in the shared vmemmap tail page.
+ *
+ * The rejected error was not added to num_poisoned_pages, so it is not
+ * subtracted here.
+ *
+ * Context: The caller holds mf_mutex, and either a reference on @folio or
+ * hugetlb_lock.
+ */
+static void hugetlb_undo_hwpoison(struct folio *folio)
+{
+	struct raw_hwp_page *p, *next;
+	struct llist_node *head;
+
+	head = llist_del_all(raw_hwp_list_head(folio));
+	llist_for_each_entry_safe(p, next, head, node)
+		kfree(p);
+	folio_clear_hugetlb_raw_hwp_unreliable(folio);
+	folio_clear_hwpoison(folio);
+}
+
 static unsigned long folio_free_raw_hwp(struct folio *folio, bool move_flag)
 {
 	/*
@@ -2076,7 +2108,7 @@ static int get_huge_page_for_hwpoison(un
 	 * and reuse.
 	 */
 	if (ret == MF_HUGETLB_FREED && hwpoison_filter(page)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		hugetlb_undo_hwpoison(folio);
 		ret = MF_HUGETLB_FILTERED;
 		goto out_unlock;
 	}
@@ -2164,7 +2196,7 @@ retry:
 	folio_lock(folio);
 
 	if (hwpoison_filter(p)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		hugetlb_undo_hwpoison(folio);
 		if (migratable_cleared)
 			folio_set_hugetlb_migratable(folio);
 		folio_unlock(folio);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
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

