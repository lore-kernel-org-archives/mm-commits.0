Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795148;
	b=AzA6LhJkrx0lnioRsU/Jn2uLXMXLEBkYixFe/iAuGg4ERcO5ZiKjKauJPYFwA6vRlzMG
	 63wwRaeKByyfl4nPZWo8Mh4Vfb+GTwUeIMRZOf4Amma9NgYuxWXJ0e5DjKHcX+aZy/51C
	 z9GHHdxLeIqXNfZN3cKFDuNaXjXefn2OwitlIW1EA6bvFnFGaq6Cg+y9cZk5yvsqfXy+2
	 VSywYP8yOseYvUP5eM/61ZGO7DCyy7js8A4DUgoTdRdeI0BJz+pRWq9Nkl0rKaxpejd2x
	 LkUGJjFsyUesg38EaxC0Hn1xztGj5Y/jnHXKti4m1Tuso2gt4x/h5w3gLUuAU/hQsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795148;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=d7tYOop/3VYuhZDwECiNwlC2oZ6/8rkzxk++lq2CnKs=;
	b=SOkfcgtJ032SmuLSFcbILS1Hb7T7uGiJHpthGzQw5ynIauEtI3AWTEhEZux2mVBzUxmy
	 GmrkutWmeBozmOL2ZAnBQNzJmuiipKdIq08IRntZ3rimPot5hPbeO6ojK/JXTa7LBquR0
	 C4CP3vRo3Co8H2S/sow7gHZpwEwWSIwzkA3mXvhvpUxXMpCJKnXor5h8CirLsFbqojEVE
	 YX+iWeaBvh/4cytZ1H0aneIscLeo1h58DxZdigj90129L4y18LuLyoCREX3EfbbIOjcjV
	 tavW7gTIVJUz9Uk7x6vc9U9M45ySdI3qlhRUULsXbvA5aE759esk0sXhNZUMioFTynA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1JIRHE2D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C8A606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1JIRHE2D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 152C11F0092B;
	Wed,  9 Dec 2026 05:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795148;
	bh=d7tYOop/3VYuhZDwECiNwlC2oZ6/8rkzxk++lq2CnKs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1JIRHE2DtbxDWa7fWQyNzjdp+ziTUhsIcV+FzxHCfoNOm1YZ4eR4L2DYdQbPfDq5O
	 3QuxA+Hk/ciSyuE6T2ABHS5921l7VONhy5BCMZuB5x+nD4j3ODThcamCTGJ8Z+gbhI
	 yOLaVQ9/F0D2EKl1ZvmbCqN4gVJ9mC37CX+SRXrQ=
Date: Tue, 08 Dec 2026 21:45:47 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,richardycc@google.com,
	nphamcs@gmail.com,minchan@kernel.org,hannes@cmpxchg.org,bgeffon@google.com,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111064707.2568433-4-senozhatsky@chromium.org>
References: <20261111064707.2568433-4-senozhatsky@chromium.org>
Subject: [merged mm-stable] zsmalloc-return-handle-from-obj_allocated.patch removed from -mm tree
Message-Id: <20261209054548.152C11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zsmalloc: return handle from obj_allocated()
has been removed from the -mm tree.  Its filename was
     zsmalloc-return-handle-from-obj_allocated.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zsmalloc: return handle from obj_allocated()
Date: Wed, 11 Nov 2026 15:46:26 +0900

Allocated handles are valid kernel addresses and never 0, so let
obj_allocated() return the handle directly (or 0 if unallocated) instead
of returning a bool.

No functional change.

Link: https://patch.msgid.link/20261111064707.2568433-4-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 mm/zsmalloc.c |   15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

--- a/mm/zsmalloc.c~zsmalloc-return-handle-from-obj_allocated
+++ a/mm/zsmalloc.c
@@ -822,8 +822,7 @@ static unsigned long handle_to_obj(unsig
 	return READ_ONCE(*(unsigned long *)handle);
 }
 
-static inline bool obj_allocated(struct zpdesc *zpdesc, void *obj,
-				 unsigned long *phandle)
+static inline unsigned long obj_allocated(struct zpdesc *zpdesc, void *obj)
 {
 	unsigned long handle;
 	struct zspage *zspage = get_zspage(zpdesc);
@@ -836,11 +835,10 @@ static inline bool obj_allocated(struct
 		handle = *(unsigned long *)obj;
 
 	if (!(handle & OBJ_ALLOCATED_TAG))
-		return false;
+		return 0;
 
 	/* Clear all tags before returning the handle */
-	*phandle = handle & ~OBJ_TAG_MASK;
-	return true;
+	return handle & ~OBJ_TAG_MASK;
 }
 
 static void reset_zpdesc(struct zpdesc *zpdesc)
@@ -1571,7 +1569,8 @@ static unsigned long find_alloced_obj(st
 	offset += class->size * index;
 
 	while (offset < PAGE_SIZE) {
-		if (obj_allocated(zpdesc, addr + offset, &handle))
+		handle = obj_allocated(zpdesc, addr + offset);
+		if (handle)
 			break;
 
 		offset += class->size;
@@ -1824,8 +1823,8 @@ static int zs_page_migrate(struct page *
 
 	for (addr = s_addr + offset; addr < s_addr + PAGE_SIZE;
 					addr += class->size) {
-		if (obj_allocated(zpdesc, addr, &handle)) {
-
+		handle = obj_allocated(zpdesc, addr);
+		if (handle) {
 			old_obj = handle_to_obj(handle);
 			obj_to_location(old_obj, &dummy, &obj_idx);
 			new_obj = location_to_obj(newzpdesc, obj_idx,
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

