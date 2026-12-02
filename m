Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183040;
	b=D4ThTlnwtDZD+bWulSiCDW2Fx99vz94v80vcQxrz3IB5K/4E1SwB0pjwjtjymlpHDZ37
	 JAN5hIXOessq44zkuIMOEFyJRSejnq7eierSFzbQXXRCH0vYNJVa8Ew2YRzYZLDmydqmu
	 v1eCFpMsZxlZupBLHG2vy0zvysQJgTj8uxXN+CEhbeA7kySceWSprdMb7gJpKXupx6V/3
	 5legxp2Qf4tv6qGlM6nQvsp0sxciasXv+R5+9Kd1DNhpvg/7ynkXMPsmTb3N0klvnUjFH
	 wS7CX+EJ0iKb0wUMTGWYsVi55x2dVFI9Dk8KLzpzDN9/xRkyMjE/lVUtqY4kyoSMwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183040;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xlFBmjB0Tbn5gSynF4C3AeT3QW83mCpR+tv82RtSqPE=;
	b=BqzHywAKNMnOWZFjuFvLkSDVb8+1tKeKd7305mNndZiu8ZS+slB6YFLDGB755AIpTE8A
	 Y3Gk+Ok8nbKQ883skj10L5zu9BRbbmTujWoxhjnnnHsStuuJ2KpJtt2A/nmY2JDqRhuAu
	 xKah/KD4kXtX+hSpr8AoyZcElzEbslAPNVKmKLE6R95defOc3I8n5fHTiH+Skpe5c+9E/
	 84IvsYzA3JhI6FUL50RaaPKfqu3cyBXcDmJ6M5VdStPv4BU/OaatvILJgWNcCSLSECiM5
	 3sFBlAsOgbIwflClsgI78vfpuvqBKueqAOZYk6qGr4MYV8HSTEuIBvEcq+h+8SP33og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XMr8tVc1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D37606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XMr8tVc1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49EC1F00897;
	Wed,  2 Dec 2026 03:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183039;
	bh=xlFBmjB0Tbn5gSynF4C3AeT3QW83mCpR+tv82RtSqPE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XMr8tVc1UWLqdH+h+pYExguMLrLB2AqxD4w3euAxwyO1p1PYObz9xDxaKjsgkRPws
	 2Oja45WyAbDy0MIzl7SCtM7mnZjX6D/7KMkXgTOCevUNACxabr7R/wHulcmgsyW6+G
	 m/HtmTq3KAiIwPy0Hv9tcqW5vifgHItxgVCgydqo=
Date: Tue, 01 Dec 2026 19:43:59 -0800
To: mm-commits@vger.kernel.org,ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <awXHR007d8MlhJUC@gremlin>
References: <awXHR007d8MlhJUC@gremlin>
Subject: [folded-merged] mm-vma-drop-mm-asynchronously-in-vma_start_read-fix.patch removed from -mm tree
Message-Id: <20261202034359.B49EC1F00897@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm-vma-drop-mm-asynchronously-in-vma_start_read-fix
has been removed from the -mm tree.  Its filename was
     mm-vma-drop-mm-asynchronously-in-vma_start_read-fix.patch

This patch was dropped because it was folded into mm-vma-drop-mm-asynchronously-in-vma_start_read.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm-vma-drop-mm-asynchronously-in-vma_start_read-fix
Date: Tue Nov 24 09:31:33 AM PST 2026

tweak comment, per Lorenzo

Link: https://lore.kernel.org/awXHR007d8MlhJUC@gremlin
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>

 mm/mmap_lock.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/mmap_lock.c~mm-vma-drop-mm-asynchronously-in-vma_start_read-fix
+++ a/mm/mmap_lock.c
@@ -300,7 +300,7 @@ err:
 err_unstable:
 	/*
 	 * If vma got attached to another mm from under us, that mm is not
-	 * stable and can be freed in the narrow window after vma->vm_refcnt
+	 * stable and can be reused in the narrow window after vma->vm_refcnt
 	 * is dropped and before rcuwait_wake_up(mm) is called. Grab it before
 	 * releasing vma->vm_refcnt.
 	 */
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mm-vma-drop-mm-asynchronously-in-vma_start_read.patch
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

