Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790212;
	b=a9LRbvbUJof+hafHfO2UB1S50jRuFw8aV7ejKeN/f2ea7z7iIB2vLb1aJ/GA1xbwE3J+
	 qYU44cq+gdWm/WPwi8k8a+Hfc6vnu4lfTZPs+alq6QtYWD5RcsE3qywC43UoUyxLBIfXt
	 1hlDWHHq3hbhmvtMCJxi+1KKH8riGnAZum9S+K18HkV305gju2XmuvY8iuR98KskPJxiy
	 2SFJCwfIc5o4Of85pNsvycOVAOUiF57n9CzVgCH1mKgZA6kTSDvFrLgmvUtY1QvGPmAeR
	 0sFgQOPiVnT11q9qDOAqFlE2+zHy3fz+hi3kfBj1NEmRCtwxz6l6JFwUsf9I4qXyDcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790212;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Bw6DcJkGVfHjsI7cPitk+zwzOfPB0rBmmIMZ71+n3hA=;
	b=2Wx5EMnNlCmQjefwdc7ykqOsEkgkNMW0d1/sLY8g3S0sE2/c0u3hUL6D5aXEKITcaHIH
	 N1oLf4TWr73zofneQatnotXGIT3yJImZon9mBH3bEaGy+9e0qO/DCAQ/9iJQS2TeQjikB
	 AyKspE+PpcDjeRdbjv+7z2/US8sqFVLpDpmrUvZTcYn3OpFEmK/jZkVJyp3NeNS+9SwTd
	 rFD1haoJ90JSy0gCMEXCsjvK9wXvJMwVUfupNCP8oLR/aNa7BLpGR7Ir6vlxJfT2rLyIv
	 i3nSMtvqCT/cFznD0G+fjmG/Rjv7hTbsqbXR8Z4u/7h89JCvG9tyWrvb03LlPSdbikg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=snHRLqiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6237606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 04:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=snHRLqiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4471F0092B;
	Wed,  9 Dec 2026 04:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796790212;
	bh=Bw6DcJkGVfHjsI7cPitk+zwzOfPB0rBmmIMZ71+n3hA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=snHRLqiGEsaj8S/JX1VxkgrYE2FJxB5kjvZqw8exLZzfjNHZNphujzgSnIfXNJF8A
	 yiJaA7GKBXFcVojy2rfvJuEoB+SmKPQTHsgq7I614FpEP8RwydQRK2hD9QHEL2jRLj
	 42lkgaMrWxtu78x+XR17aXPbibbJqgEAA0OMHDYw=
Date: Tue, 08 Dec 2026 20:23:31 -0800
To: mm-commits@vger.kernel.org,wujianyue000@gmail.com,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209004300.110088-1-wujianyue000@gmail.com>
References: <20261209004300.110088-1-wujianyue000@gmail.com>
Subject: + mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix.patch added to mm-unstable branch
Message-Id: <20261209042332.4F4471F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: use vma_test() for reservation flag checks
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix.patch

This patch will later appear in the mm-unstable branch at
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
mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

