Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381369;
	b=ffx2S2orBqM9TweDkjl9eR3VX/MAaA6SzFjh/g/y1UmcJOzK2XjKwItbvpylUE2B7QjP
	 mkilGebx1qlK33XpdAU/ERijQ/IJEkwfKggacn4g9FpwaWIldoq+FFO1NCwkpGoWqpMfv
	 UMjanYZsf1ZCL3R1r9CyLwwDGSmKFIre5zo6nfWjSydCX1xI3+Na34eJtiR+SVWKS6KWR
	 xmXbaj//xnwJddMxtwEj1gk4cMyavvqk0o+vU4nPsbnbBQIB3hrvHnqmRyICRM0Zvf8f8
	 bIJGXbU0HwwMhWC5oSg+1XVQdrXCb23x/4kgiMyjdELlI4nqe7cvEa39HMgXNMGv7EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381369;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qBXUMpOdrcXBSsZjHSNqT8lcJnJ4F4hNyRndYhtTIkA=;
	b=BggImrU0idd3SnSImc/gCXGPpJcyfa1h9mVXTd/ztjSq0wcdG+JOUjtj6zVY0DZpKYY7
	 GEuKIh+T9e0Uu4/gwpW6nmhCXtg5YrZ3ONa/EcMsCfMzzhAw5k3Ejw4p323zQ96FH6kEN
	 PgeC+Rl0eOpmdI9Z5oWevravX+85UIhtjcqZkysl3bG2maxNLQ6kEpVTWbYHTi/Fa0saJ
	 dJ/mrxSuI7FPfOGGRXX8XmYtoCj88eHFTNKanQ46TLtCrfgHHfPkx8QD1U5/kfPHm/w2H
	 CcMJMeYHKd1JNN7rHRGQTqcBaK9mvOBLfWKPitJvSb5H96e3bIOLL821gaY/PyP52Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cdA+XcVL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E022F606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cdA+XcVL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFD4A1F00936;
	Wed, 16 Dec 2026 00:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381368;
	bh=qBXUMpOdrcXBSsZjHSNqT8lcJnJ4F4hNyRndYhtTIkA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=cdA+XcVLE5IAn/0g8Bkp6/ISwUu7wazR3sMuLTGOhM8/eAzpV4k8vQ7q4duYdAgKS
	 73cjVdZSlSrwqp+kVrLas1I2bMjOn4y01PkX5XtA8yfhgJMt1vB++Rvxo+dWMeOm1V
	 G7HsGER0z3JLJjGCcgEIYXXCo2yOpH4kKqdOBykA=
Date: Tue, 15 Dec 2026 16:36:08 -0800
To: mm-commits@vger.kernel.org,zhuhui@kylinos.cn,zhangbo56@xiaomi.com,
	yuanchu@google.com,weixugc@google.com,wangzicheng@honor.com,
	surenb@google.com,sidchintamaneni@gmail.com,shakeel.butt@linux.dev,
	rppt@kernel.org,ridong.chen@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,
	liuxiang.277@bytedance.com,lianux.mm@gmail.com,liam@infradead.org,
	kunwu.chan@gmail.com,kasong@tencent.com,hui.zhu@linux.dev,hannes@cmpxchg.org,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,lyugaofei@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114200803.23129-11-baohua@kernel.org>
References: <20261114200803.23129-11-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-run-aging-when-pages-are-rare-outside-the-youngest-gen.patch removed from -mm tree
Message-Id: <20261216003608.AFD4A1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: run aging when pages are rare outside the youngest gen
has been removed from the -mm tree.  Its filename was
     mm-mglru-run-aging-when-pages-are-rare-outside-the-youngest-gen.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Gaofei Lyu <lyugaofei@xiaomi.com>
Subject: mm/mglru: run aging when pages are rare outside the youngest gen
Date: Sun, 15 Nov 2026 04:07:57 +0800

Run aging when the total number of pages outside the youngest generation
across both types falls below 1/MAX_NR_GENS of the number of pages in the
youngest generation.  For extreme swappiness values such as 1 and 200,
also consider the balance of the corresponding type.

