Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771994;
	b=T1WRq9RX+WyCZJH5aSjyOIU5nNtKnvr7o3k81KBbF6FMEyVy1YSLE+QNfprbi9oHrxWB
	 afUIeRXeFSFZOybt3zuIdCDUlS1gT1suKX8Hdwx5GBkOvKMHdGSAp/P8K1sNN40DMWSJI
	 9DHOizA0FdhZNAOdrQShzwfpSKC32TrKDxD4AmCoFkf3mUFxlBOG/gInekOExJOPxCgI+
	 uHj6HELVVjTbfvayuMSK6R/+g3kLE0iG+VuBAGOTzu+B7oIpQqfeFRzoLvfKJd2xLK6i7
	 AriuUrxWZioKL3nsBd+MLcR2Y7LQQUiMPiy66GFdw1J0/wGExtvnAwblw3GLLDYsNzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771994;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=AKwkn+IyEAV+XIsjAKRXHFINsw3hVilbUz9CVmacyPM=;
	b=bw5tI4+NVJ7SVauMgCOXhcJBp6D/jOhaMYj7sk+XAGvx66bjFHMXO3R/eJTU2LJalpiq
	 kOEVCmL7xIK79c/khVqjKLTMoERkS/kMaiRAX2qLCaoMLwkwiJVzwOwannv/jB68SXaAA
	 5BGwc5P5/Q/CRPh1yN9AgDKJOC7dJF5e8Ml3LJgSxyLPQ1IpmvVvooMdOk5h1DxRBEBXE
	 57G3e7trO2L9+zPNy/mYrQltnIw1dV3d3kdMUBiMTvr5+S3L04lfKtJhAyQQVNbdaB2DE
	 XF26dvEHVFLZZXiPo/ox2G3YiobaglU1GArDmejPrDHuJ7J2rccXT0oQIzQJZJpM1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fI2l+VL9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998D5606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 23:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fI2l+VL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCDA1F0092B;
	Tue,  8 Dec 2026 23:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796771994;
	bh=AKwkn+IyEAV+XIsjAKRXHFINsw3hVilbUz9CVmacyPM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fI2l+VL9X2YrvP9jz2+Oo8VLvnqM5RzQJo/xxviB1YBV20+jhEUtZ+cteQkVu2FtL
	 7DFAA/UItPq7g+rpvfNicd3noh978Ak4X1yhmRMGLeGHU2Ff+th5qqmoldirD9ne4/
	 MCTOGBxPlBzzM+XKjxPxF47/H+EYHVQLA977jOgE=
Date: Tue, 08 Dec 2026 15:19:53 -0800
To: mm-commits@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,nphamcs@gmail.com,muchun.song@linux.dev,
	mhocko@kernel.org,kasong@tencent.com,harry@kernel.org,hannes@cmpxchg.org,
	chrisl@kernel.org,yosry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
References: <20261208222554.1468689-1-yosry@kernel.org>
Subject: + mm-zswap-rename-mem_cgroup_zswap_writeback_enabled.patch added to mm-new branch
Message-Id: <20261208231954.0DCDA1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: zswap: rename mem_cgroup_zswap_writeback_enabled()
has been added to the -mm mm-new branch.  Its filename is
     mm-zswap-rename-mem_cgroup_zswap_writeback_enabled.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-zswap-rename-mem_cgroup_zswap_writeback_enabled.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Yosry Ahmed <yosry@kernel.org>
Subject: mm: zswap: rename mem_cgroup_zswap_writeback_enabled()
Date: Tue, 08 Dec 2026 22:25:53 +0000

In preparation for adding a folio_*() variant, shorten the already long
name by replacing the mem_cgroup_*() prefix with memcg_*().

No functional change intended.

Link: https://patch.msgid.link/20261208222554.1468689-1-yosry@kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>

 include/linux/memcontrol.h |    4 ++--
 mm/memcontrol.c            |    2 +-
 mm/page_io.c               |    2 +-
 mm/zswap.c                 |    8 ++++----
 4 files changed, 8 insertions(+), 8 deletions(-)

--- a/include/linux/memcontrol.h~mm-zswap-rename-mem_cgroup_zswap_writeback_enabled
+++ a/include/linux/memcontrol.h
@@ -1954,7 +1954,7 @@ static inline void mem_cgroup_calculate_
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
-bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1968,7 +1968,7 @@ static inline void obj_cgroup_uncharge_z
 					     size_t size)
 {
 }
-static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
+static inline bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 {
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
--- a/mm/memcontrol.c~mm-zswap-rename-mem_cgroup_zswap_writeback_enabled
+++ a/mm/memcontrol.c
@@ -6433,7 +6433,7 @@ void obj_cgroup_uncharge_zswap(struct ob
 	rcu_read_unlock();
 }
 
-bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
+bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 {
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	if (!zswap_is_enabled())
--- a/mm/page_io.c~mm-zswap-rename-mem_cgroup_zswap_writeback_enabled
+++ a/mm/page_io.c
@@ -252,7 +252,7 @@ int swap_writeout(struct swap_io_ctx *ct
 	}
 
 	rcu_read_lock();
-	if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
+	if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
 		rcu_read_unlock();
 		folio_mark_dirty(folio);
 		return AOP_WRITEPAGE_ACTIVATE;
--- a/mm/zswap.c~mm-zswap-rename-mem_cgroup_zswap_writeback_enabled
+++ a/mm/zswap.c
@@ -938,7 +938,7 @@ static bool zswap_compress(struct folio
 	 */
 	if (comp_ret) {
 		rcu_read_lock();
-		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
+		if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
 			rcu_read_unlock();
 			goto unlock;
 		}
@@ -1285,7 +1285,7 @@ static unsigned long zswap_shrinker_scan
 	struct blk_plug plug;
 
 	if (!zswap_shrinker_enabled ||
-			!mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
+			!memcg_zswap_writeback_enabled(sc->memcg)) {
 		sc->nr_scanned = 0;
 		return SHRINK_STOP;
 	}
@@ -1313,7 +1313,7 @@ static unsigned long zswap_shrinker_coun
 	unsigned long nr_backing, nr_stored, nr_freeable, nr_disk_swapins_cur,
 		nr_remain;
 
-	if (!zswap_shrinker_enabled || !mem_cgroup_zswap_writeback_enabled(memcg))
+	if (!zswap_shrinker_enabled || !memcg_zswap_writeback_enabled(memcg))
 		return 0;
 
 	/*
@@ -1405,7 +1405,7 @@ static int shrink_memcg(struct mem_cgrou
 	int nid, shrunk = 0, scanned = 0;
 	struct blk_plug plug;
 
-	if (!mem_cgroup_zswap_writeback_enabled(memcg))
+	if (!memcg_zswap_writeback_enabled(memcg))
 		return -ENOENT;
 
 	/*
_

Patches currently in -mm which might be from yosry@kernel.org are

mm-zswap-rename-mem_cgroup_zswap_writeback_enabled.patch
mm-zswap-add-folio_memcg_zswap_writeback_enabled.patch

