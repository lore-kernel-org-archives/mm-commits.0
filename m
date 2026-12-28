Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438824;
	b=RLp3LxUullh+aRGMds6BW+TEe7evzrP04o0Bqe4f5xuQoATOFXdX86XGOTApOtxBYQXz
	 afebSYFOxyfzyM7vGV8/XdhUL06M5IhmJAJhrvpV90fuRLU/XNomT4RU3Yvllqy2b3u/7
	 fZ8hAcC5WcrLarLRt+vpcf66iCv6mnrCfAKbShzai1cPmUmRSmR+nJadoUAs8b5MnERVp
	 gWOzOJ/Y+Y+xO/46C66C5O+LHye6mzXxkaiWIMive8N3drSpWDxHUYQt/9vOLRacnMSqQ
	 8kixynDGVDx9V8bjZwtlnh8BlVZxrivHBJm5cTG07aEEFxrLx7xFvvDD9aXiCRzUkwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438824;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Q79ZHHu6Cq+22p21AnE8eH2qMEsQAlI8uzArwkKPir0=;
	b=M6wDVK5n7lzssm/UWrJESjVZZ3fYyW1FnpUMo7gX1fnO2WOnlNyX4ucb+TXe9BIVcl2E
	 KnUa9HJS9aelt2NaaW7ISwZqbVAh6uVXudmT5/12cVXJSPAF82/lUVFCrcLgkVGz/aF4t
	 QhlQJPOzkVVyaATfeAUMYIYa94zptqzHXj2fioV+nHuGKdaZmBfyaTqLXzTpJ2g/J/3gI
	 W7cbpX36+NlX/Hdtcyvm4H3KurCHSPK7VYLG4R65VmAEiZLUrUoU8JJePJNI0bHatoP0r
	 Ip/je+hS2uRPsXfAxD4gvDuMNSKFLKL4vhQe11jnU8chDsEwezQHQXIvrhpEU+LBqmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0EPgHwSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BD8606A31F
	for <mm-commits@vger.kernel.org>; Mon, 28 Dec 2026 06:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0EPgHwSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213C11F000DA;
	Mon, 28 Dec 2026 06:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798438824;
	bh=Q79ZHHu6Cq+22p21AnE8eH2qMEsQAlI8uzArwkKPir0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0EPgHwSMiphBrvIJi69SOTSYiejno3OZIv06sgI/EfUQqW7iCVRPY/X+OeUWqZe4D
	 uL926F6Mle/zu1vHR1I1TTXaL4+Frt3DBVMmZqflm887z/HTEq4d2sMbERznwv/Kja
	 U6McYqg9zlf9PxdMQYoxUQct59qLXNZ92P4DSzLY=
Date: Sun, 27 Dec 2026 22:20:23 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,malhyuk97@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212150802.177832-1-malhyuk97@gmail.com>
References: <20261212150802.177832-1-malhyuk97@gmail.com>
Subject: + radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed.patch added to mm-new branch
Message-Id: <20261228062024.213C11F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: radix tree test suite: check that XArray nodes are unlinked before they are freed
has been added to the -mm mm-new branch.  Its filename is
     radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
Subject: radix tree test suite: check that XArray nodes are unlinked before they are freed
Date: Sun, 13 Dec 2026 17:36:23 -0800

Check that xas_delete_node() removes a node from its parent's slot, or
from xa_head, before it passes the node to call_rcu().  Otherwise an RCU
walker which starts after the grace period has begun can still reach the
node and use it after it has been freed.

The check is in the userspace build only: xarray-shared.c wraps the
call_rcu() in lib/xarray.c and counts nodes which are still reachable from
the array under test when they are queued.  Erasing the only entry of a
two-level array frees a leaf node and then the root node.

This test fails until "xarray: clear the parent slot before freeing the
node" is applied: both nodes are still linked when they are queued.

