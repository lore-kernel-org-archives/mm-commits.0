Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754049;
	b=okPP6MkYIOsx3KYSAc4OtCCNx72yoUnSTEHGphZFtiEHQp5iogistj0TJfXryAIpdodL
	 1sarUQYYYQ4JmKUx82t0UfozGJYCEBgd0hl3fB/ES1nyBz/tGymfjNQ/aEKkJwdQHdpTk
	 Ns9wOiFIbeJPZ0T+26xgHlW87PGCzXZbWpC6RZMwxykgiuW9KWfmrJvBmb6ntSXS2koZf
	 qZy9R0CfFXLOEp8/EtWuTKnmnX/A0f8Mh7zGsfL0dA0BOWR7+sOLbtvDfvJJk8bbscsWR
	 iNkDBDTkF/PRB1/JVsHbX89oTGfIPmdt8HfRlgd3rJu+uQf6Hh7+3fMdUSEfi8PLvUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754049;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=lTaU+7rdX7Ky0zdNtWbu8uGrwZio4rHwENx7YqT0ykI=;
	b=WtpECI0AQjlS0NXg4tVP0flZAirktoqBU3uO0niEnkzq8lRKecmupeKotLHyj7S9Hea7
	 zn+lX0o8QXiVVTg7yhU8ibDvhK/8MBbEcDJrO1O/HpLZ78/eAjtr5CaPdo7WQHbF+9h7v
	 rISi1O9ncjVDDK53cWJxdh5bu9fquQBPZ1G+2bs7FWVA5iARCIOGz4SvwLCILRLVrYAcn
	 TSkvdRVBcaLTKE1vyjSnsbkD1x8RD5my8AIfSbz2nBWhtC+6FsUEYt5OIwzD8tA5LsFlF
	 cCx5/bUX2agLS6APRgiTkCd4sc1fV1+rV2eR4ck5+31NxF9MG2PiDXnMUWMCKA2o8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZvCtctyk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756D9606A32D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZvCtctyk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401561F0092B;
	Tue,  8 Dec 2026 18:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754049;
	bh=lTaU+7rdX7Ky0zdNtWbu8uGrwZio4rHwENx7YqT0ykI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZvCtctykw5XBXdRM9GhlRyS6TyJuxFre9wrdN5h65KhaAnZpVKkI0k0gru8jyJAir
	 NWxphwIXCup6CISv29fbe5WQPe3ADQriXO8TiFjjeeWjDEfFgNlEWMcCtTgxV84kwi
	 UhnNjWAo9xRrfnUVJXsym02cRZ18CHt9IQ8IdYMc=
Date: Tue, 08 Dec 2026 10:20:48 -0800
To: mm-commits@vger.kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit-fix.patch removed from -mm tree
Message-Id: <20261208182049.401561F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: correct the offset overflow comment
has been removed from the -mm tree.  Its filename was
     hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit-fix.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: hugetlbfs: correct the offset overflow comment
Date: Thu, 03 Dec 2026 22:52:58 -0800

The comment above vma_offset_start() says that neither offset helper can
overflow on 32-bit.  David's change to vma_offset_end() fixes the case
which disproves that statement.  Describe why the start offset stays
within the VMA and why the end offset needs an explicit bounds check.

Link: https://lore.kernel.org/r/20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-247741@kernel.org

 fs/hugetlbfs/inode.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit-fix
+++ a/fs/hugetlbfs/inode.c
@@ -346,10 +346,10 @@ static bool hugetlb_vma_maps_pfn(struct
 }
 
 /*
- * Can vma_offset_start/vma_offset_end overflow on 32-bit arches?
- * No, because the interval tree returns us only those vmas
- * which overlap the truncated area starting at pgoff,
- * and no vma on a 32-bit arch can span beyond the 4GB.
+ * The interval tree returns only VMAs that overlap the range starting at
+ * start, so vma_offset_start() stays within the VMA on 32-bit.
+ * The end can lie far beyond the VMA.  vma_offset_end() must check the
+ * page offset before converting it to an address.
  */
 static unsigned long vma_offset_start(struct vm_area_struct *vma, pgoff_t start)
 {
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
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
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

