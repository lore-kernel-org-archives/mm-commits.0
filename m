Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157932;
	b=XPQ3WpZp+YT37k6kBwyyckInq/yCUP44DlaecoroeXaBMQQU4xL9QPhEVenBKD+xYMA2
	 XkqeTIkscGjiPZi3Ygl5ynwPwb9gsDcssHISjpKkDGVNsnn4TfwsShdf63VkY09+OZqe0
	 t+Id62BBwBjn0xrJjGQCQX9Fq2NqFK2KBy3a/PjKWngQxNI2tVajbJhsMOrS5ZS7wAAz/
	 kcAZBhTcVDN758V8G+b4E70VkUuHfZEKW4OO9lc0BgHuzsF+nKy6iPpJceKqSEUVXUFAb
	 nv7Y7ZmAADxlvK6vJeUUy9EHovvH6SGmfh6p7FTcIeaBqRiYahme0mITZWaU4mXAp4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157932;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=8tcYBncnBAueNN7HJpfP6YfmiVHmDPDR8jnq6wALxKY=;
	b=Yjdz5yERxSZlkwdRn4VG25BWSsAxyQroASc3DkL/McGakw/4ZfWz9qYgjAq4FQA6+vyf
	 VFzjHBEZ5PAfUurkurEPB/HapkRe3m3XrqQI0bV50j1BoP8fnO1pN3d6q7/3vVjiMEUOZ
	 NCnhyEJWCuKkENHZYH9p99aHRyChfmrEnjbNrPKKkbh7qrD6MDUX0irMxpRbvsMcW+vKg
	 n8K3ma+fxnevZtxucfCkjBqUJkJhSSAAxb4wCUKskqGMUytXcO5/P6W/8u+XGyB6FUAuT
	 denu1rm4k1oRI8uR+l49el/14ENmYbVRRWhMUu2ovaQWKLbw1pBIjKQWn6TQvI5y0kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Rk5Lab8K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5285606A322
	for <mm-commits@vger.kernel.org>; Tue,  1 Dec 2026 20:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Rk5Lab8K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01B811F00919;
	Tue,  1 Dec 2026 20:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796157932;
	bh=8tcYBncnBAueNN7HJpfP6YfmiVHmDPDR8jnq6wALxKY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Rk5Lab8KPuBYo4UlvBHZWz0DFp9FhgCqDo7lvZOMQ+5nJgDvc8vQLM5Nh+BiEduHR
	 GLSrCTkJZql6Yt+0Hwx5vcXeP8vm/ToWskdTfDE0AXJ97Fne6FSFV/xFuFnroqquWr
	 CaRU5TMLntlEzgCgLPq5pOI7lPOxLTsIBmCgmEVM=
Date: Tue, 01 Dec 2026 12:45:31 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-2-senozhatsky@chromium.org>
References: <20261201090703.1040645-2-senozhatsky@chromium.org>
Subject: + zram-allocate-comp-only-if-it-is-supported.patch added to mm-new branch
Message-Id: <20261201204532.01B811F00919@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: zram: allocate comp only if it is supported
has been added to the -mm mm-new branch.  Its filename is
     zram-allocate-comp-only-if-it-is-supported.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/zram-allocate-comp-only-if-it-is-supported.patch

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
Subject: zram: allocate comp only if it is supported
Date: Tue, 01 Dec 2026 18:06:34 +0900

Patch series "zram: a set of trivial code cleanups and tweaks".

Trivial cleanups, like allocating memory only after params validation
succeeds, dropping some goto labels, etc.  Most of these were spotted
during recent zcomp redesign work, but were not critical to the redesign
itself, so they are split out.


This patch (of 7):

Currently comp allocation happens before zram checks if requested
algorithm is even supported.  Defer comp allocation.

Link: https://lore.kernel.org/20261201090703.1040645-1-senozhatsky@chromium.org
Link: https://patch.msgid.link/20261201090703.1040645-2-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zcomp.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/drivers/block/zram/zcomp.c~zram-allocate-comp-only-if-it-is-supported
+++ a/drivers/block/zram/zcomp.c
@@ -506,6 +506,7 @@ void zcomp_destroy(struct zcomp *comp)
 struct zcomp *zcomp_create(const char *alg, struct zcomp_params *params,
 			   bool recomp)
 {
+	const struct zcomp_ops *ops;
 	struct zcomp *comp;
 	int error;
 
@@ -517,16 +518,15 @@ struct zcomp *zcomp_create(const char *a
 	 */
 	BUILD_BUG_ON(ARRAY_SIZE(backends) <= 1);
 
+	ops = lookup_backend_ops(alg);
+	if (!ops)
+		return ERR_PTR(-EINVAL);
+
 	comp = kzalloc_obj(struct zcomp);
 	if (!comp)
 		return ERR_PTR(-ENOMEM);
 
-	comp->ops = lookup_backend_ops(alg);
-	if (!comp->ops) {
-		kfree(comp);
-		return ERR_PTR(-EINVAL);
-	}
-
+	comp->ops = ops;
 	error = zcomp_init(comp, params, recomp);
 	if (error) {
 		kfree(comp);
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

