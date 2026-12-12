Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065566;
	b=CTTkOnUfR3MtFqKynVndHIjhqakoiEHuFCM9lv7TaaTvmVFqhqskOnr4ImkcpPSMTyN+
	 9YhbrkocIt8/qmhEY+ZfxHAcKGiaP/mm4T5Xh4Qi8pAyJ9gMDWf69CuhOh7hwhHqn9Fb6
	 Afk6xwfV0lBijo5f3w3B1lwISLN8bmjEpl2h6XpG52oQd7/WxWfQ3nTZpuF891wQXrb6y
	 gFTNm2+LKxmwYShpMmTjSfWDiVnes9INjcFbweX/LKli2bQLTw84Edjv8mOm7CNnZ5p0/
	 Bgv7dfNaJYIeQ/0vvpImiupXpBmnsZwwxcEumae7gU4onGIpeVyAMyfDz8TWKRcq1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065566;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Tn6w0iGKaOIhpzhbYo3ONBzXn1PPBW/46jpD3QVKShM=;
	b=zqAiFGVAIak9dzUbQRkEdI/uDzU+JnNr2gSVuJr19tRGxuanA1cfjQO3wmOPBDocxjM2
	 bb/nSy+zKcLc81wow2D5l1cmDitahJhv7ljWrHI3kmNOkSM/lh7atu5uVDEQmqcCiZFq4
	 tlUR8xZqvtYUWRKvbHnaRcBSPaHIE8muojywVHkRMEZ/zSVnWozgCCKDkcHvmkgl9F65s
	 IczLtYZg11SGWX3/9jIBUirHYyUzDcVJWsy54wNkp2Umi73U+aLUUw8YEjq4x3oA2PnpP
	 DmUQ5KT1G7jMITiUXnN5JpvOJrtlaXBAHIVxBruqp73arKvKSDFumCzoMXHvZJy7H7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BpA1seoP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464A7606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BpA1seoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C5791F00936;
	Sat, 12 Dec 2026 08:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065566;
	bh=Tn6w0iGKaOIhpzhbYo3ONBzXn1PPBW/46jpD3QVKShM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BpA1seoPftKlRFfwKQ+b+yJCWT4ua77JUCsRO0ytaISsBYbPcGLRLcWa8YbKHsmpd
	 UEol6leD22APWu8cEWrDPyxA2cxirILNIMj1oEUbJ9EuHxtFy+ZVN+aEmYblcBAGjk
	 lUa5zjNvaiyOTKXXlDILzI8S491YcnzaNPcenA4o=
Date: Sat, 12 Dec 2026 00:52:45 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-7-senozhatsky@chromium.org>
References: <20261201090703.1040645-7-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-respect-80-cols-limit-in-zram_meta_alloc.patch removed from -mm tree
Message-Id: <20261212085246.0C5791F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: respect 80-cols limit in zram_meta_alloc()
has been removed from the -mm tree.  Its filename was
     zram-respect-80-cols-limit-in-zram_meta_alloc.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: respect 80-cols limit in zram_meta_alloc()
Date: Tue, 01 Dec 2026 18:06:39 +0900

Make lockdep_init_map() call follow the 80-cols limit.

Link: https://patch.msgid.link/20261201090703.1040645-7-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zram_drv.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/block/zram/zram_drv.c~zram-respect-80-cols-limit-in-zram_meta_alloc
+++ a/drivers/block/zram/zram_drv.c
@@ -2084,7 +2084,8 @@ static bool zram_meta_alloc(struct zram
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
 
 	lockdep_register_key(&zram->table_lock_key);
-	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock", &zram->table_lock_key, 0);
+	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock",
+			 &zram->table_lock_key, 0);
 
 	return true;
 }
_

Patches currently in -mm which might be from senozhatsky@chromium.org are


