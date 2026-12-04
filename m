Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342693;
	b=O+/XRS+QxgoBAy5W3dKulAvuZYq+0Jqi57/ns8UX6kX4x66nfhspXp2+ByUaXaf+08Xb
	 eQRi6HGJ9q9Odm4ez7vOcCfizvvX9xVDxzoIeCE2LsJEbX93Qf7mYI59FvIo4sMZTwfmO
	 N+KvoHbppPROsPfUlth97DTZQWAQMwBMfAGUgpQb4LXzQpPduUqdX0/QSFQCAk2zGzXKR
	 ri2rz9l4Q4VC1dyEpLDN5ezPEKZdtTrRqhW/XQw4HrF1/LDuMgRNBI3pRmIAF94/h1jxW
	 T1y7QUAt6RtBFAj8TLR51FPDL+AW/9Xaf9vMzxW+wcRa2LBg79lRH6YV8VkC1JHsStg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342693;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=o+i6HazMOCHzv0XjksK7CMu4qnF1+LZFCP86l+DY4Lg=;
	b=uXfaUStV5+gLaA5DvPs5FRsQWc4JzhYKaiSwq1CQRPdq6t2hxwTstCkVcbj5vhe4OMNg
	 7hE79yOdnezzy8cQ94j1eCbUOh3w0sGjiVRCVazj3j7yjVtoilqKOPKEWn4YO1MsiDevJ
	 s198+4oYaeFaQVHyJHCXbkuISQaA5Cl3nWaPdOc2Ky8rkcWp2IzQB53p+6oHZE+w5+hWB
	 ybEFHKADjDYBojzdug7SFZ3qPO2sKARG/VyebUnkWGdbMqshOQC1CuxTA5lo1Eeskt8wz
	 rWLch91uHEqMLCK14jwc2gpr03XASlV+WtKybWxGg2qGVjD3aC3UZHLqNmmcDkkZevQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bVwowrTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB10B606A322
	for <mm-commits@vger.kernel.org>; Fri,  4 Dec 2026 00:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bVwowrTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687EE1F000C2;
	Fri,  4 Dec 2026 00:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796342693;
	bh=o+i6HazMOCHzv0XjksK7CMu4qnF1+LZFCP86l+DY4Lg=;
	h=Date:To:From:Subject;
	b=bVwowrThpaIMwDEcoDEq6YAG8VniNc1Ohgh/QqpymE44e3FAhYR354ivJ1AI5qg7+
	 GEq/lv1TswDL4WmJUKTf7PPKnlR6rzbetKyIIzUY9iCjgN+o+ZctpI/u0jVxFcniAh
	 atTg4siHd+BjI8JhJnx4kFXmGTLZYn/qGv50UxaA=
Date: Thu, 03 Dec 2026 16:04:52 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yuzhao@google.com,
	willy@infradead.org,tz2294@columbia.edu,rppt@kernel.org,osalvador@suse.de,
	nao.horiguchi@gmail.com,muchun.song@linux.dev,mt4022@columbia.edu,
	linmiaohe@huawei.com,kaitao.cheng@linux.dev,jane.chu@oracle.com,
	david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix.patch removed from -mm tree
Message-Id: <20261204000453.687EE1F000C2@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix
has been removed from the -mm tree.  Its filename was
     mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix.patch

This patch was dropped because it was folded into mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix
Date: Wed Nov 18 11:07:50 PM PST 2026

add a unpoison_pr_info message. per Miaohe

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jane Chu <jane.chu@oracle.com>
Cc: Kaitao Cheng <kaitao.cheng@linux.dev>
Cc: Mani Tofigh <mt4022@columbia.edu>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Tal Zussman <tz2294@columbia.edu>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Zi Yan <ziy@nvidia.com>

 mm/memory-failure.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/mm/memory-failure.c~mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix
+++ a/mm/memory-failure.c
@@ -2818,8 +2818,12 @@ int unpoison_memory(unsigned long pfn)
 	 * flag in folio->private, which stays set on the leaked folio.
 	 */
 	if (folio_test_large(folio) &&
-	    folio_test_hugetlb_raw_hwp_unreliable(folio))
+	    folio_test_hugetlb_raw_hwp_unreliable(folio)) {
+		unpoison_pr_info("%#lx: cannot unpoison, poisoned subpages are unknown\n",
+				 pfn, &unpoison_rs);
+
 		goto unlock_mutex;
+	}
 
 	ghp = get_hwpoison_page(p, MF_UNPOISON);
 	if (!ghp) {
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio.patch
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

