Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942462;
	b=eHWh6WNipfiBlKE1YVsiHamA9H1uxbul8sg+9egP1rT/H7Dcoxw6A7TvwkegVmldxzc/
	 WngGskm4lBzezObC75Hi60e3aIdzWS5utqbs6TAj/bIfJOstZbbDWME6Roz1xLq4gyPOo
	 TdddhObxveLk3aVelaUC6xiIySM7+lmdz3I9wtD1Bnl652ePibsce9WzbKR0LyeVd+QDJ
	 fX0DttI6PU9pW1rYjZaVqJF1tLjDGRrKVydljbFduVEJCJjo2pBvXkmQT9AALxoXq3CZ3
	 Vs7gqx2L8hmHRhxRbRSF8WP2zLPsOk2dAsUy59RrEdJlqbYhp+cuJx6thEqA2GAIa3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942462;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=11Y4Kn3vgGT2pwpzpaaqzdfFVYq94LyRKI7Dk61Cm84=;
	b=ZjWBwH/p8etxAbLpsbisiN4UOAnhnLkTZNM4m9JIXdrQZeU4mFZPpkAsPmw0TsG6cd9k
	 WkbIMI1nU3gyP11ye9NG690Ip4Bxy2y7VSMi2PPzCGdzEUmQzQU3MXNwoG7BgEHBf43T7
	 bl5ZVlQu5Jm47pWus1/ftYTOanqlWe8Lxwk+vyvShafFFN3MGqUVebhmjFGG+x3iFsea8
	 Ct4mkIzTW3J6Fi1kyRDD+Re7M+mrFFxLnvNnMeHmMTUBUT/oxGF0NYbbczZgF/4uw/uo4
	 nYVAtLPlVx1O7PWUR6DhLPSxET0jQQnTXEmH/OjOXYUqNXjbrnlo0sAgihHYaCp/D7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZmrCiTAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73521606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZmrCiTAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0171F0092B;
	Thu, 10 Dec 2026 22:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942462;
	bh=11Y4Kn3vgGT2pwpzpaaqzdfFVYq94LyRKI7Dk61Cm84=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZmrCiTANQyumVBxOEJacbXiiexbmMXSh9QeKu7c1TjpyEPzZ6YkLUewn/uYFLT971
	 gsc9QjtHrK8CXNcw+6w1m8QrMiO8XTYltCdm/6T32sZ+uKk1FhfK7snIJZpRd7K0Da
	 K64UocYJrogyYg2OGrK6WM8a6Ra4iuxdXO85S6g8=
Date: Thu, 10 Dec 2026 14:41:01 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,nphamcs@gmail.com,
	minchan@kernel.org,hongfengchen@xiaomi.com,chenhongfeng0212@gmail.com,
	bgeffon@google.com,baohua@kernel.org,senozhatsky@chromium.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123054746.2579253-2-senozhatsky@chromium.org>
References: <20261123054746.2579253-2-senozhatsky@chromium.org>
Subject: [merged mm-stable] zsmalloc-free-a-zspages-pages-in-one-batch.patch removed from -mm tree
Message-Id: <20261210224102.3C0171F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zsmalloc: free a zspage's pages in one batch
has been removed from the -mm tree.  Its filename was
     zsmalloc-free-a-zspages-pages-in-one-batch.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zsmalloc: free a zspage's pages in one batch
Date: Mon, 23 Nov 2026 14:47:36 +0900

Patch series "zram: zsmalloc: speed up zspage free path", v3.

This is a followup on deferred zs_free() discussion [1].  We cannot do
deferred zs_free(), at least not on the zsmalloc side, due to the fact
that object handle is now stored in-place on the client side (zswap/zram
entry).  There is still a possibility for a speed up tho.  One is batching
of zspage's pages free.  The other one is moving zram stats into per-CPU
area (as was suggested by Hongfeng Chen), which reduces cache lines
bouncing in zram slot-free notification path.


This patch (of 2):

__free_frozen_pages() and dec_zone_page_state() take about 22% of the
profile [2].

Collect the pages of a multi-page zspage in a folio_batch and free
them with folios_put(), which takes the pcp lock once per run of
same-zone pages, and update NR_ZSPAGES once per such run as well
A zspage never has more pages than a folio_batch holds.

