Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065562;
	b=qSVVrmGd2J4o3dzJXcpEgeTJKf8shM/7Elt7A3bwGY6tNn6h8776ioc2lb5wkantSyez
	 z34T+lIoqG8wJg+yAvdlZyErF/AyBDZ2oXwmGUuxdd4NUw8/mS5gE5oGgj8Zq2VaiOQHO
	 8YbRUQ4fxL3b4L+ohFdZcoPMw+botA37f1Ua1nzfD9szr+cqjBh8OgyowRiUxl3hbheAT
	 Q13WDq69jbMa7Qe8c8qqTmHJdeO8NXA+Qr2CxmPL8nw6UNh+zS3Gz4jY07fTYJZCaTSVY
	 AKtMkPkehDG7DxW0gBHIuU5S0oRRlw3X7v/4bNJ1ghV3kGBRftbBIGpwyke+x+B1KJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065562;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=f/I4v0AZ3Dfy/1ZYFS91sdqDi6tuit2z7QmQ0A2L2Yw=;
	b=nFXEQTSNyxa5CzlYYg467tKBiyH0lq2TGSgZDsuTwnv+2J8T8HqUeZ4BrgjOhD6HS0+D
	 qKbfi2kvZkz+R+8LWew0juKb4nNTCqZ845CkYR6HFkr4d38+SASRSt8ehS6vlvSCi+Ch3
	 jhxfERjd7FvnH5QVgUW2U4yBYIP6c8bl3XaXWoOFUC6A++DOhgQcLST85Lgb/np5uSaaM
	 vJri88yoI/29iCLTS8inqdSq9wdZk4nmB6ekVVu/H14MkfN9N6znBc8sgCn7LGmUFxemY
	 1QCCtLtjqdQT5OKFmjdomQ8p60GzB9nNScV9UXex4iNhZAn1uK5QRouoYvY/0hgbZBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DpNr0uOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C7B606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DpNr0uOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3168F1F00936;
	Sat, 12 Dec 2026 08:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065562;
	bh=f/I4v0AZ3Dfy/1ZYFS91sdqDi6tuit2z7QmQ0A2L2Yw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DpNr0uOcVED1MGqY/4d9BJGjuNX0CjcBDeuBKwiLLWmyW8iHgaWzYAhJJCHPCaSkr
	 dFvGk36e6oA47j4kguFnvhWNtQnzp85K26aOu5ZUVlvODNrzOjR4Jx1Sa5WtoMLGjq
	 1ZvLqJTpgUDd0CjKtH8fVXXD1CtjywSrghTtBD+k=
Date: Sat, 12 Dec 2026 00:52:41 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-4-senozhatsky@chromium.org>
References: <20261201090703.1040645-4-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-defer-wb_ctl-allocation-in-writeback_store.patch removed from -mm tree
Message-Id: <20261212085242.3168F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: defer wb_ctl allocation in writeback_store()
has been removed from the -mm tree.  Its filename was
     zram-defer-wb_ctl-allocation-in-writeback_store.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
@@ -1292,8 +1292,8 @@ static ssize_t writeback_store(struct de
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
@@ -1317,12 +1317,6 @@ static ssize_t writeback_store(struct de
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
@@ -1385,13 +1379,19 @@ static ssize_t writeback_store(struct de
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


