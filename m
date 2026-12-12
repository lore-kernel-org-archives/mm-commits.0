Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065542;
	b=dxw9ra4/O2BIvCLmAzFfmF7+Bp7vqJLWcaq1dpzfSA7pUoxZHKpX/gzRdfRZgJqbwePs
	 /61c9ctFmk6MTY/Om0SR04TDIWAU1z8PFIqHlst2sfop4ZcyaE1UmhCxYAkqa0TnBg6Mb
	 mc2wGqHBxVB8ZTvPCTA9ZKhY7rGSZDPeIjlwOUqfCkmEhrityLCuaBSpOXKBKqiaJWdmq
	 MNad/YsO4OZ5D2niH9+NcOWc1LbmkvELiVcO/CpDB+XE7UPSstrBA8Khvmgjs3YrneaPp
	 kPFPL2uir8LgwbPhMd7QfLVj/bYU5PYf9aeff8XBsvDmqo5OQcHTI9w9b9Tdm37kYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065542;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=OKV0qE90nAjcz3u7KiXMo6xDfRkBl3jazMs3dDYju4k=;
	b=PnVrWS/4bRZ+Q5SjVE95yU2MOiuXx8VQCba/iZGfFR3KKLJCh54cx8G2X/5YkcKGVHK1
	 KzmqSasUFx4Of52+5Kbd6Rm62QzQzmjX6Mk6uUE8l232TsTTjvJdU1K+WQZxtqu/ANKyJ
	 GaQpxJm3PfMPM0NphP80CsfKQMnSe9X01Xq6tUI7xjUv4KPkLK8vrOe3fnqGMcT3izHon
	 4vlvNniH0sKpCvVgcHzb0T2PqC/8KUxC3HnMydOdED0JKHm52ZMKDvOiKIgOuZ9PAP8U0
	 /fz7bYm8djflbFPj/fQD/Zf5G7+E9HxhoEIbPFDMfB73tsdrwyEIAgJru9vKQ7RKf5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZYNBAy67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC105606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZYNBAy67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92DD51F00936;
	Sat, 12 Dec 2026 08:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065542;
	bh=OKV0qE90nAjcz3u7KiXMo6xDfRkBl3jazMs3dDYju4k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZYNBAy67oW1ZokUeAeeQoMmMggNvpEKbZy1N4Vv+dDWsa1jUZkUQehh3ZkVAUNIp7
	 DSBVAvc4bTucWtEEUilJ6v8SqA1JdabkzufGkb40RBT0dmgX//8pbS/KB0DM3cwztH
	 UC5wVf31yj7yE86ENEnhi17GvAdd9Bc46yMMxtEQ=
Date: Sat, 12 Dec 2026 00:52:22 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,peterx@redhat.com,
	david@kernel.org,chris@chrisdown.name,azpijr@gmail.com,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129-fixes-uffd-fork-acct-v1-2-f39cc449d92c@kernel.org>
References: <20261129-fixes-uffd-fork-acct-v1-2-f39cc449d92c@kernel.org>
Subject: [merged mm-stable] mm-userfaultfd-drop-fork-context-reference-outside-event_wqhlock.patch removed from -mm tree
Message-Id: <20261212085222.92DD51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/userfaultfd: drop fork context reference outside event_wqh.lock
has been removed from the -mm tree.  Its filename was
     mm-userfaultfd-drop-fork-context-reference-outside-event_wqhlock.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/userfaultfd: drop fork context reference outside event_wqh.lock
Date: Sun, 29 Nov 2026 18:25:08 +0200

When userfaultfd_ctx_read() handles UFFD_EVENT_FORK, it takes a temporary
reference to the userfaultfd context of the child and drops it with
event_wqh.lock held and interrupts disabled.

If the forking task is killed and userfaultfd_ctx_read() fails to create a
file descriptor for the new context, this may be the last reference to
that context.  The context, in turn, may hold the last reference to the
mm_struct of the child.  Dropping it also frees the pgd, and x86 takes
pgd_lock, which is not IRQ-safe, to remove the pgd from pgd_list.

This can deadlock with __split_large_page(), which calls flush_tlb_all()
with pgd_lock held.  Unless the CPU supports INVLPGB, flush_tlb_all()
sends IPIs and waits for all CPUs, but the CPU running
userfaultfd_ctx_read() spins on pgd_lock with interrupts disabled.

There is also a possible deadlock with aio.  When free_ioctx_users()
cancels poll requests, it can take fd_wqh.lock in softirq context. 
event_wqh.lock nests inside fd_wqh.lock, so all the locks taken under
event_wqh.lock must be IRQ-safe.

The stars have to align for any of this to happen, but it's easy to avoid.

Drop the reference after releasing event_wqh.lock, just like
userfaultfd_event_wait_completion() does.

[rppt@kernel.org: rewrote the changelog]
Link: https://patch.msgid.link/20261129-fixes-uffd-fork-acct-v1-2-f39cc449d92c@kernel.org
Fixes: bfe4037e722e ("aio: implement IOCB_CMD_POLL")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
  Link: https://lore.kernel.org/axCm1YqglJLIJp2r@chrisdown.name
Cc: Peter Xu <peterx@redhat.com>

 mm/userfaultfd.c |   17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

--- a/mm/userfaultfd.c~mm-userfaultfd-drop-fork-context-reference-outside-event_wqhlock
+++ a/mm/userfaultfd.c
@@ -3540,12 +3540,6 @@ static ssize_t userfaultfd_ctx_read(stru
 		ret = resolve_userfault_fork(fork_nctx, inode, msg);
 		spin_lock_irq(&ctx->event_wqh.lock);
 		if (!list_empty(&fork_event)) {
-			/*
-			 * The fork thread didn't abort, so we can
-			 * drop the temporary refcount.
-			 */
-			userfaultfd_ctx_put(fork_nctx);
-
 			uwq = list_first_entry(&fork_event,
 					       typeof(*uwq),
 					       wq.entry);
@@ -3581,10 +3575,17 @@ static ssize_t userfaultfd_ctx_read(stru
 			 * it succeeded we'll hold it because the new
 			 * uffd references it.
 			 */
-			if (ret)
-				userfaultfd_ctx_put(fork_nctx);
+			if (!ret)
+				fork_nctx = NULL;
 		}
 		spin_unlock_irq(&ctx->event_wqh.lock);
+
+		/*
+		 * Drop the temporary refcount unlocked, it can be the
+		 * last one and free the child mm.
+		 */
+		if (fork_nctx)
+			userfaultfd_ctx_put(fork_nctx);
 	}
 
 	return ret;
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

