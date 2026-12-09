Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795130;
	b=J5H6yIW0UG0uRSpb783WB0ru4pEDKVnlsxhnftro21eUdqetmYdvcHcjHocd6EjtFmV8
	 KwYPzBQseaacgJ3rCWPTOAs4MapSGb4O8sx+L9BOvE1iplb8el/aWnxzvwNWZPcRDS+Of
	 ZKRUXYHq8vRzsN6m8wiFk8UoQh1B/ti5fY8+GKa9lx6Bxt65vnlo+X284ztXaaqhociDN
	 RG7cjo7jveltulydq61t+Nm4pHnfWhlcnUfmT6/x7eE+vUmHlujAJIxEW8TnZfw6G2A6V
	 dW8JUgXRN2m8oZTVbfCARdC0RjrSEEvDv2PzyBZ/YxtNFE46LJa8Ah6KqCpEiUH0lfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795130;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=dJIEsFZntAtElYiwJHSUWqeByTHMnc5mXA2cQz5Lnaw=;
	b=Nwb4msDpK5P5NZQAjSKWXSsN154/14BCT2CYWoMdT//1Fhn7bkuGZfqjBzC85si5igie
	 /YK5jYa6xj9eWjg61YopJJvtxP5Ji64o/CvYE10I2JJZmZcjrzfvaCr1AhaA9I5cktCom
	 xdoX9iPZaA3Pe8i8nVlIElFNOt5YWOQkSsLugRUbxRn32GkxUDSt9KUIUFB/3N6Q14gIa
	 Sd9TCoziEirDWaUrb66lbRvfxYOBf6MMAm4O85+NEDeXrssD4F91qPZBjNhWeVitnaGIS
	 C3t9ban4Uz1J+o19srwpKX04brdHhMqZep/MBXcmubJHyLSrRhV/hSzHDnRk5AS/z6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VBbHew8K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EFD606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VBbHew8K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7AD1F0092B;
	Wed,  9 Dec 2026 05:45:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795130;
	bh=dJIEsFZntAtElYiwJHSUWqeByTHMnc5mXA2cQz5Lnaw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=VBbHew8KumYLCXGKjuFYwH7e/oRyeFLW777Vta1dqPE1xA0RxL56cCYYCHZrbme/y
	 fap6O0b167qvHsh903b+95YMSEoUVvcmAy6bTD3seGxnM7+H8cM1KeHLgtvogmFe3f
	 PLYYvShOKULgG/vKwShpq3j4IXV/w4ClgGv7q7JY=
Date: Tue, 08 Dec 2026 21:45:29 -0800
To: mm-commits@vger.kernel.org,zhangbo56@xiaomi.com,richardycc@google.com,
	minchan@kernel.org,hdanton@sina.com,bgeffon@google.com,baohua@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261025021839.1542805-4-senozhatsky@chromium.org>
References: <20261025021839.1542805-4-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-reset-writeback-state-in-zram_reset_device.patch removed from -mm tree
Message-Id: <20261209054530.2C7AD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: reset writeback state in zram_reset_device()
has been removed from the -mm tree.  Its filename was
     zram-reset-writeback-state-in-zram_reset_device.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: reset writeback state in zram_reset_device()
Date: Sun, 25 Oct 2026 11:18:19 +0900

Reset all writeback state to its initial defaults on device reset.
We used to keep writeback related data in zram->stats, which
zram_reset_device() clears, but commit 1d69a3f8ae77 ("zram: idle
writeback fixes and cleanup") moved it (along with the newly added
wb_limit_enable) to struct zram, after which neither of them was
reset anymore.  wb_batch_size and compressed_wb, which were added
later, are not reset either.

The patch is more about just being pedantic.

Link: https://patch.msgid.link/20261025021839.1542805-4-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Brian Geffon <bgeffon@google.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hillf Danton <hdanton@sina.com>

 drivers/block/zram/zram_drv.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/block/zram/zram_drv.c~zram-reset-writeback-state-in-zram_reset_device
+++ a/drivers/block/zram/zram_drv.c
@@ -694,6 +694,7 @@ static void reset_bdev(struct zram *zram
 	zram->disk->fops = &zram_devops;
 	kvfree(zram->bitmap);
 	zram->bitmap = NULL;
+	zram->nr_pages = 0;
 }
 
 static ssize_t backing_dev_show(struct device *dev,
@@ -2881,6 +2882,12 @@ static void zram_reset_device(struct zra
 	zram_destroy_comps(zram);
 	memset(&zram->stats, 0, sizeof(zram->stats));
 	reset_bdev(zram);
+#ifdef CONFIG_ZRAM_WRITEBACK
+	zram->wb_limit_enable = false;
+	zram->bd_wb_limit = 0;
+	zram->wb_batch_size = 32;
+	zram->compressed_wb = false;
+#endif
 }
 
 static ssize_t disksize_store(struct device *dev, struct device_attribute *attr,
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

