Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794929;
	b=NleJIUPRfKnq+NOIaYDG854tMkVcR37wqwAD80E0flTpaZ+KZwPc5XUYZt+TDkneRh9k
	 1DWgHEKrc6DiHGzXodjbhci2zMG06sbj0QVljCoooTL0kLYDy4DlzOj9MpKE9M7zD9bV6
	 viZWyOd1Vqm73otdBpDA7oQ20Uw24pDGqcWhzN2aUXlmNL1v7Qsqtn7Zfm9JY934NA7ko
	 71Oh75Bbf5ilFN0jiW3ar/X5eKQKlIvgs5JOc1c9Pf6UxqkcnBIg4xL4nJN4RqNSIgyXU
	 D5ZW7sHWtPs0U+2oMz10irieucwJdyoT0tZSgYBWtnofDoz1FaZYecTsJGqCci0afAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794929;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=iDGqIVeWtRJxYw5KAyhnfme6S2Z0gqjz0xLi+E+fdt0=;
	b=rIF/GgDAzfFW+2S17jwDPkJHadXG/CpAOQZAC4RnkplC40YO/JFM+CLYQ/nVOjBwdEQp
	 vWvYZ2fZRQB6tebkJdikVpfJq51t/PAVgut3SdP5F4vi8sImgSh0s0hWnoO6ItwLvJhVR
	 BOwhAe3JGx+WNqFF0mFty41AygsNwE8evEKDE1YpweaGcKDaRhkp36i+tS1l26Tutkbw7
	 P07IrYNsggptcCJPp9fjuimucGkcCoB6x6Kr0SCy81M47KVVl2n2LuU/jRw5kw5S9yLah
	 3Hqcjc4Eeu1+56leE/I5X8iS1gNTXnAq4crJK8M4Zvefmhcu4h3m/+OQ+Q10TTtZOdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gkjZECPx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93216606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gkjZECPx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C5B1F0092B;
	Wed,  9 Dec 2026 05:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794929;
	bh=iDGqIVeWtRJxYw5KAyhnfme6S2Z0gqjz0xLi+E+fdt0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gkjZECPx+N1rxGaGcgna3YNVConi2XCDu9OxLmGqlq93u6GBwlc+FEkVhRiXwRN3Y
	 7xpYpQBScs/R2OVgc+xotCv7SjPOKK5+TRD4j5tflJqWjVBtEzgVdPZD3gzhRZD6ZN
	 sGOP4irjLxhQZynpEyBPvZLz40KjpfBCJHwQNuk0=
Date: Tue, 08 Dec 2026 21:42:08 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,shakeel.butt@linux.dev,rlmenge@gmail.com,
	qi.zheng@linux.dev,mhocko@kernel.org,ljs@kernel.org,kasong@tencent.com,
	hargar@linux.microsoft.com,hannes@cmpxchg.org,david@kernel.org,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,apais@microsoft.com,sidchintamaneni@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261026202313.63122-2-sidchintamaneni@gmail.com>
References: <20261026202313.63122-2-sidchintamaneni@gmail.com>
Subject: [merged mm-stable] mm-multi-gen-lru-use-mem_cgroup_lruvec-in-get_lruvec.patch removed from -mm tree
Message-Id: <20261209054209.32C5B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: multi-gen LRU: use mem_cgroup_lruvec() in get_lruvec()
has been removed from the -mm tree.  Its filename was
     mm-multi-gen-lru-use-mem_cgroup_lruvec-in-get_lruvec.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: mm: multi-gen LRU: use mem_cgroup_lruvec() in get_lruvec()
Date: Mon, 26 Oct 2026 20:23:12 +0000

Patch series "mm: multi-gen LRU: replace get_lruvec() with
mem_cgroup_lruvec()", v2.

This series cleans up MGLRU's get_lruvec() helper in mm/vmscan.c.

Patch 1 updates get_lruvec() to delegate to mem_cgroup_lruvec() rather
than returning &pgdat->__lruvec directly when memcg is disabled on the
kernel command line.

Patch 2 removes get_lruvec() completely and replaces all 15 call sites
with mem_cgroup_lruvec().


This patch (of 2):

The patch was initially developed to address a possible NULL reference
[1].

Andrew Morton reported that get_lruvec() has the same problem as
lru_gen_shrink_node(): when memcg is disabled on the command line
(cgroup_disable=memory), it returns &pgdat->__lruvec directly and so
bypasses the initialization of lruvec->pgdat.  The MGLRU debugfs interface
calls get_lruvec(), then dereferences the pgdat pointer in
lru_gen_seq_show() and other paths, so these can hit the same NULL
dereference.

In practice, we found that this cannot happen, as all callers of
get_lruvec() run after kswapd_init() has initialized pgdat->__lruvec.pgdat
on every N_MEMORY node.  Therefore, this is not a runtime bug.

However, it would still be good to clean up get_lruvec() by removing the
MGLRU-specific code and having it delegate directly to
mem_cgroup_lruvec().

Link: https://lore.kernel.org/20261026202313.63122-1-sidchintamaneni@gmail.com
Link: https://patch.msgid.link/20261026202313.63122-2-sidchintamaneni@gmail.com
Link: https://lore.kernel.org/linux-mm/20261017050928.128582-2-sidchintamaneni@gmail.com/ [1]
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Yu Zhao <yuzhao@google.com>
Cc: <apais@microsoft.com>
Cc: <rlmenge@gmail.com>

 mm/vmscan.c |   15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

--- a/mm/vmscan.c~mm-multi-gen-lru-use-mem_cgroup_lruvec-in-get_lruvec
+++ a/mm/vmscan.c
@@ -2866,20 +2866,9 @@ static struct lruvec *get_lruvec(struct
 {
 	struct pglist_data *pgdat = NODE_DATA(nid);
 
-#ifdef CONFIG_MEMCG
-	if (memcg) {
-		struct lruvec *lruvec = &memcg->nodeinfo[nid]->lruvec;
+	VM_WARN_ON_ONCE(!memcg && !mem_cgroup_disabled());
 
-		/* see the comment in mem_cgroup_lruvec() */
-		if (!lruvec->pgdat)
-			lruvec->pgdat = pgdat;
-
-		return lruvec;
-	}
-#endif
-	VM_WARN_ON_ONCE(!mem_cgroup_disabled());
-
-	return &pgdat->__lruvec;
+	return mem_cgroup_lruvec(memcg, pgdat);
 }
 
 static int get_swappiness(struct lruvec *lruvec, struct scan_control *sc)
_

Patches currently in -mm which might be from sidchintamaneni@gmail.com are