Link: https://lore.kernel.org/20261212150802.177832-1-malhyuk97@gmail.com
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
Tested with tools/testing/radix-tree's xarray program: without the fix
check_free_unlinked() sees two linked frees and fails, with only the
leaf or only the root half of the fix it sees one, and with the fix it
sees none and the whole suite passes.

 tools/testing/radix-tree/xarray.c    |   17 ++++++++++++++++
 tools/testing/shared/xarray-shared.c |   26 +++++++++++++++++++++++++
 tools/testing/shared/xarray-shared.h |    4 +++
 3 files changed, 47 insertions(+)

--- a/tools/testing/radix-tree/xarray.c~radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed
+++ a/tools/testing/radix-tree/xarray.c
@@ -10,8 +10,25 @@
 #undef XA_DEBUG
 #include "../../../lib/test_xarray.c"
 
+/*
+ * Erasing the only entry frees a leaf node and then the root node; both
+ * must be unlinked before they are freed.
+ */
+static void check_free_unlinked(void)
+{
+	DEFINE_XARRAY(xa);
+
+	xa_store(&xa, XA_CHUNK_SIZE, xa_mk_value(0), GFP_KERNEL);
+	xa_linked_frees = 0;
+	xa_check_unlinked = &xa;
+	xa_erase(&xa, XA_CHUNK_SIZE);
+	xa_check_unlinked = NULL;
+	XA_BUG_ON(&xa, xa_linked_frees);
+}
+
 void xarray_tests(void)
 {
+	check_free_unlinked();
 	xarray_checks();
 	xarray_exit();
 }
--- a/tools/testing/shared/xarray-shared.c~radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed
+++ a/tools/testing/shared/xarray-shared.c
@@ -1,5 +1,31 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
 #include "xarray-shared.h"
+#include <linux/radix-tree.h>
+
+struct xarray *xa_check_unlinked;
+unsigned int xa_linked_frees;
+
+/*
+ * An RCU walker which starts after the grace period has begun can still
+ * find a node which is reachable from xa_head, so count those.
+ */
+static void xa_check_call_rcu(struct rcu_head *head,
+		void (*func)(struct rcu_head *head))
+{
+	struct xa_node *node = container_of(head, struct xa_node, rcu_head);
+	struct xa_node *parent;
+
+	while (xa_check_unlinked && (parent = node->parent) &&
+	       parent->slots[node->offset] == xa_mk_node(node))
+		node = parent;
+	if (xa_check_unlinked && !node->parent &&
+	    xa_check_unlinked->xa_head == xa_mk_node(node))
+		xa_linked_frees++;
+	trace_call_rcu(head, func);
+}
+
+#undef call_rcu
+#define call_rcu(x, y) xa_check_call_rcu(x, y)
 
 #include "../../../lib/xarray.c"
--- a/tools/testing/shared/xarray-shared.h~radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed
+++ a/tools/testing/shared/xarray-shared.h
@@ -5,4 +5,8 @@
 #define XA_DEBUG
 #include "shared.h"
 
+struct xarray;
+extern struct xarray *xa_check_unlinked;
+extern unsigned int xa_linked_frees;
+
 #endif /* __XARRAY_SHARED_H__ */
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed.patch
mm-kasan-dont-ignore-allocation-failures-when-adding-the-zero-shadow.patch
mm-huge_memory-dont-try-order-1-splits-of-anonymous-folios-from-debugfs.patch
mm-huge_memory-dont-try-unsupported-splits-of-swap-cache-folios-from-debugfs.patch
mm-ksm-keep-a-full-migrated-ksm-folios-rmap_items-on-its-stable-node.patch
mm-ksm-keep-a-migrated-ksm-folios-rmap_items-when-the-chain-allocation-fails.patch
lib-test_hmm-dont-call-memremap_pages-under-mmap_lock.patch
lib-test_hmm-take-migration_lock-when-evicting-device-pages-on-close.patch
lib-test_hmm-fix-null-dereference-when-a-thp-migration-runs-out-of-device-pages.patch
selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix.patch
selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2.patch
ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
loongarch-avoid-elf32-relocation-overflow-in-debug-builds.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