Single-page zspages, incompressible or power of 2 size classes, use
the current inline path.  There is nothing to batch there, and
folio_batch is not free, hence the batch path lives in its own
noinline function.

munmap() test:
                    next-20261119      v7.4-rc3
  256 MiB           -2.0% .. -4.1%     -4.4%
  1 GiB             -2.8% .. -4.4%     -3.8%

Link: https://lore.kernel.org/20261123054746.2579253-1-senozhatsky@chromium.org
Link: https://patch.msgid.link/20261123054746.2579253-2-senozhatsky@chromium.org
Link: https://lore.kernel.org/all/20261016120927.3191690-1-hongfengchen@xiaomi.com/ [1]
Link: https://lore.kernel.org/20261109105957.2577351-1-chenhongfeng0212@gmail.com [2]
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Hongfeng Chen <hongfengchen@xiaomi.com>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Barry Song <baohua@kernel.org>

 mm/zsmalloc.c |   52 ++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 46 insertions(+), 6 deletions(-)

--- a/mm/zsmalloc.c~zsmalloc-free-a-zspages-pages-in-one-batch
+++ a/mm/zsmalloc.c
@@ -43,6 +43,7 @@
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
 #include <linux/fs.h>
+#include <linux/folio_batch.h>
 #include <linux/workqueue.h>
 #include "zpdesc.h"
 
@@ -844,6 +845,44 @@ unlock:
 }
 
 /*
+ * Free the pages of a multi-page zspage in one go, see folios_put().
+ * Not inlined, so that the folio_batch is only set up (and, with
+ * CONFIG_INIT_STACK_ALL_ZERO, zero-filled) when there is something
+ * to batch.
+ */
+static noinline void free_page_chain(struct zpdesc *zpdesc)
+{
+	struct zone *zone = zpdesc_zone(zpdesc);
+	struct folio_batch fbatch;
+	int nr = 0;
+
+	static_assert(ZS_MAX_PAGES_PER_ZSPAGE <= FOLIO_BATCH_SIZE);
+
+	folio_batch_init(&fbatch);
+	do {
+		struct zpdesc *next = get_next_zpdesc(zpdesc);
+
+		VM_BUG_ON_PAGE(!zpdesc_is_locked(zpdesc), zpdesc_page(zpdesc));
+		reset_zpdesc(zpdesc);
+		zpdesc_unlock(zpdesc);
+
+		/* NR_ZSPAGES is per zone: one update per same-zone run */
+		if (unlikely(zpdesc_zone(zpdesc) != zone)) {
+			mod_zone_page_state(zone, NR_ZSPAGES, -nr);
+			zone = zpdesc_zone(zpdesc);
+			nr = 0;
+		}
+		nr++;
+
+		folio_batch_add(&fbatch, zpdesc_folio(zpdesc));
+		zpdesc = next;
+	} while (zpdesc);
+
+	mod_zone_page_state(zone, NR_ZSPAGES, -nr);
+	folios_put(&fbatch);
+}
+
+/*
  * Three free helpers, kept apart here:
  *
  * __free_zspage_lockless(): bare core; walks zpdescs and returns pages
@@ -861,21 +900,22 @@ unlock:
  */
 static inline void __free_zspage_lockless(struct zspage *zspage)
 {
-	struct zpdesc *zpdesc, *next;
+	struct zpdesc *zpdesc;
 
 	VM_BUG_ON(get_zspage_inuse(zspage));
 	VM_BUG_ON(zspage->fullness != ZS_INUSE_RATIO_0);
 
-	next = zpdesc = get_first_zpdesc(zspage);
-	do {
+	zpdesc = get_first_zpdesc(zspage);
+	if (get_next_zpdesc(zpdesc)) {
+		free_page_chain(zpdesc);
+	} else {
+		/* Single-page zspage, e.g. a huge object: nothing to batch */
 		VM_BUG_ON_PAGE(!zpdesc_is_locked(zpdesc), zpdesc_page(zpdesc));
-		next = get_next_zpdesc(zpdesc);
 		reset_zpdesc(zpdesc);
 		zpdesc_unlock(zpdesc);
 		zpdesc_dec_zone_page_state(zpdesc);
 		zpdesc_put(zpdesc);
-		zpdesc = next;
-	} while (zpdesc != NULL);
+	}
 
 	cache_free_zspage(zspage);
 }
_

Patches currently in -mm which might be from senozhatsky@chromium.org are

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

