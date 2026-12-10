Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926544;
	b=rctIGIOk3isHou3KhSzk0rZSfSWm4TGHvOcnGe+T+FlDeJVjDa52+f6FDL2Au9d7jrou
	 8JLcOaBICUGj02gHa6HHXl2HvhFlkqN1qTzzQrO+wPgmrUyl28ZwIWwV2jilvt70p8cgK
	 PYXc1bTI9u69PcU5yjOT8FpOrhizAKyVzmzuN8eUmIJn6Gy49dA/FEIHdOaLIDIEGvSL9
	 yMfyKC3gPHL572yseHViTbjEvh9tE3Rvh8068nGkEspPo66wJIt/g4Yuf7mvAYRRU+SR7
	 zlcwfQl5vmb3qK6ChSliKjeSauRwebdDtnQsfjcfIEUxHkq4Z7jrzNkXzy35LCn4tBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926544;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=yvIwU3kXBGoUUA5hOtUk9TuHam1xFyTbRaBX6tlAjc4=;
	b=CUMYqwcLwNdXWLWDdWMKYSw/yOqVH1Yorqu/gqiwjrAPqfSm4wTqck+6PpdQAi3VWPdk
	 gIzIOFAXzJeK2YUAVNAUJUMgtDUqdsP9fbiV/sUVB+/dRSG+kFwjWUVubUNi5/BvEqvze
	 9GkzgyIF4lTd/abqwKpgBTfxTM9lXOAdlyPpKvEpAxBqsihVP4Vza0pQ/a9TJZ9cVviQd
	 omJfGm86TY5Rgz/TOc9ERdzC7SlQpFqUmMZ6IvMUms1qY/yrSNxwdOhYB3tDOgJdEhd0m
	 ZEHfnHl5WnGAuiDgVSlfQUxTAEeF3xqNqKb/D6GAzYG4lEFaHQCWSIalwFIpnGBjrKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="dO/91fUj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDA5606A681
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 18:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dO/91fUj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD42B1F0092B;
	Thu, 10 Dec 2026 18:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796926544;
	bh=yvIwU3kXBGoUUA5hOtUk9TuHam1xFyTbRaBX6tlAjc4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dO/91fUjk6/w7RMYZtJcGNlkKRUeyhkevD8Nc/7MAvhYhYBmJgSZMEgxGn4WouQ2m
	 +KaG3IK+FOTgcBsTCX1oN/mo9WLGS7OfA2AhlsahkLncV4dv8rI6jwX+XJMFU+5PA/
	 4XD1IYDD865BlMdSHSDt3t+tuuixBzlziu0j5wpM=
Date: Thu, 10 Dec 2026 10:15:43 -0800
To: mm-commits@vger.kernel.org,wujianyue000@gmail.com,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209004300.110088-1-wujianyue000@gmail.com>
References: <20261209004300.110088-1-wujianyue000@gmail.com>
Subject: [folded-merged] mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix.patch removed from -mm tree
Message-Id: <20261210181543.DD42B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: use vma_test() for reservation flag checks
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix.patch

This patch was dropped because it was folded into mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/hugetlb: use vma_test() for reservation flag checks
Date: Tue, 08 Dec 2026 19:26:55 -0800

Use the VMA flag API for the VM_MAYSHARE checks added by Jianyue Wu's
HPAGE_RESV_UNMAPPED fix.  The conditions and behaviour are unchanged.

Link: https://lore.kernel.org/r/20261209004300.110088-1-wujianyue000@gmail.com
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jianyue Wu <wujianyue000@gmail.com>
Cc: Lorenzo Stoakes (ARM) <ljs@kernel.org>

 mm/hugetlb.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix
+++ a/mm/hugetlb.c
@@ -4982,7 +4982,7 @@ void hugetlb_split(struct vm_area_struct
 	 * The reservation owner can unmap folios after vm_area_dup().
 	 * Copy the source VMA's flag while holding the file rmap lock.
 	 */
-	if (!(vma->vm_flags & VM_MAYSHARE) &&
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
 		set_vma_resv_flags(new, HPAGE_RESV_UNMAPPED);
 
@@ -5369,7 +5369,7 @@ unsigned long move_hugetlb_page_tables(s
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
 	/* Copy the source VMA's flag even if its PTEs are empty. */
-	if (!(vma->vm_flags & VM_MAYSHARE) &&
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
 		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
 	if (anon_vma)
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-memory-failure-truncate-poisoned-fuse-page-cache-before-teardown.patch
selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch
selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch
selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch
selftests-mm-memory-failure-extend-page-cache-test-files-with-pwrite.patch
selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch
selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch
selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

