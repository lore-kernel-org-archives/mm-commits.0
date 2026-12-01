Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157936;
	b=zur053tCXktUx6R9VkYabWgX9XACK3dusixbKljwytCUAW9s8bwWzI6KTrEml0mDah1Y
	 9NEUtnPxfWKQBbOgy/+Ip1dZiJpnEel98LTHofDJq+RR5DgVAzmGnOs/byEPH7i3zqgyM
	 /7WwA2kswO1pRnChGjYn4o5wJ2b4r3OX1TLzpgPZkhXwhdh9/UZ3LSqn4kXLDSdb3UN+v
	 yhY25i8DU1QgOU77tUMwTML5ix3Qj8TtyxTIOIu0LifmBYcKL4z9/YEKRp2vW8TgBGjXt
	 Yy7Hhk4mwQn6AaywCb8fAkujdxHriGg6uS79ZgccDfYN0rUpozLGJGN1mxLuS28THxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157936;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3wUardmb+odn6LvV0NYaZmcETjZeq5n1K6TrAIREcig=;
	b=pB2MwzJfATxseq7I4iTMBxyQweCPWq5L7Kpab6QORL+mEqZrgCFWypk2qIntTcR+gaKz
	 8wGSOpZZF9XI7il0Rx3XEEqOxvL6GrEl89TC2dMOlNbx3Gzzg81gOVKcTJAkzWfkEneCM
	 FLDGArVprlhmsnTKP5eKN2GYQavI1E7wrb5zBXvBjTWZ8rSoy4GpwYcLizRFZOiPmVSaj
	 N4HR3UvxPsUuCcKVGBMKGxVxsGkNJaBgMsAIbd7+KKtCp/dRsScicvck+V1fVKd4kQo8F
	 JdG+dQlcOujoNG1qTb2GSV202e4GMVqhVZPE7nGWjsIa0XlgL9wSFCJGIIx++aGB3Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TDMQjgyb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CED7606A325
	for <mm-commits@vger.kernel.org>; Tue,  1 Dec 2026 20:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TDMQjgyb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3B381F00893;
	Tue,  1 Dec 2026 20:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796157935;
	bh=3wUardmb+odn6LvV0NYaZmcETjZeq5n1K6TrAIREcig=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TDMQjgybT9cjc0KXHTZfcqwz5/EOnTMmKS5vI54zN9g60fkIVAG9gmQIQaDrZQKIe
	 FZ/bA3OJ9kJEXNuchWGGxQKiFQI3PmFRKpsklAPXZGJBtvtQbrBYIXho6Q34wOXZKz
	 Jbcqs+tqeullUgfWDld2vj7Td429yIwALf+c301c=
Date: Tue, 01 Dec 2026 12:45:34 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-3-senozhatsky@chromium.org>
References: <20261201090703.1040645-3-senozhatsky@chromium.org>
Subject: + zram-validate-level-before-allocation-in-zstd_setup_params.patch added to mm-new branch
Message-Id: <20261201204534.E3B381F00893@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: zram: validate level before allocation in zstd_setup_params()
has been added to the -mm mm-new branch.  Its filename is
     zram-validate-level-before-allocation-in-zstd_setup_params.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/zram-validate-level-before-allocation-in-zstd_setup_params.patch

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
Subject: zram: validate level before allocation in zstd_setup_params()
Date: Tue, 01 Dec 2026 18:06:35 +0900

zstd_setup_params() currently allocates ->drv_data before checking
params->level.  Validate params->level before allocating zstd_params and
compute zstd_get_cparams() only when a dictionary is present, so that we
can drop the error label.

Link: https://patch.msgid.link/20261201090703.1040645-3-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/backend_zstd.c |   24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

--- a/drivers/block/zram/backend_zstd.c~zram-validate-level-before-allocation-in-zstd_setup_params
+++ a/drivers/block/zram/backend_zstd.c
@@ -60,47 +60,43 @@ static int zstd_setup_params(struct zcom
 	zstd_compression_parameters prm;
 	struct zstd_params *zp;
 
-	zp = kzalloc_obj(*zp);
-	if (!zp)
-		return -ENOMEM;
-
-	params->drv_data = zp;
 	if (params->level == ZCOMP_PARAM_NOT_SET) {
 		params->level = zstd_default_clevel();
 	} else if (params->level < zstd_min_clevel() ||
 		   params->level > zstd_max_clevel()) {
 		pr_err("invalid compression level %d\n", params->level);
-		goto error;
+		return -EINVAL;
 	}
 
+	zp = kzalloc_obj(*zp);
+	if (!zp)
+		return -ENOMEM;
+
+	params->drv_data = zp;
 	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
-			       params->dict_sz);
-
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
+	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
 						  prm,
 						  zp->custom_mem);
 	if (!zp->cdict)
-		goto error;
+		return -EINVAL;
 
 	zp->ddict = zstd_create_ddict_byreference(params->dict,
 						  params->dict_sz,
 						  zp->custom_mem);
 	if (!zp->ddict)
-		goto error;
+		return -EINVAL;
 
 	return 0;
-
-error:
-	return -EINVAL;
 }
 
 static void zstd_destroy_cctx(struct zcomp_ctx *ctx)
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

