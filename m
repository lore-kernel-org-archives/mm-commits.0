Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795138;
	b=5M4+QPB6765Kp+9+EUiTWrBpCVTdpYDkOtvwaDwXCs9OT7JkPOwGG9yvXl4SKBlR5Pwg
	 gZcvT9oIbzatBgeUIXkWHxV03I1EaxMVzi0PHEiQn2s6CMRJhJjCNKO+DR+ipCQVNA/MF
	 eKaj2CM8WsiMIl5iUuZ2d49KHBzUEPSkLIQB1jgAWdaED/4Mi7gg64G9TGud6u4Y8uR9p
	 j+dzcleMczVY/ylINFVF6c7k0Vsi1LNQh3wPcjNA7DIlTUsOtlWqYRdBItORzNkAV3fl9
	 DqVhyoGWX+R1PklREZr3Bz4Vz/BSbD0ausoI03M+k2qnuENakXFBRn03mdw9IJ0hRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795138;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=jH5Hrn1BbHiteaf4spYbU1sD9TzgRubsdgHg/Zhx+ck=;
	b=WluA4R0LjDdeA2YZoq2+af9bwtCcmKX6ytx+X6sW4rWG2NUGzzxmVVli/yAv5xZGbH2v
	 vWvdQWPBtR/9icJ+vLrEi/bYrc8mznWVXUgPvftbDt4Ugm6sTsTTk55gO7nOtzKP+7zmb
	 IgiSypTCG/AkNlcFsIsRafvQQ70ReRO9QBaOq1f6xpP9g56HXiyttEwaydZT8WJagXTkt
	 MwCPQolqDsjy8CcbCjcYI/65C7ammVxGu9R5aW1OR/quN32mUmbEuaCL6fwV+GJA3Poag
	 xq5JDXRCXavkrCO7bNEoYBnn+UhEw/oy/SEVdiGCQt9iOdAYKV6YAAn/+3nHQj6PCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RQs91mFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA27606A336
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RQs91mFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860231F0092B;
	Wed,  9 Dec 2026 05:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795138;
	bh=jH5Hrn1BbHiteaf4spYbU1sD9TzgRubsdgHg/Zhx+ck=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RQs91mFg4QuAFkHJ1FoYykLF9cAUV/8i0X44/viRTfsDqWIcTbDAZtfO/dY3WKA7X
	 rNP5wnFnCY+ySm1pnigtEwRTMhoev91l78XKGFmX3mhWMyih6ZV4lS1Ro4jPkKQMa0
	 OlPdm/M9EG3sAOAvd8gPqG4Yu0xUbqVOhuaoD5Cc=
Date: Tue, 08 Dec 2026 21:45:38 -0800
To: mm-commits@vger.kernel.org,zhangbo56@xiaomi.com,richardycc@google.com,
	minchan@kernel.org,hdanton@sina.com,bgeffon@google.com,baohua@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261025021839.1542805-11-senozhatsky@chromium.org>
References: <20261025021839.1542805-11-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-zstd-do-not-use-kvzalloc-for-zstd-allocations.patch removed from -mm tree
Message-Id: <20261209054538.860231F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: zstd: do not use kvzalloc() for zstd allocations
has been removed from the -mm tree.  Its filename was
     zram-zstd-do-not-use-kvzalloc-for-zstd-allocations.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: zstd: do not use kvzalloc() for zstd allocations
Date: Sun, 25 Oct 2026 11:18:26 +0900

When a dictionary is configured, zstd allocates all of its memory (C/D
dictionaries, compression and decompression contexts and compression
workspaces) via zstd_custom_alloc().  zstd_custom_alloc() uses
kvzalloc(), which falls back to vmalloc() only when kmalloc() fails,
and kmalloc() rounds such sizes up to a power-of-two number of pages.

For example, on x86_64 with a 110K dictionary, switching from
kvzalloc() to __vmalloc() reduces allocations from:
- CDict (level 3):            512 KB -> 400 KB
- CDict (levels 12+):        2048 KB -> 1552 KB
- DCtx (per-CPU):             128 KB -> 96 KB
- CCtx workspace (level 3):   128 KB -> 84 KB (per-CPU)
- CCtx workspace (level 14+): 1024 KB -> 764 KB (per-CPU)

Use __vmalloc() for allocations larger than PAGE_SIZE (and kzalloc()
for smaller ones), which is also how zram allocates zstd workspaces
when no dictionary is configured.  zstd_custom_free() already uses
kvfree(), which handles both.

Link: https://patch.msgid.link/20261025021839.1542805-11-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Brian Geffon <bgeffon@google.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hillf Danton <hdanton@sina.com>

 drivers/block/zram/backend_zstd.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/drivers/block/zram/backend_zstd.c~zram-zstd-do-not-use-kvzalloc-for-zstd-allocations
+++ a/drivers/block/zram/backend_zstd.c
@@ -26,10 +26,17 @@ struct zstd_params {
 /*
  * For C/D dictionaries we need to provide zstd with zstd_custom_mem,
  * which zstd uses internally to allocate/free memory when needed.
+ *
+ * zstd allocations (C/D dictionaries and contexts) are large and
+ * long-lived.  Don't use kvzalloc() for them: when enough physically
+ * contiguous memory is available it serves them from kmalloc(), which
+ * rounds them up to a power-of-two number of pages.
  */
 static void *zstd_custom_alloc(void *opaque, size_t size)
 {
-	return kvzalloc(size, GFP_NOIO | __GFP_NOWARN);
+	if (size <= PAGE_SIZE)
+		return kzalloc(size, GFP_NOIO | __GFP_NOWARN);
+	return __vmalloc(size, GFP_NOIO | __GFP_NOWARN | __GFP_ZERO);
 }
 
 static void zstd_custom_free(void *opaque, void *address)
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

