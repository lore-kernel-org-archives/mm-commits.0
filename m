Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381542;
	b=sVTjBGoeyoIAapnDKIbgDUrilTZ38wqHKPYJdEkfPnRbrBHiv8Vc37NNSYcgVpfJt6OE
	 D7oIZ1lieszXEwGkm/SkUc6sTIXW+mE+M1fEN6yUkE4SADfwFql4OAW2sTm0eyzU5WWXn
	 ST0DugTTP/0uqciJt90GX4MgUMKqBk/KmGpgw2p+EYhRaRYyvPyMHgtJwsKM4UZy7ILSM
	 en3hOBD0HGlcARrXndx5T2bKoj5nXbcgwy7Jl7DELs+hLP3MCwlHajxroeX09B/BuMpGy
	 P2OMEFCh9zlgV0dtgx/JMwjuJT3wH1moZNdaFe67JXHVzZClMS414aIUg6L9JEKvFQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381542;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aJXvoa7ZQwAkzNmlJdrTi/SH5zOuKX4f03KQoqLX5r8=;
	b=xcGykmUQxJtQCaO5OERy0uep5YgXtKHfaKiHyMW1jtBkLyE8C2caEr7jDspIjLJMIFFB
	 y2ng2ooomOvAOq+0b2YPedVJKH9DqhMqVtlCaAC0rqJmK1sjE00S8WJI/uvIMxMbJT6b3
	 HiCKCZFnJdUtJBIn5yLFQe3uYtk1iXJXa+24k1wnAdswWWQgzb0mHM12JFMGYo+WeBR0k
	 YhBbziYySILmf/qjRNVs3U6Vt5x/wNPhgbJQ38gF8WyWs1V4ukWSW2soVlJ44b8IQh2GP
	 zatcOqWevBsOXGTznKH4LSfkTQvAdAbaM9a6Vwuqyw9CoZ/p5TNol5AEoM0VUqdDVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PumcbpLf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37096606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PumcbpLf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C941F00936;
	Wed, 16 Dec 2026 00:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381542;
	bh=aJXvoa7ZQwAkzNmlJdrTi/SH5zOuKX4f03KQoqLX5r8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=PumcbpLfo1zsbe1Ep/UvLCcjOJnAV8tBCx6vMycaE01xSlcyLEfL2tqu/H3dOeUZ3
	 Isg49i17Yb5mHcx3+wEwnawwtXPD6V6Gxb9YOIqAIpR6AJMBZJy8J5x2wm/fpAOIcR
	 LJTgpLBjTqQrq98IkAMr7psXDpxkyChxbnRiyvQc=
Date: Tue, 15 Dec 2026 16:39:01 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,surenb@google.com,shakeel.butt@linux.dev,rppt@kernel.org,
	ridong.chen@linux.dev,qi.zheng@linux.dev,paulmck@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,kasong@tencent.com,hannes@cmpxchg.org,
	david@kernel.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,axelrasmussen@google.com,max.kellermann@ionos.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123135200.4086519-3-max.kellermann@ionos.com>
References: <20261123135200.4086519-3-max.kellermann@ionos.com>
Subject: [merged mm-stable] mm-vmscan-move-code-to-lru_gen_adddel_memcg.patch removed from -mm tree
Message-Id: <20261216003902.01C941F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmscan: move code to lru_gen_{add,del}_memcg()
has been removed from the -mm tree.  Its filename was
     mm-vmscan-move-code-to-lru_gen_adddel_memcg.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Max Kellermann <max.kellermann@ionos.com>
Subject: mm/vmscan: move code to lru_gen_{add,del}_memcg()
Date: Mon, 23 Nov 2026 14:51:57 +0100

Preparation for the following patch that adds tail caching.

For simplicity, hlist_nulls_del_init_rcu() is now always used, which is
also valid during rotation, because the entry is immediately reinserted
under `memcg_lru.lock`.

Link: https://patch.msgid.link/20261123135200.4086519-3-max.kellermann@ionos.com
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Ridong Chen <ridong.chen@linux.dev>

 mm/vmscan.c |   28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

--- a/mm/vmscan.c~mm-vmscan-move-code-to-lru_gen_adddel_memcg
+++ a/mm/vmscan.c
@@ -4712,6 +4712,26 @@ enum {
 	MEMCG_LRU_YOUNG,
 };
 
+static void lru_gen_add_memcg(struct lru_gen_memcg *memcg_lru,
+			      struct lru_gen_folio *lrugen,
+			      int gen, int bin)
+{
+	struct hlist_nulls_head *head = &memcg_lru->fifo[gen][bin];
+
+	lockdep_assert_held(&memcg_lru->lock);
+
+	hlist_nulls_add_tail_rcu(&lrugen->list, head);
+}
+
+static void lru_gen_del_memcg(struct lru_gen_memcg *memcg_lru,
+			      struct lru_gen_folio *lrugen,
+			      int gen)
+{
+	lockdep_assert_held(&memcg_lru->lock);
+
+	hlist_nulls_del_init_rcu(&lrugen->list);
+}
+
 static void lru_gen_rotate_memcg(struct lruvec *lruvec, int op)
 {
 	int seg;
@@ -4738,8 +4758,8 @@ static void lru_gen_rotate_memcg(struct
 	WRITE_ONCE(lruvec->lrugen.seg, seg);
 	WRITE_ONCE(lruvec->lrugen.gen, new);
 
-	hlist_nulls_del_rcu(&lruvec->lrugen.list);
-	hlist_nulls_add_tail_rcu(&lruvec->lrugen.list, &pgdat->memcg_lru.fifo[new][bin]);
+	lru_gen_del_memcg(&pgdat->memcg_lru, &lruvec->lrugen, old);
+	lru_gen_add_memcg(&pgdat->memcg_lru, &lruvec->lrugen, new, bin);
 
 	pgdat->memcg_lru.nr_memcgs[old]--;
 	pgdat->memcg_lru.nr_memcgs[new]++;
@@ -4770,7 +4790,7 @@ void lru_gen_online_memcg(struct mem_cgr
 
 		lruvec->lrugen.gen = gen;
 
-		hlist_nulls_add_tail_rcu(&lruvec->lrugen.list, &pgdat->memcg_lru.fifo[gen][bin]);
+		lru_gen_add_memcg(&pgdat->memcg_lru, &lruvec->lrugen, gen, bin);
 		pgdat->memcg_lru.nr_memcgs[gen]++;
 
 		spin_unlock_irq(&pgdat->memcg_lru.lock);
@@ -4793,7 +4813,7 @@ void lru_gen_release_memcg(struct mem_cg
 
 		gen = lruvec->lrugen.gen;
 
-		hlist_nulls_del_init_rcu(&lruvec->lrugen.list);
+		lru_gen_del_memcg(&pgdat->memcg_lru, &lruvec->lrugen, gen);
 		pgdat->memcg_lru.nr_memcgs[gen]--;
 
 		if (!pgdat->memcg_lru.nr_memcgs[gen] && gen == get_memcg_gen(pgdat->memcg_lru.seq))
_

Patches currently in -mm which might be from max.kellermann@ionos.com are


