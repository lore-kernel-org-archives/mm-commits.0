Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157946;
	b=w19cqfUu9FQbvFEgczwqpbKINiSAj5t+V+cfyCPKM/LqtG8+mlr8oM7VRrNx1Vy3EJn5
	 BTQyC52+8thcd8OiDYVRGjAc+4CnG7a1hIcI0kVPtRhvRVsvPwurZuM55PjLzocvBBFcb
	 EBmLUDKUBnRjPl3zEji0rsOIlfHZIfzOPJJ1WuMf1G4DiY4z1pG5Rukt9hpW25yuA+8Vq
	 Gf31oahMFv3cM/hJ/0Hu2wpSV/huN2J32OKHbW4W6iPqH5bmKykRMYYODoxn+ed+Y38rc
	 WaxouoVH9pGn12Rsj322ZE506L1lgFY6KcaIMlQBGXRQa2sY9JFmJ/FndOiIB1xsiLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157946;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BbsgIFeaYEyaffG4x4FzNQPF2Wg6LOKkm5HRQOYTfXU=;
	b=WdkOXYC9qtNgZT1J9MSz5i8QnRWuDoImIzGpA1Ya9RVPNpWDG/XP6m+YRqBpvyFIruMP
	 ljC7aqzdxm1v49qCnz6oZ7VRRdn7NC1XkwB+PeuKaNKyzHM9T2tbY9Mm1moR2oyQbsYKt
	 4rScIfbjPi0Eye/M40QDFSweAmrgiNOJGGsRbykXbyyFstWDMr9hn8QFgQA9VhALe0F02
	 zZS/arm5zik1G/5yumZSANVz97R94S5ZkGsBYU55jUBREaqnIl1n5Wr5lWVyI+Q7mkkY5
	 7k/jQOqDg3nOVUWF7ffN3lyQisjC4cPaRewJlVtty5OnM+98SqpXLgUjS/3SN3r8cSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fcTm2YEV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49367606A31A
	for <mm-commits@vger.kernel.org>; Tue,  1 Dec 2026 20:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fcTm2YEV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBAE81F00899;
	Tue,  1 Dec 2026 20:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796157945;
	bh=BbsgIFeaYEyaffG4x4FzNQPF2Wg6LOKkm5HRQOYTfXU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fcTm2YEVEBM4LLBx0+r5Z0Q8JGTwVlQXZvWJcGvX6LnVPeWGI/DXYXKctDaKq246U
	 d2NLOVguoac/8ZlhKcttyA43SFmeFgqmii2NnZ9d5OqGS94xZHna5FILpfcVXADYZI
	 ZrEKFIJG/a5Bx4W6KJCA6QszIy/FYC8Qma3ZJsbY=
Date: Tue, 01 Dec 2026 12:45:45 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-7-senozhatsky@chromium.org>
References: <20261201090703.1040645-7-senozhatsky@chromium.org>
Subject: + zram-respect-80-cols-limit-in-zram_meta_alloc.patch added to mm-new branch
Message-Id: <20261201204545.BBAE81F00899@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: zram: respect 80-cols limit in zram_meta_alloc()
has been added to the -mm mm-new branch.  Its filename is
     zram-respect-80-cols-limit-in-zram_meta_alloc.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/zram-respect-80-cols-limit-in-zram_meta_alloc.patch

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
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: respect 80-cols limit in zram_meta_alloc()
Date: Tue, 01 Dec 2026 18:06:39 +0900

Make lockdep_init_map() call follow the 80-cols limit.

Link: https://patch.msgid.link/20261201090703.1040645-7-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zram_drv.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/block/zram/zram_drv.c~zram-respect-80-cols-limit-in-zram_meta_alloc
+++ a/drivers/block/zram/zram_drv.c
@@ -2075,7 +2075,8 @@ static bool zram_meta_alloc(struct zram
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
 
 	lockdep_register_key(&zram->table_lock_key);
-	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock", &zram->table_lock_key, 0);
+	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock",
+			 &zram->table_lock_key, 0);
 
 	return true;
 }
_

Patches currently in -mm which might be from senozhatsky@chromium.org are

zram-prefix-backends-printk-s.patch
zram-remove-debugfs-entry-on-init-failure.patch
zram-reset-writeback-state-in-zram_reset_device.patch
zram-move-mark_slot_accessed-under-existing-slot-lock-sections.patch
zram-remove-stale-warn_on-from-zram_read_page.patch
zram-zstd-do-not-allocate-empty-c-d-dictionaries.patch
zram-lz4hc-pre-initialize-dictionary-stream-in-setup_params.patch
zram-lz4-use-lz4_decompress_safe_usingdict.patch
zram-lz4hc-use-lz4_decompress_safe_usingdict.patch
zram-zstd-do-not-use-kvzalloc-for-zstd-allocations.patch
zram-split-zcomp-into-separate-r-w-streams.patch
zram-introduce-shared-decompression-streams.patch
zram-allocate-bounce-buffer-for-spanning-objects.patch
zram-borrow-idle-decompression-streams-in-exclusive-mode.patch
zram-use-a-singleton-compression-context-for-recompression.patch
zram-drop-stale-comment-in-write_incompressible_page.patch
zram-drop-get_slot_handle-and-set_slot_handle.patch
zsmalloc-return-handle-from-obj_allocated.patch
zsmalloc-switch-handle-type-to-struct-zs_handle.patch
zram-check-mem_limit-before-allocating-zsmalloc-object.patch
zram-allocate-zsmalloc-object-under-slot-lock.patch
zswap-do-not-free-the-entry-if-its-pool-is-null.patch
zsmalloc-encode-1-based-obj_idx-so-valid-obj-is-never-0.patch
zsmalloc-embed-struct-zs_handle-into-zram-and-zswap-entries.patch
zsmalloc-fold-zs_obj_write-into-zs_store.patch
zsmalloc-populate-new-zspage-outside-class-lock-in-zs_store.patch
zram-fix-quadratic-writeback-bitmap-search.patch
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

