Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795150;
	b=jOSwOeV+CJaee7cB2ePO8BijAWX60awR/IizuHDl+ty6wDdjz1LhlicJl6+MqqkB91sB
	 hsSXdJTAvI6dkUQaOz2JLwBto8zhLCTxUqkY9nuz6dyThZAnScvg9Dwwz9mTx2sOhrV31
	 N6LdVYFE8QRFFLFC2dvdLJ0OTnZzco/cboNgViJXvJZykMV031SOjAbWwYCTds6CFKgyv
	 bwSYaJz1hXWU2SnkHCPyVvW8z8ZAGZEsH031IEC1DDOMvhUbXLBfe33et3A3yQwOnlPW7
	 stVUvzUQ26FphsIdMxO7ierCQuCcM5Wah8CfDeGKsmQ/rf1mImG6EbVTUrWngZxrh5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795150;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=NfsGyCXHp/UdmkEAIfi2CUonreJxzJ6N7bDgl/ua1bc=;
	b=VD9bj/XBYdxvg/wWeU1LEbENMXYRsoGViSAiN//GZDgq9WpDZZJUQSzZu1oebG1bS3w8
	 eGbVQdHqoHMZ5/Hk6zzrzrhK7fiX7C3i/hJCPSCz2RWX4KROvAuBFujsxioH4Hzglt18R
	 MYLTKwmha9cXnE5c4vag2FNEkKS7LQmSP9+U+9ogxXnNn7ZH6lywa+ZHaPEu5bc9+RCrY
	 YPHgOoBrpVXNzNQrmts/ZJzAT1xQYnWSaRtdDf4bNGXST6C9GKi1dTSXK7vf4zjWsdaax
	 7xcfMPPmLAQFKVWDdXPcNREtoIdVeox0SU9h/kYmMM2140cknstU1As6dJE5JCaJQpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UvSYmRPc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAF2606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UvSYmRPc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 767ED1F00936;
	Wed,  9 Dec 2026 05:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795150;
	bh=NfsGyCXHp/UdmkEAIfi2CUonreJxzJ6N7bDgl/ua1bc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=UvSYmRPcT5IC5JJHGdJyGUPokqdlatm6lo2A0audBDLWjVzE2Yfp+Gi+475FtzbZV
	 qNFiqMPU6Izp9DeZaA0vtH1rWKGzQpZmDSlUGq55s9zV3W3tXEkikxNhpvhSmh8p1P
	 f6Zf4jKv6ZnMMTQ+P/zLQSXezifYf0DKA5W7Yxnc=
Date: Tue, 08 Dec 2026 21:45:50 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,richardycc@google.com,
	nphamcs@gmail.com,minchan@kernel.org,hannes@cmpxchg.org,bgeffon@google.com,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111064707.2568433-6-senozhatsky@chromium.org>
References: <20261111064707.2568433-6-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-check-mem_limit-before-allocating-zsmalloc-object.patch removed from -mm tree
Message-Id: <20261209054550.767ED1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: check mem_limit before allocating zsmalloc object
has been removed from the -mm tree.  Its filename was
     zram-check-mem_limit-before-allocating-zsmalloc-object.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: check mem_limit before allocating zsmalloc object
Date: Wed, 11 Nov 2026 15:46:28 +0900

zram_can_store_page() is called after zs_malloc(), so once we reach
mem_limit every write that doesn't fit into a partial zspage allocates a
new zspage only to free it right away.

Check mem_limit in zram_write_page() before compressing the page and
allocating from zsmalloc, and update max_used_pages after zs_malloc()
succeeds.  mem_limit was never a hard limit, the allocation that crosses
it happens before the check anyway, so now we can go over the limit by up
to one zspage per concurrent writer, and writes fail early until enough
slots are freed.

mem_limit can change under us, so read ->limit_pages once.

