Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381590;
	b=20luwhnOgocZm4XzMyxkXOUwvlj3MxqCEyHOD0OaHmAuL/O5KNy5qzOvFzHvdVcB0xIB
	 6PhOd6MS8K4M6Qn1mpjJOZD6ei0N9twmU7w3omBevJlCJUtCDsNjL1CF93rn2UIijFqVQ
	 D0aEwCW3GxzNM06l9AzF/QZ4/oJBVdWbL8u+SZ+PLAk7Ec9k3i0ZkIRV3AVAv78UehNYI
	 8BD5+P7WAf1/GcjOVZa4yiOL1CHqGqka6OujVeWABdEUwJzsCbP72Md9bwZJov11+/XRN
	 2Ank1AgD4alPMlNuyBVFj3+R95fbA9rw6ZpHO6Oq1/G8whF8Sdug2WHa2Qs8yyjfycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381590;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=2ktXJrpOVmuW86n+C9b+LmYu7V7O5M/lOdWTh4S+JGw=;
	b=Ny59axTx4FyEAjkDRae05dlOw+IRhcSw9TSHlBkrxy2PNbXDAGjj0FAXjptbj3yjV32F
	 JhOD6wCn+QBGEOL8AewmDMWBsJM2bM2V35UlIB0n8ogv3b7KFPz84+DvkPe1ul76SbAG5
	 aUgbo2/W+12f0E3UYVnBT85vnbEpM2RF9NxcUXXLmTbyLXg18ZrCiA/n0TZiRmmUfGgLf
	 7gEy4mhLa0Ak+2zMuY7V0okKxGn6oX7R9Oa1MaKh5WB9RaoU3kcu8B8b6L8sfOoiNp6DF
	 xkR9f+9+ivma2wDYyO4A2pTsPS4W0wSps8xtiZy4Y20yzq4MsHf2Z4eP0/2J7qoTP8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ap52xxFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40652606A321
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ap52xxFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09EA51F01567;
	Wed, 16 Dec 2026 00:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381590;
	bh=2ktXJrpOVmuW86n+C9b+LmYu7V7O5M/lOdWTh4S+JGw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ap52xxFcKG8akWJ8EZhYEYw3Hy1g9O9naubB4xoJn0/WPU2m/jqzt9qzuaFL4jk+c
	 HBSdATpJ46AiCdAIKDpPaD1BF9WtOWjBd2XqdE1iX/5KgNuBZAxABUXyrCvtxtASq5
	 EPCK534Q2tJ+24z+bm9YHZlcp2o5Xs+Pq5O7+2lM=
Date: Tue, 15 Dec 2026 16:39:49 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,nphamcs@gmail.com,muchun.song@linux.dev,
	mhocko@kernel.org,kasong@tencent.com,harry@kernel.org,hannes@cmpxchg.org,
	chrisl@kernel.org,yosry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
References: <20261208222554.1468689-2-yosry@kernel.org>
Subject: [merged mm-stable] mm-zswap-add-folio_memcg_zswap_writeback_enabled.patch removed from -mm tree
Message-Id: <20261216003950.09EA51F01567@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: zswap: add folio_memcg_zswap_writeback_enabled()
has been removed from the -mm tree.  Its filename was
     mm-zswap-add-folio_memcg_zswap_writeback_enabled.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Yosry Ahmed <yosry@kernel.org>
Subject: mm: zswap: add folio_memcg_zswap_writeback_enabled()
Date: Tue, 08 Dec 2026 22:25:54 +0000

A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
lock only across the call just to pass in folio_memcg() safely, which
leads to annoying to read error paths.

Add a folio_*() helper that takes in a folio and takes care of holding
the RCU read lock.

No functional change intended.

Link: https://patch.msgid.link/20261208222554.1468689-2-yosry@kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Reviewed-by: SJ Park <sj@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>

 include/linux/memcontrol.h |   11 +++++++++++
 mm/page_io.c               |    5 +----
 mm/zswap.c                 |    7 ++-----
 3 files changed, 14 insertions(+), 9 deletions(-)

--- a/include/linux/memcontrol.h~mm-zswap-add-folio_memcg_zswap_writeback_enabled
+++ a/include/linux/memcontrol.h
@@ -1953,6 +1953,12 @@ bool obj_cgroup_may_zswap(struct obj_cgr
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+
+static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
+{
+	guard(rcu)();
+	return memcg_zswap_writeback_enabled(folio_memcg(folio));
+}
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1971,6 +1977,11 @@ static inline bool memcg_zswap_writeback
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
 }
+
+static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
+{
+	return true;
+}
 #endif
 
 
--- a/mm/page_io.c~mm-zswap-add-folio_memcg_zswap_writeback_enabled
+++ a/mm/page_io.c
@@ -251,13 +251,10 @@ int swap_writeout(struct swap_io_ctx *ct
 		goto out_unlock;
 	}
 
-	rcu_read_lock();
-	if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
-		rcu_read_unlock();
+	if (!folio_memcg_zswap_writeback_enabled(folio)) {
 		folio_mark_dirty(folio);
 		return AOP_WRITEPAGE_ACTIVATE;
 	}
-	rcu_read_unlock();
 
 	__swap_writeout(ctx, folio);
 	return 0;
--- a/mm/zswap.c~mm-zswap-add-folio_memcg_zswap_writeback_enabled
+++ a/mm/zswap.c
@@ -937,12 +937,9 @@ static bool zswap_compress(struct folio
 	 * to the active LRU list in the case.
 	 */
 	if (comp_ret) {
-		rcu_read_lock();
-		if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
-			rcu_read_unlock();
+		if (!folio_memcg_zswap_writeback_enabled(folio))
 			goto unlock;
-		}
-		rcu_read_unlock();
+
 		comp_ret = 0;
 		dlen = PAGE_SIZE;
 		dst = kmap_local_folio(folio, index * PAGE_SIZE);
_

Patches currently in -mm which might be from yosry@kernel.org are