This improves reclaim efficiency, especially at extreme swappiness values,
while reducing system time.

To avoid the overhead of aging, we only allow imbalance-based aging when
the reclaim priority is low enough that we might reclaim the youngest
generation.

[baohua@kernel.org: cleanup, per Kairu]
  Link: https://patch.msgid.link/20261116042556.42111-1-baohua@kernel.org
Link: https://patch.msgid.link/20261114200803.23129-11-baohua@kernel.org
Signed-off-by: Gaofei Lyu <lyugaofei@xiaomi.com>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Barry Song (Xiaomi) <baohua@kernel.org>
Reviewed-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: <hui.zhu@linux.dev>
Cc: Kunwu Chan <kunwu.chan@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: wang lian <lianux.mm@gmail.com>
Cc: <liuxiang.277@bytedance.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hui Zhu <zhuhui@kylinos.cn>
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

 mm/vmscan.c |   43 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

--- a/mm/vmscan.c~mm-mglru-run-aging-when-pages-are-rare-outside-the-youngest-gen
+++ a/mm/vmscan.c
@@ -2743,6 +2743,8 @@ static bool should_clear_pmd_young(void)
 #define get_memcg_gen(seq)	((seq) % MEMCG_NR_GENS)
 #define get_memcg_bin(bin)	((bin) % MEMCG_NR_BINS)
 
+#define AGING_PRIORITY	(DEF_PRIORITY / 2)
+
 static int get_swappiness(struct lruvec *lruvec, struct scan_control *sc)
 {
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
@@ -4782,7 +4784,7 @@ static int scan_folios(unsigned long nr_
 	 */
 	if (sc->priority == DEF_PRIORITY)
 		seq = lrugen->max_seq - MIN_NR_GENS;
-	else if (sc->priority > DEF_PRIORITY / 2)
+	else if (sc->priority > AGING_PRIORITY)
 		seq = lrugen->max_seq - 1;
 	else
 		seq = lrugen->max_seq;
@@ -5075,6 +5077,39 @@ retry:
 	return scanned;
 }
 
+static bool lru_gen_imbalanced(struct lruvec *lruvec, struct scan_control *sc,
+		int swappiness)
+{
+	struct lru_gen_folio *lrugen = &lruvec->lrugen;
+	unsigned long youngest = 0, old = 0;
+	DEFINE_MAX_SEQ(lruvec);
+	DEFINE_MIN_SEQ(lruvec);
+	int type;
+
+	if (sc->priority > AGING_PRIORITY)
+		return false;
+
+	/*
+	 * Round up or down corner swappiness, to balance the heavy biased
+	 * type better
+	 */
+	if (swappiness == MIN_SWAPPINESS + 1)
+		swappiness = MIN_SWAPPINESS;
+	else if (swappiness == MAX_SWAPPINESS)
+		swappiness = MAX_SWAPPINESS + 1;
+
+	for_each_evictable_type(type, swappiness) {
+		unsigned long seq;
+
+		youngest += lruvec_gen_size(lrugen, type, max_seq);
+		for (seq = min_seq[type]; seq < max_seq; seq++)
+			old += lruvec_gen_size(lrugen, type, seq);
+	}
+
+	/* the vast majority of pages sit in the youngest gen */
+	return youngest > old * MAX_NR_GENS;
+}
+
 static bool should_run_aging(struct lruvec *lruvec, unsigned long max_seq,
 			     struct scan_control *sc, int swappiness)
 {
@@ -5089,7 +5124,11 @@ static bool should_run_aging(struct lruv
 		return false;
 
 	/* better to run aging even though eviction is still possible */
-	return evictable_min_seq(min_seq, swappiness) + MIN_NR_GENS == max_seq;
+	if (evictable_min_seq(min_seq, swappiness) + MIN_NR_GENS == max_seq)
+		return true;
+
+	/* run aging when folios outside the youngest gen are rare */
+	return lru_gen_imbalanced(lruvec, sc, swappiness);
 }
 
 static void lru_gen_prepare_scan(struct lruvec *lruvec, struct scan_control *sc,
_

Patches currently in -mm which might be from lyugaofei@xiaomi.com are


