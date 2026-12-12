Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065541;
	b=2ItMHxgeyto9hkyqczy63e52IsT2oPe5+lL1Hb9+Enaq7Qqq7Vsu/fXbXesDdakNCShG
	 WYys2eRqeQ/JMhoNdkd31CnrwjseMs+3BtJefJRkciRjp8jpm2726Bp7vLe/FFL9+8CqM
	 w/7vhP2RQ0kVjHxDPwo5WqPWNpKlzq7m6IuDFwEPqCFWsbF5oarznnM9Z/oc/Zltw5Ttb
	 BQ5dtz9k1N7gW8eUwa0wf4MNShXgwostYSd1f6zyBT1XzKk50JmNOqm7fveemOMfvyEPd
	 bbpvXsQvlwTpQ9SFcWhLYnJ6mW2q+b7eMI503wvgosViX2nh+51DlI1Xu/8+NSMBUPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065541;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=XjaGRkPrTL6f84Vjt+L2ykP3ThO+uMatY4PGU+bzMXE=;
	b=BHEGwIlGcSvGer2iQiSBvuNZksduEBShYlV5Ni8LISlKgAGIVjFL4DOJGvGXrq94dP0a
	 o7Ppqrj5XTCA4/oOpfYqWvoZ1Aq49lDKGCMRI1u+uHLmVneX5SSBFqkM6c8GvotTyiwDf
	 r9L8GFzmlQLDw+m3KYGKxNwsFqCewLnsWb5JR8MvKLa6K2GFbcIFybZ7bM2nLgPdylsmj
	 JNsqNJ7cKtzlpGRdFxazJtIV1CEZ1YUWW5tTT0f6HYJ06UhVxFxiwnf/l6V/dIk2C8V94
	 tc624S9kLyj4eKXJPkqQ2vcqj18R84Pd9eaAvFViOndzX0bTDbE//CcOckp4YYx2wtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R5xkFaE4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85863606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R5xkFaE4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4401F01562;
	Sat, 12 Dec 2026 08:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065541;
	bh=XjaGRkPrTL6f84Vjt+L2ykP3ThO+uMatY4PGU+bzMXE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=R5xkFaE42LIWCv7tCmYCZMN5CIn61LIsAWCmnziYN987LYywuixb8JuhKvVTJbi8M
	 GYYJ/bKb/Zs7gMe1BQPj7d7fbvjJ6yjhJncT8FUCnA04ekGeQWsJQuLDlpU15DwrAp
	 Z46mb3ms/ZnRW3H4h2l47PKVCTWiaY/Xhteyss3g=
Date: Sat, 12 Dec 2026 00:52:20 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,peterx@redhat.com,
	david@kernel.org,chris@chrisdown.name,azpijr@gmail.com,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129-fixes-uffd-fork-acct-v1-1-f39cc449d92c@kernel.org>
References: <20261129-fixes-uffd-fork-acct-v1-1-f39cc449d92c@kernel.org>
Subject: [merged mm-stable] mm-userfaultfd-account-memory-allocated-for-unmap-events.patch removed from -mm tree
Message-Id: <20261212085221.4F4401F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/userfaultfd: account memory allocated for unmap events
has been removed from the -mm tree.  Its filename was
     mm-userfaultfd-account-memory-allocated-for-unmap-events.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/userfaultfd: account memory allocated for unmap events
Date: Sun, 29 Nov 2026 18:25:07 +0200

Patch series "mm/userfaultfd: fixes for unmap and fork events".

These are two small fixes for userfaultfd events.

The first patch charges the memory allocated for unmap events to a memory
cgroup, so that these events can't be abused to bypass memcg memory limits.

The second patch fixes a purely theoretical deadlock in the handling of
fork events. So many unlikely things have to happen at the same time that
it's hard to imagine anybody hitting it in real life, but it's easy to fix.


This patch (of 2):

When memory registered with UFFD_FEATURE_EVENT_UNMAP is unmapped,
userfaultfd_unmap_prep() allocates a small structure for each userfaultfd
context that should be notified. These structures are usually freed only
after the monitor reads the events, so userspace controls how many of them
are allocated and how long they stay around.

They are allocated with GFP_KERNEL, so this memory is not charged to any
memory cgroup and memory cgroup limits don't apply to it.

Use GFP_KERNEL_ACCOUNT to charge this memory to the memory cgroup of the
task that does the unmap.

When the memory cgroup reaches its limit, the allocation can now trigger
reclaim or the OOM killer there. If the charge fails, it is handled in the
same way as any other failure of this allocation.

[rppt@kernel.org: rewrote the changelog]
Link: https://lore.kernel.org/20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org
Link: https://patch.msgid.link/20261129-fixes-uffd-fork-acct-v1-1-f39cc449d92c@kernel.org
Fixes: 897ab3e0c49e ("userfaultfd: non-cooperative: add event for memory unmaps")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
  Link: https://lore.kernel.org/axCm0wXyMbYOTHys@chrisdown.name
Cc: Peter Xu <peterx@redhat.com>

 mm/userfaultfd.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/userfaultfd.c~mm-userfaultfd-account-memory-allocated-for-unmap-events
+++ a/mm/userfaultfd.c
@@ -3260,7 +3260,7 @@ int userfaultfd_unmap_prep(struct vm_are
 	    has_unmap_ctx(ctx, unmaps, start, end))
 		return 0;
 
-	unmap_ctx = kzalloc_obj(*unmap_ctx);
+	unmap_ctx = kzalloc_obj(*unmap_ctx, GFP_KERNEL_ACCOUNT);
 	if (!unmap_ctx)
 		return -ENOMEM;
 
_

Patches currently in -mm which might be from mason@kernel.org are

mm-cachestat-count-each-page-only-once.patch
mm-cachestat-restart-the-walk-after-each-entry.patch
percpu-queue-the-balance-work-on-an-unbound-workqueue.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch
mm-mglru-count-all-generations-as-evictable.patch
mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch
mm-mglru-report-root-reclaim-to-memorypressure_level.patch
mm-hugetlb-fix-truncated-copy-result-in-uffdio_copy.patch
hugetlbfs-fix-deadlock-between-hole-punching-and-memory-failure.patch
hugetlbfs-recheck-the-vma-range-after-the-lock-wait.patch
mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch
hugetlbfs-seal-shm_hugetlb-files-against-growth.patch
mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch
mm-hugetlb_cgroup-track-in-use-folios-per-cgroup.patch
mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch
mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch
mm-make-mm_count-an-atomic_long_t.patch

