Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323260;
	b=jJ+Q6NlbyZ1RVrg3esX2Rsf7tJdTOUyJlNZVlb+HtXWfFGZyFOf8M7G2HhTWw3vjgRuX
	 eARjpi63+u7fh5yq/asH5fkr1jc8NGhURIXCu/O8WbW3eXXKAc9wtaoFMR/7RND8PWuiS
	 bDva5H8FKBWtl6rOgO157tszsbmpzp/TL9wwBGwf8wROhsz9U/PmuP3n4djbll/fBY86f
	 NGlr9X5AQVF5RqRZr82SjYDGNUaJ3IUQoX+OAgE2MBM8lsyaRTudHBItPw4af1/Rnifbk
	 /P00OeULjLc3VdydZC9dMR3Dhosl3jEaYYfbuwCf9Is6hAz0ONiGHUeem4d8axmskVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323260;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=A41XEuuOqz3XG2qD19PQTBrqLTuLX7Y3q2MasSr8XJA=;
	b=Kw8x+KnDPUy2OuZE6YvHcFm70oB47eXc7+TfppKWYgybwVTfqQRN6/SFsQfu/2maBGHB
	 e/rn7SLVMKM+50BfP4SXQ1jD4Yhc1Gn8xw3TLRVmwD3AMrqlHhHwtBuPik8YJuUmX7mum
	 LoBYRNADn1hkU6mWvabHS6W1g5YhmBfUay3fFb0+8WzJDQ2wReM9r2Ob6ciimqJcSczUe
	 Plvw6bM726VdP1oQ0vGhvnnxI7QgD/SJZLiZnE27K07u6I4xeBmRk0YUHFqnenjDJ5SJ/
	 0yTpzFQ+6tG5ZraTW4mljd6PUvUldYNGGaw0/I/lb2+t8KQ9ccdKme8yTiJWna752iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fTVSnjMM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1398606A32F
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 18:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fTVSnjMM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B1E1F000C1;
	Thu,  3 Dec 2026 18:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796323260;
	bh=A41XEuuOqz3XG2qD19PQTBrqLTuLX7Y3q2MasSr8XJA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fTVSnjMM1odGYa6SQqMutlqDZ9YDCAxcEqccqWOtbQjrS7UtWEVvIvc99Z522H96/
	 EiQokB0bGYz5ZXUm3UfhuamKU2oArTPg0rbzK4ov9dPJWQunb/nB3FNIAREn6Ena+S
	 ZOYCxvFF/6WmpkRsHYiGj5V28NTM2+7Ee+w+/p4k=
Date: Thu, 03 Dec 2026 10:40:59 -0800
To: mm-commits@vger.kernel.org,tongweilin@linux.alibaba.com,leitao@debian.org,
	david@kernel.org,catalin.marinas@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203152515.2270778-4-catalin.marinas@arm.com>
References: <20261203152515.2270778-4-catalin.marinas@arm.com>
Subject: + mm-kmemleak-annotate-the-lockless-accesses-to-the-enable-flags.patch added to mm-new branch
Message-Id: <20261203184100.51B1E1F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: kmemleak: annotate the lockless accesses to the enable flags
has been added to the -mm mm-new branch.  Its filename is
     mm-kmemleak-annotate-the-lockless-accesses-to-the-enable-flags.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-kmemleak-annotate-the-lockless-accesses-to-the-enable-flags.patch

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
From: Catalin Marinas <catalin.marinas@arm.com>
Subject: mm: kmemleak: annotate the lockless accesses to the enable flags
Date: Thu, 03 Dec 2026 15:25:14 +0000

kmemleak_enabled and kmemleak_free_enabled are read without a lock in
the kmemleak callbacks while kmemleak_disable() and
kmemleak_do_cleanup() clear them. Use READ_ONCE() and WRITE_ONCE() for
these accesses. No functional change.

