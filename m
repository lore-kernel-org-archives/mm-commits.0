Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795129;
	b=G2gO5xF1Nz3GLFubDgHNLahabgZxXCsA+9m+oCdgL7ZAQhV6Wyj6m/z9qVpFvvL1twg6
	 angjSjmyNYvWfvX30xLarl9nqU2o8RF/UCpyFBRLcb6g0JtmTNDy9L9RBU0qLFAS0T6yS
	 XSYQtGUs54w3txHVADDAX7VGYni2reUtaWSEH69QHn4Fu1VwYK9CIEqywN7Avd8D2mz4n
	 oJ7zP2VNGseey0GMbijMMtSQoBE7wBVnlIjqV5F28we/I4zkXu9QFzWk0DsfUSsT/46k0
	 Cfwh5QAmOMMdEZ220nn2GAMgOFJUHVfySVJNWARLcya/trJ6p9vF5UFB9zpje5Dym/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795129;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ylzVK1qGSFQz6XqZVwsulGMKhbgjd5Q+6cdKxr9dPOo=;
	b=MRNB7roiQzMIQ7nOjPn0P+PKVugBLYAJr6GAU6YSf5yVi/Ax7I/7X9IhIxLpnFI0CGQb
	 uOiLGPRvyq3OHZ7wp86mraOVbI0JdYm6mi+cCiu4Nhcq5aT9p2coasJl/Psk3pL1af+/5
	 gKRYQ5DmO9AUcfbFV1Vk0G2GpAyDAiMw2GdpkSpUBwH2aNk6FJBFPEkbJNlN+gc1NBZ05
	 Bie0ZHUE6Z1pQ7Iu0gaaq9+Njmf2qlcsZzbj7MnlP4BhSzi+fmsZmXkKB6aKVQEfmj2J6
	 7OD5p5RtgEV1srz2qBWbdKWa9YlFd2eQWcFkqVEyHVkIo41lFYNgyULtGsz+KH38csw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2CnRsmc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31098606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2CnRsmc0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E538E1F00A04;
	Wed,  9 Dec 2026 05:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795129;
	bh=ylzVK1qGSFQz6XqZVwsulGMKhbgjd5Q+6cdKxr9dPOo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2CnRsmc0XrnKNgRaw/Dm8q7rdekzfKAo9oENPRfodFb/DuL9TcdnpXq6o5LrrOm45
	 eQBK9/Fp74TTA+cBYbgKnvQSDytwwGTWgf9Ul+akhWSpDJPQ+AwS9SRypWS/vzvcQ7
	 Yez/Wj+0caSYmgU1qWE6CXnfN43/1ImSdBC5ISOk=
Date: Tue, 08 Dec 2026 21:45:28 -0800
To: mm-commits@vger.kernel.org,zhangbo56@xiaomi.com,richardycc@google.com,
	minchan@kernel.org,hdanton@sina.com,bgeffon@google.com,baohua@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261025021839.1542805-3-senozhatsky@chromium.org>
References: <20261025021839.1542805-3-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-remove-debugfs-entry-on-init-failure.patch removed from -mm tree
Message-Id: <20261209054528.E538E1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: remove debugfs entry on init failure
has been removed from the -mm tree.  Its filename was
     zram-remove-debugfs-entry-on-init-failure.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: remove debugfs entry on init failure
Date: Sun, 25 Oct 2026 11:18:18 +0900

Do not leak the debugfs entry when zram_init() fails to register
the block device.

Link: https://patch.msgid.link/20261025021839.1542805-3-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hillf Danton <hdanton@sina.com>

 drivers/block/zram/zram_drv.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/block/zram/zram_drv.c~zram-remove-debugfs-entry-on-init-failure
+++ a/drivers/block/zram/zram_drv.c
@@ -3297,6 +3297,7 @@ static int __init zram_init(void)
 	if (zram_major <= 0) {
 		pr_err("Unable to get major number\n");
 		class_unregister(&zram_control_class);
+		zram_debugfs_destroy();
 		cpuhp_remove_multi_state(CPUHP_ZCOMP_PREPARE);
 		return -EBUSY;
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

