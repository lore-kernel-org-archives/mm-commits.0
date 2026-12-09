Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795154;
	b=r3bhUAH7MccePjM9UghdErFzdbKtsNbkz01H621QXwBHKa4Mqtg2jsSGa4ec032NmYVm
	 qMxxyIr+DyKmuUvsKqfMSYaxz7Am91qYks4CUccke/07wZ+2ouN0n4X/VKZoEDfyuY3ww
	 rqOD/L4PydaY0dnuf/XWsVpXgWJ5I0uWFbOdb5gCnn9cEsOsJNP+Ur1vUnqNkVsHTFhB5
	 d4rpF33vTm6rQqP7bIQE/rO7yrjVCs5gAgEjJv1D18zVNMqKyguAsHp7KHl2E5wsdJagz
	 mMClypDF4YoAF2YD/9KGEkUUpsw0mkyd+6UFYgLfNQzBMSszU5Wo0qsepnK5bUg5P5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795154;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aayzOW+2NhQUCOCQD/NmMemjsPQu47Q/nIo6U4jMk2k=;
	b=ldZitlV5pNJf8e6wLSDoO1q/8HsgwW+6jYwqOCxWx4+uE7cnMALqSDVXMDCohaIr/9er
	 E9XAO0LelzHCQ++S/5xFIIBx47/ezEZ5WBYj1+UM5o6/BFLtc3hzpRMlJ8/QgGNrPz25i
	 tEOdUilXhM/SLr7mU1KMOZNCZ7tvfQ7tXldmmNjqy4ErjA+hgTrYO1dY809WM4/IRxvHb
	 UwsfrAq8UKRFsRKS/PbebNs3Tb0aNavgpt2y26GZmxqwEIsp9z+ZovSkJ0UEvxzHPJp8J
	 r9vSWxiIaDdlcCAAXAYXpf32dRzRcVnnmsj3btDNPp0KDEDb5IJvdCD73igCJxUU4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BnCwHorF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1F6606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BnCwHorF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 174651F00936;
	Wed,  9 Dec 2026 05:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795154;
	bh=aayzOW+2NhQUCOCQD/NmMemjsPQu47Q/nIo6U4jMk2k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BnCwHorF8xWojp0yhKWcwApz1Gk4ewI52O3wgHxbf9zBfsFotyLKhJJybPb/JWVyE
	 3qtGOMtqZAkbwS9hO8T/8y3uen2h0Va1+f95OtRvHOse2ZTFDz8qBev8IGX3R7KqpN
	 dJbNjesvjA3iCwBUYTG7/JXMqDJungyk9Em0kSgY=
Date: Tue, 08 Dec 2026 21:45:53 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,richardycc@google.com,
	nphamcs@gmail.com,minchan@kernel.org,hannes@cmpxchg.org,bgeffon@google.com,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111064707.2568433-9-senozhatsky@chromium.org>
References: <20261111064707.2568433-9-senozhatsky@chromium.org>
Subject: [merged mm-stable] zsmalloc-encode-1-based-obj_idx-so-valid-obj-is-never-0.patch removed from -mm tree
Message-Id: <20261209054554.174651F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zsmalloc: encode 1-based obj_idx so valid obj is never 0
has been removed from the -mm tree.  Its filename was
     zsmalloc-encode-1-based-obj_idx-so-valid-obj-is-never-0.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zsmalloc: encode 1-based obj_idx so valid obj is never 0
Date: Wed, 11 Nov 2026 15:46:31 +0900

The next patch embeds struct zs_handle into zram and zswap entries, and a
handle is considered allocated when its obj is not 0.  But obj can be 0:
object 0 of a zspage whose first page is PFN 0 encodes to 0, and some
platforms do give PFN 0 to the page allocator.

