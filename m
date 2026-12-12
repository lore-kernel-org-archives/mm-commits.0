Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065533;
	b=EavkJIv9+/HU0mczJc3cfm+X2BF3e/frZ6hYR9Dya6VhheDuAWjxKavpUVWT2J2roUxF
	 WuMNjbeJFltOhdTI7sie0Umo+cYm2axY4sJa6dBeK8ol11F0kVYAFzGx9AAXHeHFd6YCH
	 Mx6frODHzvghhSoG1siidezJ6DmUrqjVk1OFKzOBdP1aNR5J0atL+9jqGXWNOvCDDbgp0
	 DytNG+sHfTFuDjhdG8mr7Z3lyV/2YWf7VUa1P1LoLY1b1SEziqDPseRfsv5oGa2Tej8YW
	 fzUFoR3iBstfA/8L/SZBVo1w3b8CbNxNbG/jt9Qxfp1MkFspnFGeZoDUlM7idAIWISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065533;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=eUQ+NPB4cj2xz1HU/iGJDY5hZBJtQxHiuf0arLpm0jQ=;
	b=u3YuOiH0AEHaEaC4P0XHtFd6Na2fuLRiZNW7cGg+lVUNXGiShmY25vw7OIofBEkhT6D7
	 Vv/VOxlYG2klAhN6wwQNURPLBvPyAISvYnxmOdTg2+JEAoiQHHfLrElN1qCoX2hLBR43O
	 pyJWipozVMcHQDFUWhoaWv1YjK8JWWpSzM5UKrP9Uyvrb/QIpG+I9TxCQspPMZZqqci1b
	 EhMGqrIwGjFYqeDxM5eJPWl9pEyXvhSTCBv6Msd0ZoGVo/mXYSKuGKxY8jl52RT4l4RZL
	 SteptvkDbDxz7o+6h9Fwo42dVXqpI/zscR9O0cIBskK5++nWgjds9nATqH0Viu1z0Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Z3EPHbYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24E2606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Z3EPHbYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BDA21F00936;
	Sat, 12 Dec 2026 08:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065533;
	bh=eUQ+NPB4cj2xz1HU/iGJDY5hZBJtQxHiuf0arLpm0jQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Z3EPHbYgb1IKavHNmzYmjRZj+zbr6IItGCTFpi3QtWByDR9aen0nHM12hHFtUDlvl
	 UjZKbkiI9mVk7HIIKrYoXJXuRhuULOONafCXReMLGCuL8tOmS/BYdIrE+F3FkwkMXX
	 QZo8cH296F0UiIprZyOZFlxDWEhn+wLpEaRQX70E=
Date: Sat, 12 Dec 2026 00:52:13 -0800
To: mm-commits@vger.kernel.org,glider@google.com,elver@google.com,
	dvyukov@google.com,david@kernel.org,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129-kfence_guard_zero-v2-1-d99b004b1671@kernel.org>
References: <20261129-kfence_guard_zero-v2-1-d99b004b1671@kernel.org>
Subject: [merged mm-stable] kfence-use-a-nofault-store-to-zero-the-guard-page.patch removed from -mm tree
Message-Id: <20261212085213.9BDA21F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: kfence: use a nofault store to zero the guard page
has been removed from the -mm tree.  Its filename was
     kfence-use-a-nofault-store-to-zero-the-guard-page.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: kfence: use a nofault store to zero the guard page
Date: Sun, 29 Nov 2026 11:35:42 +0100

After an out-of-bounds report, freeing the reported object can deadlock on
its own meta->lock with interrupts disabled, or trigger a false
out-of-bounds report on a neighbouring object.

With kfence.fault=oops, this can happen more reliably, without races.

kfence_guarded_free() zeroes the guard page that meta->unprotected_page
points at while holding meta->lock, assuming that the page is unprotected.
However, the page might still be protected:

 - kfence_handle_page_fault() calls kfence_unprotect() only after
   dropping the lock, so a concurrent free is possible.

 - With kfence.fault=oops, kfence_handle_fault() calls BUG(), so we
   never get to kfence_unprotect().

 - If both neighbours of a guard page recorded it, freeing the first one
   protects it again.

The store then faults, and kfence_handle_page_fault() either tries to take
the meta->lock we are holding, or reports a bogus out-of-bounds access on
the other neighbour.

Let's fix it by zeroing the page with copy_to_kernel_nofault(), so that a
store to a protected page simply fails.  All architectures that support
KFENCE try exception fixups before they call kfence_handle_page_fault().

Skipping the zeroing is fine: either the other neighbour zeroed the page
before protecting it, or it was never unprotected.

[david@kernel.org: adjust comment and description]
Link: https://patch.msgid.link/20261129-kfence_guard_zero-v2-1-d99b004b1671@kernel.org
Fixes: 94868a1e127b ("kfence: zero guard page after out-of-bounds access")
Fixes: da735962d05c ("kfence: add kfence.fault parameter")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>

 mm/kfence/core.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/mm/kfence/core.c~kfence-use-a-nofault-store-to-zero-the-guard-page
+++ a/mm/kfence/core.c
@@ -33,6 +33,7 @@
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
+#include <linux/uaccess.h>
 
 #include <asm/kfence.h>
 
@@ -553,7 +554,13 @@ static void kfence_guarded_free(void *ad
 
 	/* Restore page protection if there was an OOB access. */
 	if (meta->unprotected_page) {
-		memzero_explicit((void *)ALIGN_DOWN(meta->unprotected_page, PAGE_SIZE), PAGE_SIZE);
+		/*
+		 * The fault handler may not have unprotected the page, or
+		 * freeing a neighbouring object may have re-protected it. Don't
+		 * fault, otherwise we can deadlock on meta->lock.
+		 */
+		copy_to_kernel_nofault((void *)ALIGN_DOWN(meta->unprotected_page, PAGE_SIZE),
+				       page_address(ZERO_PAGE(0)), PAGE_SIZE);
 		kfence_protect(meta->unprotected_page);
 		meta->unprotected_page = 0;
 	}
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

