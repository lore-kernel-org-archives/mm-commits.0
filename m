Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157944;
	b=Pdlt7s3tRwZgifxEmrz2BEwGa9CB2Cs7rjMWxqACH6NM3995OiFEOaP3/jzqSv4k2mhF
	 09LDg6JOzPUTt2AlyefB1eGc+IEabf46Xj1HOXo49eWSPSkMplQ2DDSGi5/FbflMGeaZm
	 1eStb1gFbQqvHwq81Z4pTL7Elx/PFe2cP7OeOsv2ncsTnIiPVWKTnnyZZw4EufbBebiOh
	 +K3pmo92yyHZa5+/6iOnhaDprNU7J5xV7VG5chu2wzsiBDlDIy03un3zCPe5Ob2OdsZTN
	 Wk2ylMxxTjfwczAxAxolfkzu7gOVEtAlfLqXfSzRSAvPHabFmHB6RJAZSf3GjV1iN/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157944;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mHqHVm8o7PDGaAK5bDOcbXiKXI43aaiAUDGJeKurlwQ=;
	b=Q6vJlOBNzYx0+F54dO5GvI+bGfWyZwSneCmp19236HlymwYGpvIefuRL4lDVuc47LsPT
	 LJKZ+LZhBlZo7K6lQOW1Dnc4svov8XxhcnjVnTMh8zKmdYFnWichzf0Z7Be8UPaftgo8m
	 PLaS3iNinx34FdEkPyMR+8TNWhxHXKpQTziQi7574qsaafnhjhFDhO+xxCpLUD7wKQTuf
	 Vtin1FF1SILmzlu2Bk7/jg8HyfOHeJudCc56PDrUiUhLsUtAfK3wL6OLj1Np8rcE6MCFl
	 4liIO2tiv7+fj+PCLfrP3EWmKfQHBgUZimZ6lgeLj89vstrflo1SlIUdpDw7VmeJ+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OwC7L7ap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B41606A31A
	for <mm-commits@vger.kernel.org>; Tue,  1 Dec 2026 20:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OwC7L7ap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 048411F000C1;
	Tue,  1 Dec 2026 20:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796157943;
	bh=mHqHVm8o7PDGaAK5bDOcbXiKXI43aaiAUDGJeKurlwQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OwC7L7apq0e8ySSagk7tuPqSKV5/Rkkr11c04a8PzzR/4gbm2e/rhWnpOlkNzt5ym
	 0ki2ynRxBklyWe0TjJzKfaYEEGsH7+6LFqKDEnXjQSpe0lhqNcDU628ko/ppZhT0+5
	 hFnFIK6F3E/S1WIoDUK83KI3JUQgpnyeXm2EbNv0=
Date: Tue, 01 Dec 2026 12:45:42 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-6-senozhatsky@chromium.org>
References: <20261201090703.1040645-6-senozhatsky@chromium.org>
Subject: + zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch added to mm-new branch
Message-Id: <20261201204543.048411F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: zram: create debugfs dir after register_blkdev() in zram_init()
has been added to the -mm mm-new branch.  Its filename is
     zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch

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
Subject: zram: create debugfs dir after register_blkdev() in zram_init()
Date: Tue, 01 Dec 2026 18:06:38 +0900

Move zram_debugfs_create() after register_blkdev() to slightly simplify
error handling.

Link: https://patch.msgid.link/20261201090703.1040645-6-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zram_drv.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-create-debugfs-dir-after-register_blkdev-in-zram_init
+++ a/drivers/block/zram/zram_drv.c
@@ -3345,16 +3345,16 @@ static int __init zram_init(void)
 		return ret;
 	}
 
-	zram_debugfs_create();
 	zram_major = register_blkdev(0, "zram");
 	if (zram_major <= 0) {
 		pr_err("Unable to get major number\n");
 		class_unregister(&zram_control_class);
-		zram_debugfs_destroy();
 		cpuhp_remove_multi_state(CPUHP_ZCOMP_PREPARE);
 		return -EBUSY;
 	}
 
+	zram_debugfs_create();
+
 	while (num_devices != 0) {
 		mutex_lock(&zram_index_mutex);
 		ret = zram_add();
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

