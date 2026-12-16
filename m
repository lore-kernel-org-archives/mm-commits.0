Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381308;
	b=NgrbsMJfloFGai0rBFvtMuZY3e5aJmppbtu9MF/hJ+5jm9Ctnre4x7FQJFCPbKUXspmr
	 nl7hMxJxPqvbp60gpe8RmPdaM9MaUkoYAhteAntx+kNd5ylQOrWXdYfny42cNQ4oq17x9
	 RwDkOWNop3azdu5eawVrYu+GrtliP+T/yBWOgbmgPElfWE6SKayqHRHFHKO9tTPi0M9fs
	 k3KRts+jUjIYudXuBk/Udi/lZyJRj7W5O3+xvtIujwJv/Tzh9YNj+8REhDMClFywTn3x5
	 11j2Oe86ptmrzF85hjix4e7rBH8HZ0zYyr0TMkX/0UhgRv9wYKeQ/zUaAPCQXtacpmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381308;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7ZwDAGASeQ3mweKAWmilotxXPyZCKYgIps/Ffa8L/vc=;
	b=WqQBjrX74Os/ybxqUBX3BR/kIsBeuzmcEFfoElrAii1kdDEKfiklAuvYNROX+x2MosgA
	 QbvnPk3b5SnVmAgjANpaa/wEt5qchzK5EPGvP0KChCnkMEMmK28F8l+Fz8yaJ5Wdj3pTg
	 LKPwwTJV6EbGvgO9KvkvtKCywPWlgXNBCWi3QuR+dsR23pulCDYebFQe93G/AjLvZbhxP
	 jrZZZ7oe2mK+SsP6/WHYwlPF1Fj4PZovpAtyXqwaa3+KqK83lwANsZxp4M+KSVEjRP+os
	 t4efibyTWf04XLLCuDnWjloxlURALoN+2KtH15O4R1033AW92L6Y5zVjF7r9Q9PGhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ufMWWsjN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CC6606A31D;
	Wed, 16 Dec 2026 00:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ufMWWsjN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1C551F00936;
	Wed, 16 Dec 2026 00:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381307;
	bh=7ZwDAGASeQ3mweKAWmilotxXPyZCKYgIps/Ffa8L/vc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ufMWWsjN4t/SGpgP98ghlph76QY24I3c6YO3cwDLOHIQFVfc85EnFi2D3cEvO971O
	 kugmrndzdFkmVNZYcvDG6z3DFc8QHMDJmIvxQasnAcHe7zBaIWNB68cUaCKUjThPjC
	 mRgrTkSSNBasRha8l4oXJxHuwJWM50xsO4bdyHgg=
Date: Tue, 15 Dec 2026 16:35:07 -0800
To: mm-commits@vger.kernel.org,tongweilin@linux.alibaba.com,
	stable@vger.kernel.org,leitao@debian.org,david@kernel.org,
	catalin.marinas@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203152515.2270778-2-catalin.marinas@arm.com>
References: <20261203152515.2270778-2-catalin.marinas@arm.com>
Subject: [merged mm-stable] mm-kmemleak-take-kmemleak_lock-in-the-disable-time-object-cleanup.patch removed from -mm tree
Message-Id: <20261216003507.C1C551F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: kmemleak: take kmemleak_lock in the disable-time object cleanup
has been removed from the -mm tree.  Its filename was
     mm-kmemleak-take-kmemleak_lock-in-the-disable-time-object-cleanup.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Catalin Marinas <catalin.marinas@arm.com>
Subject: mm: kmemleak: take kmemleak_lock in the disable-time object cleanup
Date: Thu, 03 Dec 2026 15:25:12 +0000

Patch series "mm: kmemleak: fix the disable-time cleanup races".

When kmemleak is disabled at runtime, __kmemleak_do_cleanup() removes
the objects without kmemleak_lock. A "clear" written to debugfs can run
a second cleanup concurrently with cleanup_work's (reported by Weilin
[1]) and callbacks such as kmemleak_free() that passed their enabled
checks before the disable can still update the object tree and list
(reported by Sashiko [2]). Both corrupt the tree and list.

