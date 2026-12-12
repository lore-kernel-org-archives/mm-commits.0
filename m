Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065565;
	b=Rfuiz4rhOTn09g1IHn6IOG6Nnyj3OXgsGld9dEJn6A0xzqz2/1PXmWAIr6pmYzog4pT8
	 87LwxFS0yRwG9AlMQ3gV51I3fUC9EFqYYfaS7die1+jlsZFmJiQakYQO0r31CLm251sFX
	 2DTxcT4rGFCOx1yC6gQBzVz5CsSCi9ixo3a42xVBrDiuoRCaARIuSh4Iqh37Daj7Gcg/u
	 PF0435RDEmqFvRUhKsit0gZBP4mns1scHJ2a2qHuALzoP+Agq3G20E9K6NavoO3pKPI9K
	 Ek/xdUcKBkkFktV1ocaJL6zHGJd1aDhVxbgDmwlXJ56Hj2CHHKPXiDyqHuQbLFSXaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065565;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=m0TpVWfPMHZ+WPwrrJYMFMdxbP0f43sKpE99SFvKYVg=;
	b=od6Bg6HA5bJVwdUqhWLmaPyL54qQTOVzzibILtdQmPQ/1Evykwu4O89JIy4UyHgP4bNo
	 5AY85DSoAjzPajfTSAfA54CYFUKFnNf4fg1GTKh6oyrFj28Qv7MKAtm0bTMzfDSIMRQx5
	 MgSFSzOUU5FE70J6Gutp6a4wX99f+kRx6rl0kSTfIspHCgGS4HD7WCmZgUj9UmIoJiwSn
	 ixiZF2pqRN8Rrv5pVEuGaGrBkurkzJelHvGb0ABtcbQtoU4Z9ZXe5rAtQv4PB/PlbpTzL
	 VCijr+9B9A29+a3ITJ2SSEUB263H2G4YbdYYt4o1KFPvKTagCJFrsHJ6mUnlkqO3geg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=s9Vj64hC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0196E606A327
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=s9Vj64hC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA3981F01562;
	Sat, 12 Dec 2026 08:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065564;
	bh=m0TpVWfPMHZ+WPwrrJYMFMdxbP0f43sKpE99SFvKYVg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=s9Vj64hCyooTL+Lwk0oqhM/Jfd+I7AWNk2ecsY05vLo0GhRxKvtgR2vHPp97toaw1
	 N7Yv2jS0x/u9pDLhb7PsaDXcul9TNT/XjfUIVBrST9n9llzb4DDNdlCNUcObfYOc73
	 ofUQCG+NHqpDRwdzTvN6FjG5gU1nAQCQwXwjQQaE=
Date: Sat, 12 Dec 2026 00:52:44 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-6-senozhatsky@chromium.org>
References: <20261201090703.1040645-6-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch removed from -mm tree
Message-Id: <20261212085244.BA3981F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: create debugfs dir after register_blkdev() in zram_init()
has been removed from the -mm tree.  Its filename was
     zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
@@ -3360,16 +3360,16 @@ static int __init zram_init(void)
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


