Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795132;
	b=lwKESPuMrOPTlwQIDQaLLH3lwH6oVFBmbfH4xoW0EjMnnTTzgTCVPQQj7ExGFIejQSgk
	 NRnzL2YqcezZx50aOFJKYAkXlR7iWMQNt9UiobZ3ISDkOFe3oZogsC5vh24lEFPgs7Izq
	 lVhTXrDD1P5h3KP9gmstDyMINoeD9oqD8cbGrjdpjDb+GHmyPZu6yT/dUpAKZGqiKKTsX
	 nydqm2GxYrjp2TlBo/Ga4XBx8Lc8BDfIp1Jh7ms/MclgjSU2Z2cAAXOwOnoKX/n8iGICh
	 SmPqozS0idQIp4W1AgBbH/gCtkCWggTKZ6kyE5Tm+Y0WvpyV/6bXRP9hVS84mGAeZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795132;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5UDubkXP/NPl35YkSvhGz1xF8UpoA2xMyDTvmxORQoQ=;
	b=GlGeOzVX8MU7+d9gMg09s10Z+hFfbyXjWSvM870whiJ+/RYN8yw4xO5g9aqgiNKM2mTd
	 s0zzfY/9fgDNv3hKX5kSjPxl78LJhTRm9VBbdMIO8EYQlLBG5dR/yPBMAq/4Yns3PVF2s
	 XuJ8td8A0izH6kRJdv7ss9uISr/EFg9Tg7v8xTIfrte7yFUupqaAtH0Wf0uRJ3E65D/R2
	 KouMRadjOEcz8FiVgJBuZ+0K6QJjDskM7rs5/n8OV1JHq8X71kwCXR1j+LkciOUh7NdBD
	 hjt0xXTukl4CQAPuEP4YR/0LTc9Eej3mUpJIg7BLbrpizch99u0ZgpCVw9EbiLM5lZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MaI45njI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C40606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MaI45njI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3601F0092B;
	Wed,  9 Dec 2026 05:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795132;
	bh=5UDubkXP/NPl35YkSvhGz1xF8UpoA2xMyDTvmxORQoQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MaI45njIPxAcrrboQbgKZoCi9FIz9ZIE+0Ky5XvyA9xEUvlq/zr93SxcYP3BN5vnK
	 jqQKNY8Qv8eyS2VMRxaMiWzzhsy40drEbF3UcCOlrHFJ8aSBbAcIgTx78CoXf6MaHE
	 U19HiP4dUx41+nXReml70T0Pvt0S6/698Smisoic=
Date: Tue, 08 Dec 2026 21:45:32 -0800
To: mm-commits@vger.kernel.org,zhangbo56@xiaomi.com,richardycc@google.com,
	minchan@kernel.org,hdanton@sina.com,bgeffon@google.com,baohua@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261025021839.1542805-6-senozhatsky@chromium.org>
References: <20261025021839.1542805-6-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-remove-stale-warn_on-from-zram_read_page.patch removed from -mm tree
Message-Id: <20261209054532.8F3601F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: remove stale WARN_ON() from zram_read_page()
has been removed from the -mm tree.  Its filename was
     zram-remove-stale-warn_on-from-zram_read_page.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: remove stale WARN_ON() from zram_read_page()
Date: Sun, 25 Oct 2026 11:18:21 +0900

The zram_read_page() WARN_ON() is not accurate anymore, because, in
theory, async read from bdev can return -EIO or -ENOMEM.  We report
errors to upper layers via bi_status, so upper layers printk errors.

Link: https://patch.msgid.link/20261025021839.1542805-6-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hillf Danton <hdanton@sina.com>

 drivers/block/zram/zram_drv.c |    4 ----
 1 file changed, 4 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-remove-stale-warn_on-from-zram_read_page
+++ a/drivers/block/zram/zram_drv.c
@@ -2204,10 +2204,6 @@ static int zram_read_page(struct zram *z
 		ret = read_from_bdev(zram, page, index, blk_idx, parent);
 	}
 
-	/* Should NEVER happen. Return bio error if it does. */
-	if (WARN_ON(ret < 0))
-		pr_err("Decompression failed! err=%d, page=%lu\n", ret, index);
-
 	return ret;
 }
 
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