Link: https://patch.msgid.link/20261111064707.2568433-6-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 Documentation/admin-guide/blockdev/zram.rst |    4 ++
 drivers/block/zram/zram_drv.c               |   27 ++++++++----------
 2 files changed, 15 insertions(+), 16 deletions(-)

--- a/Documentation/admin-guide/blockdev/zram.rst~zram-check-mem_limit-before-allocating-zsmalloc-object
+++ a/Documentation/admin-guide/blockdev/zram.rst
@@ -181,7 +181,9 @@ Set memory limit: Optional
 
 Set memory limit by writing the value to sysfs node 'mem_limit'.
 The value can be either in bytes or you can use mem suffixes.
-In addition, you could change the value in runtime.
+In addition, you could change the value in runtime.  The limit is
+checked before zsmalloc allocation, so memory usage may slightly
+exceed it (by up to one zspage per concurrent writer).
 Examples::
 
 	# limit /dev/zram0 with 50MB memory
--- a/drivers/block/zram/zram_drv.c~zram-check-mem_limit-before-allocating-zsmalloc-object
+++ a/drivers/block/zram/zram_drv.c
@@ -177,8 +177,9 @@ static void mark_slot_accessed(struct zr
 #endif
 }
 
-static inline void update_used_max(struct zram *zram, const unsigned long pages)
+static inline void update_used_max(struct zram *zram)
 {
+	unsigned long pages = zs_get_total_pages(zram->mem_pool);
 	unsigned long cur_max = atomic_long_read(&zram->stats.max_used_pages);
 
 	do {
@@ -190,12 +191,12 @@ static inline void update_used_max(struc
 
 static bool zram_can_store_page(struct zram *zram)
 {
-	unsigned long alloced_pages;
+	unsigned long limit_pages = READ_ONCE(zram->limit_pages);
 
-	alloced_pages = zs_get_total_pages(zram->mem_pool);
-	update_used_max(zram, alloced_pages);
+	if (!limit_pages)
+		return true;
 
-	return !zram->limit_pages || alloced_pages <= zram->limit_pages;
+	return zs_get_total_pages(zram->mem_pool) <= limit_pages;
 }
 
 #if PAGE_SIZE != 4096
@@ -375,7 +376,7 @@ static ssize_t mem_limit_store(struct de
 		return -EINVAL;
 
 	guard(rwsem_write)(&zram->dev_lock);
-	zram->limit_pages = PAGE_ALIGN(limit) >> PAGE_SHIFT;
+	WRITE_ONCE(zram->limit_pages, PAGE_ALIGN(limit) >> PAGE_SHIFT);
 
 	return len;
 }
@@ -2255,10 +2256,7 @@ static int write_incompressible_page(str
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 
-	if (!zram_can_store_page(zram)) {
-		zs_free(zram->mem_pool, handle);
-		return -ENOMEM;
-	}
+	update_used_max(zram);
 
 	src = kmap_local_page(page);
 	zs_obj_write(zram->mem_pool, handle, src, PAGE_SIZE);
@@ -2297,6 +2295,9 @@ static int zram_write_page(struct zram *
 	if (same_filled)
 		return write_same_filled_page(zram, element, index);
 
+	if (!zram_can_store_page(zram))
+		return -ENOMEM;
+
 	zstrm = zcomp_cstrm_get(zram->comps[ZRAM_PRIMARY_COMP]);
 	mem = kmap_local_page(page);
 	ret = zcomp_compress(zram->comps[ZRAM_PRIMARY_COMP], zstrm,
@@ -2322,11 +2323,7 @@ static int zram_write_page(struct zram *
 		return PTR_ERR(handle);
 	}
 
-	if (!zram_can_store_page(zram)) {
-		zcomp_cstrm_put(zstrm);
-		zs_free(zram->mem_pool, handle);
-		return -ENOMEM;
-	}
+	update_used_max(zram);
 
 	zs_obj_write(zram->mem_pool, handle, zstrm->buffer, comp_len);
 	zcomp_cstrm_put(zstrm);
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

