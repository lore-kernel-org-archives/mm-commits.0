Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342576;
	b=QLnuF9MBgYpTiN8Uro40lcVkc/3dnqpv9y80E5rXW2KDzplDsCVx8KwxpBNYPLg12u5D
	 NpcUanNuXa8IviEBybloMwazh4xbc20BrvM/Ampnoie46d/5rxV6XUfo3IMr0Kuc2JxMw
	 8gObx0MXNI21oZtI3odlY4DJu2vCHVuXqm/ToszxL+BohqpDqRC7jZ5Pkyr/gkS6huM6Z
	 tuuS7EAw8dZH4AhrWeRFflRBqVk/lSnpvoiJTUcoXkhXX46RKcF89fQFyce2uQVwkaLEa
	 3LlDhf9N2OfDqwuvNWmelOAyaxlzWWdyzOpLRp59LGZR4Z1gBYrj3JR5uaClB3MFiYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342576;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=TrRUasZOXhEOIGkJbTPS08czHkK+C2w76ECafGG6VwE=;
	b=19pq+ad9gL+Z8cr15cMwdk3BS4btQ4Wrs0r+RmLFPSd3EbbZJ1HqXuEBTUZC1GgHAkWi
	 nywL4N3keQFlKgiUNhpqijH3yNOUy5Ly1vMBAaHyGfZst92BG6oHzuXbbTByOv2nGrhld
	 WSwHBNLQKKR1R/hVqfXYeX5KcV9NjrkmhMn3vsOfOmMJRp/1coS2InKs0ZMHgqKpF1gaJ
	 rqF3FsTmrMEiFaUA09afDT/KoJHIFeDnQH0DSSRQZ/Ke1ACZ0a6gZ28L+9mINcD11oCYA
	 tXbEiybNQRaQoZBQF8uYHhD5Ug52d42ML19Mf+M4YSw0y1gRk/lZk+q2qthcDKA4WlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=A5Dyei40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1C4606A322
	for <mm-commits@vger.kernel.org>; Fri,  4 Dec 2026 00:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=A5Dyei40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F91D1F000CE;
	Fri,  4 Dec 2026 00:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796342575;
	bh=TrRUasZOXhEOIGkJbTPS08czHkK+C2w76ECafGG6VwE=;
	h=Date:To:From:Subject;
	b=A5Dyei40XfaXtEbAR0gsvCSDiqaQdHS5Kksr9Ryi5ufvOZ3SoFkjOTj+Gx4Sr5EXa
	 L6iGKK3azWWrpw9yehOq9iCCE48XBVi57HJTkWZ1CckAqB5Q2Yakk6qXk7aX1Kdn8Z
	 ZHVCQn3omHjKXa3sxgQ7oALwGfy/wtKHr3y7zjPQ=
Date: Thu, 03 Dec 2026 16:02:54 -0800
To: mm-commits@vger.kernel.org,jocolema@redhat.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests-fix.patch removed from -mm tree
Message-Id: <20261204000255.9F91D1F000CE@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests-fix
has been removed from the -mm tree.  Its filename was
     selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests-fix.patch

This patch was dropped because it was folded into selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests-fix
Date: Fri Nov 13 08:39:39 PM PST 2026

s/read_pmd_pagesize/pmd_size/

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: "John J. Coleman" <jocolema@redhat.com>

 tools/testing/selftests/mm/uffd-unit-tests.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/mm/uffd-unit-tests.c~selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests-fix
+++ a/tools/testing/selftests/mm/uffd-unit-tests.c
@@ -2486,7 +2486,7 @@ static void uffd_mmap_changing_test(uffd
 
 static int set_pmd_pagesize_nr_pages(uffd_global_test_opts_t *gopts, const char **errmsg)
 {
-	uint64_t pmd_pagesize = read_pmd_pagesize();
+	uint64_t pmd_pagesize = pmd_psize();
 	if (!pmd_pagesize) {
 		if(errmsg)
 			*errmsg = "failed to retrieve pmd page size";
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix-2.patch
mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats-fix.patch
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
mm-huge_memory-set-memcg_data-before-a-split-page-leaves-the-folio-fix.patch
xarray-fix-index-jumping-backwards-in-xas_find_marked-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

