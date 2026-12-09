Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795146;
	b=lzfO7m5sGiKIF8NNQKMUOUQwnzt4QxLvYEYnpmeqY0SvX4M4hRWr3ASEvgxQaKR4Qj36
	 gSYkzGnxyg/JBOeIqOCO0uAIHVQnQEIeDXx7EvZ5UPlMRK2/y5CTTiQVJBsonYmppMwY2
	 7RJOV0ZGsqreLbauS9rwzF1+Wc0kUcYOOjI0eiPlTFnQ+FVs773UshV/lby4i05SorCAa
	 +UaOI5bV9m5uZo3nABCfecvptsynAOSmttxu7B6U2aaiEe78tx2SEnSykxzGK3hQ1VqY7
	 EPQbbJgUQJsnUtOPKb8k/gMUdoKlivNYd2V/ObiWztqXE0VtDf7nx91cHZc6DvgiV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795146;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=c4ojlnq9nWTCDkNOx5MXdr+QnXfoVGgzANv3izmSPs0=;
	b=TRoQayu4TreY6zEGc+eAKqhIU6eOzZnj09ouhCiP+uxb8mo1Fe7j5TxdQXRYFQMhb99g
	 wQfSPGcvwM6kfTLLBS2oiRnY100cqwDHQpRnEU5WTbkx/z4+9pIJf9mkDJf7Zs1rCMD7F
	 +CV0wPSKhH1CVRh7sRobUCGpQgSB4o5YhuhDVcD68+Gp2EF6XSu2AIw3mMjCMMQB2NQ9t
	 cSvy+MKy1Bes9jnAJAXZJKGpx+nxZY52akWsj5pAhPsATTCWnBeLPHcNItujPobbnpLBg
	 nxZ5R7kFpfzvKhltpWlq1NzAtnfYKSsz8vwzTfxO13UpkVQHFuBhkmRagvljOtni8TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SXHn0pLj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2208606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SXHn0pLj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABFCD1F0092B;
	Wed,  9 Dec 2026 05:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795145;
	bh=c4ojlnq9nWTCDkNOx5MXdr+QnXfoVGgzANv3izmSPs0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=SXHn0pLjCuoYrvYLFx9bn7e5/Ub1phpwi7DKpQx4//J17sIpXtHQR8M2bfIQ4l5lH
	 KX/rlG6GXTJH0cuRQ1W3ARef42ck22tA/hDHB9yDvypyJGS4y3ryhIHxEBfQ7AALnB
	 x5ju8dt3uLYZlbDsdTHfq29WGjBwDaH7BwCwJWq0=
Date: Tue, 08 Dec 2026 21:45:45 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,richardycc@google.com,
	nphamcs@gmail.com,minchan@kernel.org,hannes@cmpxchg.org,bgeffon@google.com,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111064707.2568433-2-senozhatsky@chromium.org>
References: <20261111064707.2568433-2-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-drop-stale-comment-in-write_incompressible_page.patch removed from -mm tree
Message-Id: <20261209054545.ABFCD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: drop stale comment in write_incompressible_page()
has been removed from the -mm tree.  Its filename was
     zram-drop-stale-comment-in-write_incompressible_page.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: drop stale comment in write_incompressible_page()
Date: Wed, 11 Nov 2026 15:46:24 +0900

Patch series "zsmalloc: redesign object alloc API", v3.

Both zram and zswap already have per-entry structures that store zsmalloc
handles, so allocating a separate handle_cachep object per stored page is
redundant.  This series embeds struct zs_handle directly into zram and
zswap entries and drops handle_cachep, saving 8 bytes and a slab
alloc/free per stored object (2MB per 1GB of swapped out 4K pages).

It also folds zs_malloc() and zs_obj_write() into zs_store() so we don't
take pool->lock and look up object location again right after allocation.

A simple zram test on a 24-vCPU VM
==================================
165 fewer kernel instructions and 0.7-1.8% fewer kernel cycles per write;
lz4 single writer +2.3% IOPS / -2.6% average latency;
24 writers +0.9-+1.0% IOPS; no regressions.
Memory: 8 bytes less per stored page.


This patch (of 11):

zram doesn't do fast/slow-path handle allocation anymore, so
the comment in write_incompressible_page() is stale.  Drop it.

Link: https://lore.kernel.org/20261111064707.2568433-1-senozhatsky@chromium.org
Link: https://patch.msgid.link/20261111064707.2568433-2-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zram_drv.c |    5 -----
 1 file changed, 5 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-drop-stale-comment-in-write_incompressible_page
+++ a/drivers/block/zram/zram_drv.c
@@ -2260,11 +2260,6 @@ static int write_incompressible_page(str
 	unsigned long handle;
 	void *src;
 
-	/*
-	 * This function is called from preemptible context so we don't need
-	 * to do optimistic and fallback to pessimistic handle allocation,
-	 * like we do for compressible pages.
-	 */
 	handle = zs_malloc(zram->mem_pool, PAGE_SIZE,
 			   GFP_NOIO | __GFP_NOWARN |
 			   __GFP_HIGHMEM | __GFP_MOVABLE, page_to_nid(page));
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

