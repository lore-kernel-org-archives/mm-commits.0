Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183042;
	b=PMc/U7J4Aj4tINPg7M6BtlJ2WH0UVJEhXP8ET+3Y7Fj6nzOhOTYh7b5vprVt+id0dtQw
	 mimKsxWw2mQ0iLQWrQU0KRGLFemUpKJXfTIsOK/R1nfmetRFdcaDLqi6tAbJtgMtMuCYr
	 T4d/jlpvfJJLh855Ddq9bS7R69zDH9tx941yaK/FQX7xpRXv26gENO1OQdl2vNI5u/IsC
	 +g8ihHU+a7XXr+cZRRYdOeKeTZkbI8hlCUYW/DTGSUuPYZEk1Z1GXgF7qpgsqHEh3xHmL
	 E3W3quQzMY3vvRcI8nG/DAoYcHa7VXDm8mCXGaEnolZC6IBQD4JmWSSoze+dAmNnpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183042;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uI6+kEN2ErKL4vackzizXFhkj5tDeyLX5kSHRmuGyLw=;
	b=TTsojHT9HnGESqjbvJ3eJlDUt2leDb7xcFbZ+5esUB6Hhz3MTBB5AzfZ0kSzd5tBDQEx
	 HzqFPFVDUosbMtcBSAN7Y79c2yf0g3ZahdBSPuA1M5hMdmrR/A9PI4OqD88Zxq0H8uczf
	 IHR0f006L99MT5pDVtk+1lN5x1KRf6uzEnRY4CEDveolg6e8YcZbwV8/pyRDC4nJHbLAU
	 vHZdox5KzAIXmSMKHu0dp7tHOLbzn8NUUog4W/gSTbAcrd9gyyDJ8sa0Ftbi7PMg1ed04
	 yvgR19Qmb1d2liEueg3SjGmsQxsDkJ0KSliEK7uejRCg5fTXoPciJL7phFAb01pH5LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DluBWCX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92890606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DluBWCX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F571F00919;
	Wed,  2 Dec 2026 03:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183041;
	bh=uI6+kEN2ErKL4vackzizXFhkj5tDeyLX5kSHRmuGyLw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DluBWCX7TVs62Y0+x9Yh2jcYS2KmOS/T5n6br0FFeZG9gk/xdj8sPq+fULe+N4p0D
	 6j6uInZ2ZcsxHvVD9isjXb7FTOGdexoJHQkbb6M63C8Ftbnl6dQtUadai1bm1kUJIt
	 UugMc/ebwbq30GS8fKe0KvNO184zrUDxE3X8Ctik=
Date: Tue, 01 Dec 2026 19:44:01 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <CAJuCfpEmFEX5iqLw_c94a97rVrC+xBWpKnO4rVpeDgkUfAPq7Q@mail.gmail.com>
References: <CAJuCfpEmFEX5iqLw_c94a97rVrC+xBWpKnO4rVpeDgkUfAPq7Q@mail.gmail.com>
Subject: [folded-merged] mm-vma-drop-mm-asynchronously-in-vma_start_read-fix-2.patch removed from -mm tree
Message-Id: <20261202034401.C1F571F00919@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm-vma-drop-mm-asynchronously-in-vma_start_read-fix-2
has been removed from the -mm tree.  Its filename was
     mm-vma-drop-mm-asynchronously-in-vma_start_read-fix-2.patch

This patch was dropped because it was folded into mm-vma-drop-mm-asynchronously-in-vma_start_read.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm-vma-drop-mm-asynchronously-in-vma_start_read-fix-2
Date: Tue Nov 24 02:50:40 PM PST 2026

comment fixup, per Suren

Link: https://lore.kernel.org/CAJuCfpEmFEX5iqLw_c94a97rVrC+xBWpKnO4rVpeDgkUfAPq7Q@mail.gmail.com
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>

 mm/mmap_lock.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/mmap_lock.c~mm-vma-drop-mm-asynchronously-in-vma_start_read-fix-2
+++ a/mm/mmap_lock.c
@@ -304,7 +304,7 @@ err_unstable:
 	 * is dropped and before rcuwait_wake_up(mm) is called. Grab it before
 	 * releasing vma->vm_refcnt.
 	 */
-	other_mm = vma->vm_mm; /* use a copy as vma can be freed after we drop vm_refcnt */
+	other_mm = vma->vm_mm; /* use a copy as vma can be reused after we drop vm_refcnt */
 
 	mmgrab(other_mm);
 	vma_refcount_put(vma);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mm-vma-drop-mm-asynchronously-in-vma_start_read.patch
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
mm-huge_memory-set-memcg_data-before-a-split-page-leaves-the-folio-fix.patch
ocfs2-unregister-the-jbd2-shrinker-before-journal-shutdown.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