Store obj_idx + 1 in obj, so that a valid obj is never 0, and adjust
ZS_MIN_ALLOC_SIZE so that the largest index still fits.  Unlike a separate
tag bit, this doesn't take any bits from obj.  zsmalloc did the same
before handles moved to handle_cachep, see commit 67296874eb1c ("staging:
zsmalloc: Ensure handle is never 0 on success").

Link: https://patch.msgid.link/20261111064707.2568433-9-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 mm/zsmalloc.c |   19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

--- a/mm/zsmalloc.c~zsmalloc-encode-1-based-obj_idx-so-valid-obj-is-never-0
+++ a/mm/zsmalloc.c
@@ -61,7 +61,8 @@
  * Object location (<PFN>, <obj_idx>) is encoded as
  * a single (unsigned long) handle value.
  *
- * Note that object index <obj_idx> starts from 0.
+ * Note that object index <obj_idx> starts from 0, and is encoded as
+ * <obj_idx> + 1 so that a valid encoded obj value is never 0.
  *
  * This is made more complicated by various memory models and PAE.
  */
@@ -169,9 +170,6 @@
 static_assert(ZS_OBJ_IDX_BITS >= ZS_PAGES_PER_ZSPAGE_BITS,
 	      "zsmalloc: ZS_MIN_ALLOC_SIZE would exceed ZS_MAX_ALLOC_SIZE");
 
-/* ZS_MIN_ALLOC_SIZE must be multiple of ZS_ALIGN */
-#define ZS_MIN_ALLOC_SIZE \
-	MAX(32, (ZS_MAX_PAGES_PER_ZSPAGE << PAGE_SHIFT >> ZS_OBJ_IDX_BITS))
 /* each chunk includes extra space to keep handle */
 #define ZS_MAX_ALLOC_SIZE	PAGE_SIZE
 
@@ -189,6 +187,11 @@ static_assert(ZS_OBJ_IDX_BITS >= ZS_PAGE
  *  (reason above)
  */
 #define ZS_SIZE_CLASS_DELTA	(PAGE_SIZE >> CLASS_BITS)
+#define _ZS_MIN_ALLOC_RAW \
+	DIV_ROUND_UP(ZS_MAX_PAGES_PER_ZSPAGE << PAGE_SHIFT, ZS_OBJ_IDX_MASK)
+#define ZS_MIN_ALLOC_SIZE \
+	MIN(ZS_MAX_ALLOC_SIZE, \
+	    MAX(32UL, ALIGN(_ZS_MIN_ALLOC_RAW, ZS_ALIGN)))
 #define ZS_SIZE_CLASSES	(DIV_ROUND_UP(ZS_MAX_ALLOC_SIZE - ZS_MIN_ALLOC_SIZE, \
 				      ZS_SIZE_CLASS_DELTA) + 1)
 
@@ -794,8 +797,10 @@ static struct zpdesc *get_next_zpdesc(st
 static void obj_to_location(unsigned long obj, struct zpdesc **zpdesc,
 				unsigned int *obj_idx)
 {
+	VM_WARN_ON_ONCE(!(obj & ZS_OBJ_IDX_MASK));
+
 	*zpdesc = pfn_zpdesc(obj >> ZS_OBJ_PFN_SHIFT);
-	*obj_idx = (obj & ZS_OBJ_IDX_MASK);
+	*obj_idx = (obj & ZS_OBJ_IDX_MASK) - 1;
 }
 
 static void obj_to_zpdesc(unsigned long obj, struct zpdesc **zpdesc)
@@ -814,9 +819,11 @@ static unsigned long location_to_obj(str
 {
 	unsigned long obj;
 
+	VM_WARN_ON_ONCE(obj_idx + 1 > ZS_OBJ_IDX_MASK);
+
 	obj  = zpdesc_pfn(zpdesc) << ZS_OBJ_PFN_SHIFT;
 	obj |= (unsigned long)(class_idx & ZS_OBJ_CLASS_MASK) << ZS_OBJ_IDX_BITS;
-	obj |= obj_idx & ZS_OBJ_IDX_MASK;
+	obj |= (obj_idx + 1) & ZS_OBJ_IDX_MASK;
 
 	return obj;
 }
_

Patches currently in -mm which might be from senozhatsky@chromium.org are

zsmalloc-free-a-zspages-pages-in-one-batch.patch
zram-keep-the-hot-statistics-per-cpu.patch
zram-do-not-modify-cont-sysfs-store-buffers.patch
zram-avoid-rollback-uaf-in-zcomp_cpu_up_prepare.patch
zram-publish-streams-under-lock-in-zcomp_cpu_up_prepare.patch
zram-allocate-comp-only-if-it-is-supported.patch
zram-validate-level-before-allocation-in-zstd_setup_params.patch
zram-defer-wb_ctl-allocation-in-writeback_store.patch
zram-remove-out-label-in-recompress_store.patch
zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch
zram-respect-80-cols-limit-in-zram_meta_alloc.patch
zram-rename-mark_idle-to-mark_slots_idle.patch
zsmalloc-fix-spdx-license-identifier.patch
zram-use-spdx-license-identifier.patch
maintainers-add-mm-and-block-lists-to-zram-entry.patch

