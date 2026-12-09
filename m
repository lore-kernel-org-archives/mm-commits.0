Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795159;
	b=xlUnJ7spnkR/SkE0uxeaP6uL834Im/+l5Xt6NRJ08Nk1yaF8E415NBzsc1HKtOrLOXte
	 5nhQQU3IoNzpIeB1m2p5kvg2Iozx3djm0JfAei0X+O4ckwXyX79iz6NUQyY9zLr2V3K4q
	 qv4tCOqWPiD7tNigu6CczBtMdsqFeuAuul398Z9TDdcwIeVC4dAikuGPIh7LejCx6RuF/
	 jKKpTQmnIGIjsNlOdILdF7x/8sWQm5lt4Wkj7FvhRrc0RiY4fAmTpJlUWnrOglKIi6mho
	 8pnX9vM58bf9iVeXhEKaNllBKmM4LywP3Vgff7Q9eGjLVoBtz7nTBC1gCQBAWBdbYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795159;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=JM/EI00ZV91B3S8+mOxVezgrWxjx2MJnuLVRTC8jurM=;
	b=F/GACfcjEkLFpXtcBQHBdMpT6AWHBAXO5PW2PL6SX6XSv7QptfXmesh8lQjar+SXTXw2
	 Sx2oYB1lq46IQ5WEzoTmUp3DUiM8bNCKCs28SgzWaIHw2e1K2wvorOQ1Y/+at9K7pSFaV
	 F4djFByMvFRwwcpuh9sdVvL0WFh6R5AiQOnyDZjM7+fR0q1eG4xtN/qXhB1QM0opIPCt2
	 8Su1jb2uSDenHlAF++Ytq/x15yeeWd+liWGOJuVUAp5r5ZJW1Ouxabw+CICAW71u54r7q
	 5PwYkF1VQBtkCzMGwatYy6joX4yOT/5QQTVrSHlzbLpkcHVqkpZxs2kv622IJn5dtSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hGyAwCt2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCD9606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hGyAwCt2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E5B1F00936;
	Wed,  9 Dec 2026 05:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795159;
	bh=JM/EI00ZV91B3S8+mOxVezgrWxjx2MJnuLVRTC8jurM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=hGyAwCt2EFwBOWpYh0y/bCkf/qEFDpz0oK253AWc+4arr+PGVpl1fhJjh3HaDHUYO
	 DGgfzRuawQp4XHwX1BJLlJzr4oSylhvKJNB2aPeWnB8GKxjTAUT8d9hbEm9CHhr1o/
	 ojaYzz8/HAihHVUpPYRPpqhfnYuEQyRflUxYGdq4=
Date: Tue, 08 Dec 2026 21:45:58 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	josef@toxicpanda.com,bgeffon@google.com,senozhatsky@chromium.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20da9e9a5ffefd1e6875e311d3740b9f3c1061f3.1793333729.git.senozhatsky@chromium.org>
References: <20da9e9a5ffefd1e6875e311d3740b9f3c1061f3.1793333729.git.senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-fix-quadratic-writeback-bitmap-search.patch removed from -mm tree
Message-Id: <20261209054559.25E5B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: fix quadratic writeback bitmap search
has been removed from the -mm tree.  Its filename was
     zram-fix-quadratic-writeback-bitmap-search.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: fix quadratic writeback bitmap search
Date: Fri, 30 Oct 2026 13:16:49 +0900

zram_reserve_bdev_block() always scans writeback's bitmap from offset 0,
which results in quadratic complexity.  Introduce per-device bitmap cursor
member that is set to next to most recently allocated bit, so next time
the bitmap scan starts from that offset.

Link: https://patch.msgid.link/20da9e9a5ffefd1e6875e311d3740b9f3c1061f3.1793333729.git.senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>
Cc: Josef Bacik <josef@toxicpanda.com>

 drivers/block/zram/zram_drv.c |   17 ++++++++++++++---
 drivers/block/zram/zram_drv.h |    1 +
 2 files changed, 15 insertions(+), 3 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-fix-quadratic-writeback-bitmap-search
+++ a/drivers/block/zram/zram_drv.c
@@ -684,6 +684,7 @@ static void reset_bdev(struct zram *zram
 	zram->disk->fops = &zram_devops;
 	kvfree(zram->bitmap);
 	zram->bitmap = NULL;
+	zram->bitmap_cursor = 0;
 	zram->nr_pages = 0;
 }
 
@@ -776,6 +777,7 @@ static ssize_t backing_dev_store(struct
 	zram->bdev = I_BDEV(inode);
 	zram->backing_dev = backing_dev;
 	zram->bitmap = bitmap;
+	zram->bitmap_cursor = 0;
 	zram->nr_pages = nr_pages;
 
 	pr_info("setup backing device %s\n", file_name);
@@ -797,10 +799,19 @@ static unsigned long zram_reserve_bdev_b
 {
 	unsigned long blk_idx;
 
-	blk_idx = find_next_zero_bit(zram->bitmap, zram->nr_pages, 0);
-	if (blk_idx == zram->nr_pages)
-		return INVALID_BDEV_BLOCK;
+	/* continue after the last allocated block */
+	blk_idx = find_next_zero_bit(zram->bitmap, zram->nr_pages,
+				     zram->bitmap_cursor);
+	/* wrap */
+	if (blk_idx == zram->nr_pages) {
+		blk_idx = find_next_zero_bit(zram->bitmap, zram->bitmap_cursor,
+					     0);
+		/* bitmap is full */
+		if (blk_idx == zram->bitmap_cursor)
+			return INVALID_BDEV_BLOCK;
+	}
 
+	zram->bitmap_cursor = blk_idx + 1;
 	set_bit(blk_idx, zram->bitmap);
 	atomic64_inc(&zram->stats.bd_count);
 	return blk_idx;
--- a/drivers/block/zram/zram_drv.h~zram-fix-quadratic-writeback-bitmap-search
+++ a/drivers/block/zram/zram_drv.h
@@ -156,6 +156,7 @@ struct zram {
 	u64 bd_wb_limit;
 	struct block_device *bdev;
 	unsigned long *bitmap;
+	unsigned long bitmap_cursor;
 	unsigned long nr_pages;
 #endif
 #ifdef CONFIG_ZRAM_MULTI_COMP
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