Link: https://patch.msgid.link/20261203152515.2270778-4-catalin.marinas@arm.com
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>
Cc: Breno Leitao <leitao@debian.org>
Cc: David Hildenbrand <david@kernel.org>

 mm/kmemleak.c |   46 +++++++++++++++++++++++-----------------------
 1 file changed, 23 insertions(+), 23 deletions(-)

--- a/mm/kmemleak.c~mm-kmemleak-annotate-the-lockless-accesses-to-the-enable-flags
+++ a/mm/kmemleak.c
@@ -316,7 +316,7 @@ static void hex_dump_object(struct seq_f
 	 * Frees are no longer tracked, so the object may have been freed or
 	 * unmapped. The callers hold scan_mutex, under which the flag is cleared.
 	 */
-	if (!kmemleak_free_enabled)
+	if (!READ_ONCE(kmemleak_free_enabled))
 		return;
 
 	if (object->flags & OBJECT_PERCPU)
@@ -1122,7 +1122,7 @@ void __ref kmemleak_alloc(const void *pt
 {
 	pr_debug("%s(0x%px, %zu, %d)\n", __func__, ptr, size, min_count);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		create_object((unsigned long)ptr, size, min_count, gfp);
 }
 EXPORT_SYMBOL_GPL(kmemleak_alloc);
@@ -1141,7 +1141,7 @@ void __ref kmemleak_alloc_percpu(const v
 {
 	pr_debug("%s(0x%px, %zu)\n", __func__, ptr, size);
 
-	if (kmemleak_enabled && ptr && !IS_ERR_PCPU(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR_PCPU(ptr))
 		create_object_percpu((__force unsigned long)ptr, size, 1, gfp);
 }
 EXPORT_SYMBOL_GPL(kmemleak_alloc_percpu);
@@ -1163,7 +1163,7 @@ void __ref kmemleak_vmalloc(const struct
 	 * A min_count = 2 is needed because vm_struct contains a reference to
 	 * the virtual address of the vmalloc'ed block.
 	 */
-	if (kmemleak_enabled) {
+	if (READ_ONCE(kmemleak_enabled)) {
 		create_object((unsigned long)area->addr, size, 2, gfp);
 		object_set_excess_ref((unsigned long)area,
 				      (unsigned long)area->addr);
@@ -1182,7 +1182,7 @@ void __ref kmemleak_free(const void *ptr
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_free_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_free_enabled) && ptr && !IS_ERR(ptr))
 		delete_object_full((unsigned long)ptr, 0);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free);
@@ -1200,7 +1200,7 @@ void __ref kmemleak_free_part(const void
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		delete_object_part((unsigned long)ptr, size, 0);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free_part);
@@ -1216,7 +1216,7 @@ void __ref kmemleak_free_percpu(const vo
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_free_enabled && ptr && !IS_ERR_PCPU(ptr))
+	if (READ_ONCE(kmemleak_free_enabled) && ptr && !IS_ERR_PCPU(ptr))
 		delete_object_full((__force unsigned long)ptr, OBJECT_PERCPU);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free_percpu);
@@ -1236,7 +1236,7 @@ void __ref kmemleak_update_trace(const v
 
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (!kmemleak_enabled || IS_ERR_OR_NULL(ptr))
+	if (!READ_ONCE(kmemleak_enabled) || IS_ERR_OR_NULL(ptr))
 		return;
 
 	object = find_and_get_object((unsigned long)ptr, 1);
@@ -1268,7 +1268,7 @@ void __ref kmemleak_not_leak(const void
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		make_gray_object((unsigned long)ptr);
 }
 EXPORT_SYMBOL(kmemleak_not_leak);
@@ -1285,7 +1285,7 @@ void __ref kmemleak_transient_leak(const
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		reset_checksum((unsigned long)ptr);
 }
 EXPORT_SYMBOL(kmemleak_transient_leak);
@@ -1299,7 +1299,7 @@ void __ref kmemleak_ignore_percpu(const
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR_PCPU(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR_PCPU(ptr))
 		make_black_object((unsigned long)ptr, OBJECT_PERCPU);
 }
 EXPORT_SYMBOL_GPL(kmemleak_ignore_percpu);
@@ -1317,7 +1317,7 @@ void __ref kmemleak_ignore(const void *p
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		make_black_object((unsigned long)ptr, 0);
 }
 EXPORT_SYMBOL(kmemleak_ignore);
@@ -1337,7 +1337,7 @@ void __ref kmemleak_scan_area(const void
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && size && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && size && !IS_ERR(ptr))
 		add_scan_area((unsigned long)ptr, size, gfp);
 }
 EXPORT_SYMBOL(kmemleak_scan_area);
@@ -1355,7 +1355,7 @@ void __ref kmemleak_no_scan(const void *
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		object_no_scan((unsigned long)ptr);
 }
 EXPORT_SYMBOL(kmemleak_no_scan);
@@ -1371,7 +1371,7 @@ void __ref kmemleak_alloc_phys(phys_addr
 {
 	pr_debug("%s(0x%px, %zu)\n", __func__, &phys, size);
 
-	if (kmemleak_enabled)
+	if (READ_ONCE(kmemleak_enabled))
 		/*
 		 * Create object with OBJECT_PHYS flag and
 		 * assume min_count 0.
@@ -1391,7 +1391,7 @@ void __ref kmemleak_free_part_phys(phys_
 {
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
-	if (kmemleak_enabled)
+	if (READ_ONCE(kmemleak_enabled))
 		delete_object_part((unsigned long)phys, size, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_free_part_phys);
@@ -1405,7 +1405,7 @@ void __ref kmemleak_ignore_phys(phys_add
 {
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
-	if (kmemleak_enabled)
+	if (READ_ONCE(kmemleak_enabled))
 		make_black_object((unsigned long)phys, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_ignore_phys);
@@ -1534,7 +1534,7 @@ static void pointer_update_refs(struct k
  */
 static int scan_should_stop(void)
 {
-	if (!kmemleak_enabled)
+	if (!READ_ONCE(kmemleak_enabled))
 		return 1;
 
 	/*
@@ -2459,14 +2459,14 @@ static ssize_t kmemleak_write(struct fil
 		return ret;
 
 	if (strncmp(buf, "clear", 5) == 0) {
-		if (kmemleak_enabled)
+		if (READ_ONCE(kmemleak_enabled))
 			kmemleak_clear();
 		else
 			__kmemleak_do_cleanup();
 		goto out;
 	}
 
-	if (!kmemleak_enabled) {
+	if (!READ_ONCE(kmemleak_enabled)) {
 		ret = -EPERM;
 		goto out;
 	}
@@ -2569,7 +2569,7 @@ static void kmemleak_do_cleanup(struct w
 	 * the memory accesses below is guaranteed by the kthread_stop()
 	 * function.
 	 */
-	kmemleak_free_enabled = 0;
+	WRITE_ONCE(kmemleak_free_enabled, 0);
 	mutex_unlock(&scan_mutex);
 
 	if (!kmemleak_found_leaks)
@@ -2591,13 +2591,13 @@ static void kmemleak_disable(void)
 		return;
 
 	/* stop any memory operation tracing */
-	kmemleak_enabled = 0;
+	WRITE_ONCE(kmemleak_enabled, 0);
 
 	/* check whether it is too early for a kernel thread */
 	if (kmemleak_late_initialized)
 		schedule_work(&cleanup_work);
 	else
-		kmemleak_free_enabled = 0;
+		WRITE_ONCE(kmemleak_free_enabled, 0);
 
 	pr_info("Kernel memory leak detector disabled\n");
 }
_

Patches currently in -mm which might be from catalin.marinas@arm.com are

mm-kmemleak-take-kmemleak_lock-in-the-disable-time-object-cleanup.patch
mm-kmemleak-do-not-hex-dump-objects-once-free-tracking-has-stopped.patch
mm-kmemleak-annotate-the-lockless-accesses-to-the-enable-flags.patch

