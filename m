Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794974;
	b=umvlkD5VF0ajSSVfHyqQofPfhxM7gu6M1THbQ1NppilqYMWoi1FAko+Mf+ZJIy6064YA
	 E3cGz22dOHnQeYlFWM7t2t3iNfi9IznjHAh81hyvWC50gNthDbPfUfyMmmt79RS8F0oJu
	 4RZsWIBkZiZQSWYeN9ewO7VPn4yVtv4tqBqVX/08BHCZJHUqlrac4B1WoEGpBgGJfS+ig
	 koGUML8to4b/rj/7P4+WLce3aZATf5aeyK9+D94K3g5sSwvQ52Tf3pDqezibmXIgzEJbI
	 jWuF2nZI3EL5kdRD/I8i6ogOcdpVU3xNLkE2ioplj2vsKY4+4V86I3Wlh+hPDktsk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794974;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Md81lrzZP8Vu/BKNeOz79UH+m89hZRiSNoRP3FVjSKk=;
	b=ypQWcAPEyVNjnMxzcVXqEqgiEEAKBoRI4lvF7BXqdtVPcxW1Utuf9Gv0yj+8pXKrmD/g
	 R6675maG3QPPur8F4ZtMsKWzLaoTSSkPngeHwjoJHT8YQ6RVDwVBHPnsvRgmU0VFJ/rgd
	 w/pfz8UhU52V/FF7vB/tYYmjofzDAp6QcUrmCF8YxjE5mVATrWRy4iJLyFIdHR6erDQ9a
	 4JmS3m7pdobqks4SPoT4o9MvrQXPtg6AgTE+lCb6MV/DXy4A0vNxixUcZxM7a7xToaVa3
	 L8ZfSQArbsi0L/4FRq6E5LSlY2lZGS8AaCHYPF97rEYjDq0MibXHATB6DDTFnXh7okw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cU39u255;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB72E606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cU39u255
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A441F0092B;
	Wed,  9 Dec 2026 05:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794974;
	bh=Md81lrzZP8Vu/BKNeOz79UH+m89hZRiSNoRP3FVjSKk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=cU39u255d1DSI6h2YHDDisjdUOMPpsZoi0eZP0OxfGMXH520WnFWGEjRQUt2nV4xK
	 0+KbKfHFTnVMD5264rfnqxb/3e4tcKB0qxiaVxtSNgmLa8R1Q67En+WpEM5xyMwN6O
	 awK+SVo8m8S1tGxGLGk3sGOmJyo2SXEPm19I5n2E=
Date: Tue, 08 Dec 2026 21:42:54 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,nphamcs@gmail.com,
	kasong@tencent.com,hch@lst.de,hannes@cmpxchg.org,chrisl@kernel.org,
	chengming.zhou@linux.dev,alex@ghiti.fr,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261007153507.50715-3-alex@ghiti.fr>
References: <20261007153507.50715-3-alex@ghiti.fr>
Subject: [merged mm-stable] mm-zswap-plug-the-writeback-io-of-an-lru-walk.patch removed from -mm tree
Message-Id: <20261209054254.A4A441F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/zswap: plug the writeback IO of an LRU walk
has been removed from the -mm tree.  Its filename was
     mm-zswap-plug-the-writeback-io-of-an-lru-walk.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Alexandre Ghiti <alex@ghiti.fr>
Subject: mm/zswap: plug the writeback IO of an LRU walk
Date: Wed, 07 Oct 2026 17:34:44 +0200

zswap writeback only appends an entry to the pending bio when its slot
directly follows the previous one, and submits the pending bio
otherwise.

Plug the LRU walk so that the block layer can merge what the batch
cannot.

Kernel build (defconfig, -j4) in a 600M memory.max cgroup with the zswap
shrinker enabled, swapping to an NVMe partition with iocost enabled. It
runs alone, and next to a sibling fio random writer with 10 times its
io.weight so that iocost throttles it. Mean +- stddev, counters from the
build's cgroup:

Alone:

                                unplugged       plugged
  build time (s)                1061 +- 2     1057 +- 2   -0.4%
  write requests (k)            622 +- 34     579 +- 21   -6.8%
  pages per write request    1.30 +- 0.02  1.36 +- 0.05   +4.9%
  iocost debt (s)             14.0 +- 2.5   11.0 +- 1.7   -21.6%
  iocost wait (s)              7.7 +- 1.8    7.1 +- 1.1   -7.9%
  IO full pressure (s)        18.3 +- 1.4   17.5 +- 1.3   -4.5%

Next to the writer:

                                unplugged       plugged
  build time (s)               2188 +- 45    2104 +- 75   -3.8%
  write requests (k)            594 +- 21     567 +- 24   -4.6%
  pages per write request    1.30 +- 0.01  1.35 +- 0.02   +3.6%
  iocost debt (s)               648 +- 22     645 +- 29   -0.5%
  iocost wait (s)               624 +- 23     633 +- 29   +1.5%
  IO full pressure (s)          615 +- 31     550 +- 44   -10.6%

Link: https://patch.msgid.link/20261007153507.50715-3-alex@ghiti.fr
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Chris Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>

 mm/zswap.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/mm/zswap.c~mm-zswap-plug-the-writeback-io-of-an-lru-walk
+++ a/mm/zswap.c
@@ -20,6 +20,7 @@
 #include <linux/spinlock.h>
 #include <linux/types.h>
 #include <linux/atomic.h>
+#include <linux/blkdev.h>
 #include <linux/swap_ops.h>
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
@@ -1278,6 +1279,7 @@ static unsigned long zswap_shrinker_scan
 		.encountered_page_in_swapcache = &encountered_page_in_swapcache,
 	};
 	unsigned long shrink_ret;
+	struct blk_plug plug;
 
 	if (!zswap_shrinker_enabled ||
 			!mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
@@ -1285,10 +1287,12 @@ static unsigned long zswap_shrinker_scan
 		return SHRINK_STOP;
 	}
 
+	blk_start_plug(&plug);
 	shrink_ret = list_lru_shrink_walk(&zswap_list_lru, sc, &shrink_memcg_cb,
 		&ctl);
 
 	swap_write_submit(&ctl.io_ctx);
+	blk_finish_plug(&plug);
 
 	if (encountered_page_in_swapcache)
 		return SHRINK_STOP;
@@ -1396,6 +1400,7 @@ static int shrink_memcg(struct mem_cgrou
 {
 	struct zswap_shrink_ctl ctl = {};
 	int nid, shrunk = 0, scanned = 0;
+	struct blk_plug plug;
 
 	if (!mem_cgroup_zswap_writeback_enabled(memcg))
 		return -ENOENT;
@@ -1407,6 +1412,7 @@ static int shrink_memcg(struct mem_cgrou
 	if (memcg && !mem_cgroup_online(memcg))
 		return -ENOENT;
 
+	blk_start_plug(&plug);
 	for_each_node_state(nid, N_NORMAL_MEMORY) {
 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
 
@@ -1416,6 +1422,7 @@ static int shrink_memcg(struct mem_cgrou
 	}
 
 	swap_write_submit(&ctl.io_ctx);
+	blk_finish_plug(&plug);
 
 	/* Nothing was scanned: every LRU under @memcg was empty. */
 	if (!scanned)
_

Patches currently in -mm which might be from alex@ghiti.fr are


