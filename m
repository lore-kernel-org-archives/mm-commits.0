Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685806;
	b=ZtE90wV6OGiZwJq2rnnJ/sVA6qeZtjgDcZI2/GduwBd24vuQxGp2lNBuyJ4Kt/6n0/MS
	 TnVum2kZwdy1aznJ32T7PX2yztpTYehkg3noE3kvaVp746ZQsdyLcQIENd72vbcQaHSy1
	 uqRTWq2RS9YbObc1KBT2fVMz3ysfsXB6vBOw/O6/eSPvpmUG8u8acdthtvECzquWindmg
	 BcsSWGHzfYs1eryEg22zvVkjv5WIA0v/PN838L6MQzMvOQdspfeyJd4PoTzbkwroGaAqW
	 4X9xVT8jJ5TgkYkdYzwGWPpZKeo1xNxMH5R0MKtdPefyhjYRqnTQWEnM7vkfP+/VYUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685806;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=ttt3aAZKotSAJXtCgCRp/H0XYqlDCqs0/iQwn73kUdg=;
	b=Nt0qX7tIRGTIBo9LjFXzCJgr3QV1oPUg78nxeh5JTA4mLpSc+R54XVBvXUUqb6SnHWPw
	 WUeoxQsIG0n69YXvFzTtTagWyjTwwilvBr9nU5kPyDfqmGKo4D3oG9kHahs/BdJ9V2yfv
	 EEcTKEfQvXPfRD2Yz+/H5W8gFBLXqHIf55KUcdsSO4eRR1NMbE5bdk13bgBe198lcX7l+
	 QiUsfzXlaFXzI0IwJIN9dowhM1XZYRbjEc0QHgjfYvkmBg0ewWT8nOtB9vldp7i+W9/Ln
	 0IaD8PhRfA9k/Nffa4aHsQMBfQssYCf11YOt5mqG/BOpwTh2QbbrrJJOYrHOd18BjFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EGjKlMOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57E1606A31D
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 23:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EGjKlMOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0629E1F00936;
	Mon,  7 Dec 2026 23:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796685806;
	bh=ttt3aAZKotSAJXtCgCRp/H0XYqlDCqs0/iQwn73kUdg=;
	h=Date:To:From:Subject;
	b=EGjKlMOnAq8FxwmOEmMvyPjnS6xoozwhAV5oJZzh2NfULQvqZ9cEaySsfaG+IpV4h
	 JU+oOX88Ol9//A2r4sFfD5SYdIa5M8p9Zj79aUjBEHyEOZrF/25rODQip5zBpGCVta
	 UKDxOZuGwwH2ma4A84OfxH8FOQV0TXo9+grsXx44=
Date: Mon, 07 Dec 2026 15:23:25 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,tujinjiang@huawei.com,
	shardul.b@mpiricsoftware.com,janak@mpiricsoftware.com,dev.jain@arm.com,
	david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] lib-test_xarray-check-unused-spare-node-after-range-creation.patch removed from -mm tree
Message-Id: <20261207232326.0629E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/test_xarray: check unused spare node after range creation
has been removed from the -mm tree.  Its filename was
     lib-test_xarray-check-unused-spare-node-after-range-creation.patch

This patch was dropped because it was folded into lib-xarray-free-unused-spare-node-in-xas_create_range.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: lib/test_xarray: check unused spare node after range creation
Date: Sun, 15 Nov 2026 00:10:24 +0000

Shardul Bankar's "[PATCH v4] lib: xarray: free unused spare node in
xas_create_range()" [1] releases a spare node left over after range
creation.  Exercise the case without depending on allocator failures or
timing: let xas_nomem() reserve a node, then populate the relevant XArray
node through a separate operation before xas_create_range() retries.

Check that the retry succeeds and releases the unused spare node.

Link: https://lore.kernel.org/r/20251204142625.1763372-1-shardul.b@mpiricsoftware.com [1]
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shardul Bankar <shardul.b@mpiricsoftware.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: David Hildenbrand (ARM) <david@kernel.org>
Cc: Dev Jain <dev.jain@arm.com>
Cc: <janak@mpiricsoftware.com>
Cc: Jinjiang Tu <tujinjiang@huawei.com>

 lib/test_xarray.c |   31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

--- a/lib/test_xarray.c~lib-test_xarray-check-unused-spare-node-after-range-creation
+++ a/lib/test_xarray.c
@@ -1834,6 +1834,34 @@ static noinline void check_create_range_
 	xa_destroy(xa);
 }
 
+#ifdef CONFIG_XARRAY_MULTI
+static noinline void check_create_range_spare(struct xarray *xa)
+{
+	XA_STATE_ORDER(xas, xa, 0, XA_CHUNK_SHIFT);
+	bool spare_left;
+
+	XA_BUG_ON(xa, !xa_empty(xa));
+
+	/* Model a failed allocation followed by a successful xas_nomem(). */
+	xas_set_err(&xas, -ENOMEM);
+	XA_BUG_ON(xa, !xas_nomem(&xas, GFP_KERNEL));
+
+	/* Model another user populating the tree before the retry. */
+	xa_insert_index(xa, 0);
+	xa_insert_index(xa, 1);
+
+	xas_lock(&xas);
+	xas_create_range(&xas);
+	xas_unlock(&xas);
+
+	XA_BUG_ON(xa, xas_error(&xas));
+	spare_left = xas.xa_alloc != NULL;
+	xas_destroy(&xas);
+	XA_BUG_ON(xa, spare_left);
+	xa_destroy(xa);
+}
+#endif
+
 static noinline void check_create_range(struct xarray *xa)
 {
 	unsigned int order;
@@ -1867,6 +1895,9 @@ static noinline void check_create_range(
 	}
 
 	check_create_range_3();
+#ifdef CONFIG_XARRAY_MULTI
+	check_create_range_spare(xa);
+#endif
 }
 
 static noinline void __check_store_range(struct xarray *xa, unsigned long first,
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

lib-xarray-free-unused-spare-node-in-xas_create_range.patch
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