Patch 1 takes kmemleak_lock when removing each object in the cleanup,
covering both cases. Patch 2 skips the hex dump in the report once frees
are no longer tracked since the reported objects may have been freed.
Patch 3 annotates the lockless accesses to the enable flags for
completeness. I couldn't get KCSAN to trigger a warning.

Tested on arm64 under Qemu with KASAN. On v7.4-rc1, writing "off" and
then "clear" crashes reliably and patch 1 fixes it. The concurrent
callback race needed some delays inserted to trigger a KASAN
use-after-free in rb_erase() (also fixed by patch 1).

LLM help (Claude): race analysis, testing, code and commit log
checks/suggestions, identifying the hex dump problem fixed by patch 2.


This patch (of 3):

__kmemleak_do_cleanup() removes objects from object_list and the object
tree without kmemleak_lock, assuming nothing else changes them once
kmemleak is disabled. This is not the case:

- a "clear" written to the debugfs file before cleanup_work has cleared
  kmemleak_free_enabled runs the cleanup while frees are still tracked;

- a "clear" written while cleanup_work's own cleanup is still running
  starts a second, concurrent cleanup;

- when kmemleak disables itself, e.g. on an __alloc_object() failure, a
  kmemleak_free() or kmemleak_alloc() that passed its enabled check
  before the flag was cleared can still update the tree and list.

The concurrent updates corrupt the tree and list and lead to a
use-after-free in rb_erase().

Take kmemleak_lock when removing each object in the cleanup.

Link: https://lore.kernel.org/20261203152515.2270778-1-catalin.marinas@arm.com
Link: https://patch.msgid.link/20261203152515.2270778-2-catalin.marinas@arm.com
Link: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com [1]
Link: https://sashiko.dev/#/bug/linux-d5496447-37ff-43f3-81ed-e1a5616df463 [2]
Fixes: 2abd839aa7e6 ("kmemleak: Do not corrupt the object_list during clean-up")
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Weilin Tong <tongweilin@linux.alibaba.com>
Closes: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d5496447-37ff-43f3-81ed-e1a5616df463
Cc: Breno Leitao <leitao@debian.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/kmemleak.c |   22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

--- a/mm/kmemleak.c~mm-kmemleak-take-kmemleak_lock-in-the-disable-time-object-cleanup
+++ a/mm/kmemleak.c
@@ -620,7 +620,7 @@ static struct kmemleak_object *find_and_
 
 /*
  * Remove an object from its object tree and object_list. Must be called with
- * the kmemleak_lock held _if_ kmemleak is still enabled.
+ * the kmemleak_lock held.
  */
 static void __remove_object(struct kmemleak_object *object)
 {
@@ -2519,15 +2519,25 @@ static const struct file_operations kmem
 
 static void __kmemleak_do_cleanup(void)
 {
-	struct kmemleak_object *object, *tmp;
+	struct kmemleak_object *object;
+	unsigned long flags;
 	unsigned int cnt = 0;
 
 	/*
-	 * Kmemleak has already been disabled, no need for RCU list traversal
-	 * or kmemleak_lock held.
+	 * Callbacks that passed their enabled checks before kmemleak was
+	 * disabled may still be adding or removing objects.
 	 */
-	list_for_each_entry_safe(object, tmp, &object_list, object_list) {
-		__remove_object(object);
+	while (true) {
+		raw_spin_lock_irqsave(&kmemleak_lock, flags);
+		object = list_first_entry_or_null(&object_list,
+						  struct kmemleak_object,
+						  object_list);
+		if (object)
+			__remove_object(object);
+		raw_spin_unlock_irqrestore(&kmemleak_lock, flags);
+
+		if (!object)
+			break;
 		__delete_object(object);
 
 		/* Call cond_resched() once per 64 iterations to avoid soft lockup */
_

Patches currently in -mm which might be from catalin.marinas@arm.com are


