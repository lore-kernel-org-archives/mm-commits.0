Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795151;
	b=l8SKa6FDCimwQbvQ5m95YPpkkQFccQyCNeDYv5j+EFcZ/ICXnqQQ2N1/zxAo6L4RSvNM
	 +0s8NQoSPFz7HY5RL8gAwi9vhFolBIQQYTkK+0M999qJCaMsi9VbDboSqGtOrjP+dTmZw
	 zZJE27NvW7SP2/e1p4DgXWU3yCRkB8llEQYrIvwp/owFb6GHTD/USncuRntmgQyAd46yx
	 L5Zoxg6aMXJfx5xjqdmX/XDgKuRucu3JwWaipO5quXkK4lGIl4G5oiSaVFjMs4+5/qGrN
	 lE2ZauoV9p/KXaxoJZXTj9Ue6LMyVvrGPMY6d6naIwxATpk51PyehZmlXbvkbQfh6bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795151;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5FAfl+zWMkux6KguR1toCkXZUIgCQNJKlqwue5apQUg=;
	b=G6TjMJ+Pv2R/US/mFI/UmtY1Tpk5FbM83Rm56RupFh0F6PIK64hGGfag3fmA7FXyJhuz
	 Q4T33GXW2awfaWHoUFLIZLifwbIIsL2paCq0zSpuP0Ghp5ujOwY5WJQmb/n5i01AIF99Q
	 d1mEdyZu/Jbe9x9vXj+Amc/3LpzVV4GD8JGlFrOqvVFlHCB/LVMP79kwmV+FcDS1ftauj
	 OM2f72049nLa65vQtC9w2m1RVQZOnfg/oVJ1xNsi+hYH+bHDK+Bx3eI7whrOO6q7tVpx7
	 bYfthzq+fpMlYBcXwGdCtpGck7wgXyppcbXQ886Olc2SKduXulgFXcWUVe5krnCx9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Jv/sr/QC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2AB606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Jv/sr/QC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7A401F0092B;
	Wed,  9 Dec 2026 05:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795151;
	bh=5FAfl+zWMkux6KguR1toCkXZUIgCQNJKlqwue5apQUg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Jv/sr/QC99sDsFva3cN+R2wes9UTPqS1+yG8CkjHobxYGN1VFXgblHfK5/0mvFDZi
	 hMJ+Z5JJyjOOVa+TmRn+LT3DGVX7rluvKY4aFLSB3YHHdM+yGUN5yPCkBs2WYTR5Nv
	 qE5JfcB635dFaB8ZhZcaFmRGHswVWcIGRvsleclA=
Date: Tue, 08 Dec 2026 21:45:51 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,richardycc@google.com,
	nphamcs@gmail.com,minchan@kernel.org,hannes@cmpxchg.org,bgeffon@google.com,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111064707.2568433-7-senozhatsky@chromium.org>
References: <20261111064707.2568433-7-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-allocate-zsmalloc-object-under-slot-lock.patch removed from -mm tree
Message-Id: <20261209054551.A7A401F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: allocate zsmalloc object under slot lock
has been removed from the -mm tree.  Its filename was
     zram-allocate-zsmalloc-object-under-slot-lock.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: allocate zsmalloc object under slot lock
Date: Wed, 11 Nov 2026 15:46:29 +0900

zram_write_page() and write_incompressible_page() allocate and write
zsmalloc object first and take slot lock only to free the old slot data
and set the new handle.  A subsequent patch makes zsmalloc store object
location directly in zram table entry, so we need to free the slot before
we allocate a new object for it.

Free the slot and allocate the object under slot lock.  recompress_slot()
already allocates objects under it, and GFP_NOIO reclaim cannot re-enter
zram write path.

mem_limit is checked before slot_free() (previous patch), so hitting the
limit keeps the old slot data.  zs_malloc() can still fail after
slot_free(), e.g.  when we write from reclaim (PF_MEMALLOC), which is
swap-out, so the old slot data (if any) is stale anyway, or when the
writer is an OOM victim that has no reserves left.  The slot is left empty
then, matching standard block write-failure semantics.

Link: https://patch.msgid.link/20261111064707.2568433-7-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zram_drv.c |   13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-allocate-zsmalloc-object-under-slot-lock
+++ a/drivers/block/zram/zram_drv.c
@@ -2250,11 +2250,15 @@ static int write_incompressible_page(str
 	struct zs_handle *handle;
 	void *src;
 
+	slot_lock(zram, index);
+	slot_free(zram, index);
 	handle = zs_malloc(zram->mem_pool, PAGE_SIZE,
 			   GFP_NOIO | __GFP_NOWARN |
 			   __GFP_HIGHMEM | __GFP_MOVABLE, page_to_nid(page));
-	if (IS_ERR(handle))
+	if (IS_ERR(handle)) {
+		slot_unlock(zram, index);
 		return PTR_ERR(handle);
+	}
 
 	update_used_max(zram);
 
@@ -2262,8 +2266,6 @@ static int write_incompressible_page(str
 	zs_obj_write(zram->mem_pool, handle, src, PAGE_SIZE);
 	kunmap_local(src);
 
-	slot_lock(zram, index);
-	slot_free(zram, index);
 	set_slot_flag(zram, index, ZRAM_HUGE);
 	zram->table[index].handle = handle;
 	set_slot_size(zram, index, PAGE_SIZE);
@@ -2315,11 +2317,14 @@ static int zram_write_page(struct zram *
 		return write_incompressible_page(zram, page, index);
 	}
 
+	slot_lock(zram, index);
+	slot_free(zram, index);
 	handle = zs_malloc(zram->mem_pool, comp_len,
 			   GFP_NOIO | __GFP_NOWARN |
 			   __GFP_HIGHMEM | __GFP_MOVABLE, page_to_nid(page));
 	if (IS_ERR(handle)) {
 		zcomp_cstrm_put(zstrm);
+		slot_unlock(zram, index);
 		return PTR_ERR(handle);
 	}
 
@@ -2328,8 +2333,6 @@ static int zram_write_page(struct zram *
 	zs_obj_write(zram->mem_pool, handle, zstrm->buffer, comp_len);
 	zcomp_cstrm_put(zstrm);
 
-	slot_lock(zram, index);
-	slot_free(zram, index);
 	zram->table[index].handle = handle;
 	set_slot_size(zram, index, comp_len);
 	mark_slot_accessed(zram, index);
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

