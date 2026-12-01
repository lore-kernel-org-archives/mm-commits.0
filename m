Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157938;
	b=trafKCRFio3SSdTOhm/fVK5bC+I9UEvmVT6sIPn7LD9PkT3XqJGlHLtt8VdD29khJAVG
	 lv+XUmpfwRI5mFUGj5jZpdJPskeqW/1YRebkFNRu9Syk21X7iATFml7Xn03l9+A1LnLqV
	 bWKyudBAlJoe8zbRG/5+xgLGVLguC7MB19VFENHKiCcVY8qzhp4fK4kqzW3MkgiwHOVph
	 fI+I0ntpfkMm74JYDl5KeriXuiQ2+fx3EDnopS4LdACtRJr4b0KRPzU4fzSYkoDN46eP4
	 dcXeVgdZPMp+bEi7MNOYF+5mDBx+XF1uaQhqxOwr9n0gpGzloU0CxDJ5rBXk324Dvkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157938;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Codz/IHh8W4oWfOB+fkRtgklH6dVVz+y0W9KkgFiwN0=;
	b=l7AczeoIiNrSXh1a5s4bw+KxZmdzeleEtNlBzD+FEyxWAddodwGhrg+LrMEuW1Lk03rC
	 6iPlK7RYSURvAM1QO7g+FzUnUHY0LVHkl/MPsMxlaE3R6OMXbkE+7N8BFdRHTRToogN8F
	 YBplTqVlax+nViV7a8M6PeEsJ/mDscBN3z6QTYChNwkSLMTrgU8uDncNeoyHEbGG6B6Ag
	 IO8UskX9ePbyA/i1b/jAGcS4f7nirp07Zj+78OiggO7JbdSaPlzHaw2GUXxcI+E8ex6J1
	 J9f9UJzMqkIO+gARRkgAps5z/NsGqEmL1fmPhWQ4yCTeSQiiJMj4Q3tIThksMsp5Syg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wKkESPyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BFD606A320
	for <mm-commits@vger.kernel.org>; Tue,  1 Dec 2026 20:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wKkESPyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC7B1F0089B;
	Tue,  1 Dec 2026 20:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796157938;
	bh=Codz/IHh8W4oWfOB+fkRtgklH6dVVz+y0W9KkgFiwN0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wKkESPyPYKD6XAdkzDb6LuvsdDU/3KxfaXg2avFEhEmFm1YZLykrwitr1glcUGvay
	 jjm6t60otJ6qggtWbvMqvZYsOvr2HpoPshb+A5n2Ih3Jwbx1punmiM18opyKqgUrW2
	 Dl152ueBCek0731cLp1dTHFqY3smwArQOgw6uYWA=
Date: Tue, 01 Dec 2026 12:45:37 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-4-senozhatsky@chromium.org>
References: <20261201090703.1040645-4-senozhatsky@chromium.org>
Subject: + zram-defer-wb_ctl-allocation-in-writeback_store.patch added to mm-new branch
Message-Id: <20261201204537.DEC7B1F0089B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: zram: defer wb_ctl allocation in writeback_store()
has been added to the -mm mm-new branch.  Its filename is
     zram-defer-wb_ctl-allocation-in-writeback_store.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/zram-defer-wb_ctl-allocation-in-writeback_store.patch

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
Subject: zram: defer wb_ctl allocation in writeback_store()
Date: Tue, 01 Dec 2026 18:06:36 +0900

Defer wb_ctl allocation until writeback_store() has parsed and validated
its parameters.

Link: https://patch.msgid.link/20261201090703.1040645-4-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zram_drv.c |   18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-defer-wb_ctl-allocation-in-writeback_store
+++ a/drivers/block/zram/zram_drv.c
@@ -1283,8 +1283,8 @@ static ssize_t writeback_store(struct de
 	struct zram *zram = dev_to_zram(dev);
 	unsigned long nr_pages;
 	unsigned long lo = 0, hi;
-	struct zram_pp_ctl *pp_ctl = NULL;
-	struct zram_wb_ctl *wb_ctl = NULL;
+	struct zram_pp_ctl *pp_ctl;
+	struct zram_wb_ctl *wb_ctl;
 	char *kbuf __free(kfree) = NULL;
 	char *args, *param, *val;
 	ssize_t ret = len;
@@ -1308,12 +1308,6 @@ static ssize_t writeback_store(struct de
 	if (!pp_ctl)
 		return -ENOMEM;
 
-	wb_ctl = init_wb_ctl(zram);
-	if (!wb_ctl) {
-		ret = -ENOMEM;
-		goto out;
-	}
-
 	args = skip_spaces(kbuf);
 	while (*args) {
 		args = next_arg(args, &param, &val);
@@ -1376,13 +1370,19 @@ static ssize_t writeback_store(struct de
 		}
 	}
 
+	wb_ctl = init_wb_ctl(zram);
+	if (!wb_ctl) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
 	err = zram_writeback_slots(zram, pp_ctl, wb_ctl);
 	if (err)
 		ret = err;
+	release_wb_ctl(wb_ctl);
 
 out:
 	release_pp_ctl(zram, pp_ctl);
-	release_wb_ctl(wb_ctl);
 
 	return ret;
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

