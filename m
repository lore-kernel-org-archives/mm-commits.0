Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381336;
	b=JXUj+dqQYztrbrBTPiHhh3AVurZd7DhpXyQqvKoKEozdfJZAp0Koutfy8xhQN5yVWnPh
	 daCp29EOAekYqXYYkv0NVMoVZTmtoHRGH0llQWX17yb/bfXG79kpoSpqiPmObHbtY+P2D
	 i4pskIj9j8ZE5xh7OOaNCzqZ7Z4BBqBI9gNiORbLEXpR3aWYrcGtcWw5PtqHeCHX0yOyt
	 xlahx4UMSY4lhTcmGlgTOc00xcm7xiurDhXOxWsZb/sZOtRe6j+mGU3ke5dVOq9nyO61R
	 8NBxlBv+h8PveLLB1yepZnRWCGpDTGh3LCmwufGSExbtVpa8dmq81+gMIXFcLWq5s/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381336;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0cky4lFzoIF2Aa/d5xyuuvpUZFT55wgp+IXp5WCY/a4=;
	b=ayV6DgVMBczWDhiWqAS1u6lme+g8xwW6cyXUcPziHGVaUE33JItqnzn2x2bSCI48k6Nw
	 upZakTe+PU1F8SLbnzh/6rkQFpgeH9K5hZMg/UtU2UUk8PslvBd9PtzGVrAdYTaa5AIHT
	 6pBhlGpzUy9AO0KgC8D+6rtLW7baNe9QWWfhjrbZ2KYG3LJzqJ2VywgQG+O+0l0CQhqfR
	 k+32SynSOvQ/DnCXY49620XNbiUjGA9abC1WoX6xDpEmICFjnkOguQYwWekE45NMBZjfU
	 c0NvLNJdCkv3pfY/If5mgf/7EX4utZfeivcKCBaJEYetx3lIU+wJnjL+O0cmaztZ3lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KxawHLOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3A3606A324
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KxawHLOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE491F01562;
	Wed, 16 Dec 2026 00:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381335;
	bh=0cky4lFzoIF2Aa/d5xyuuvpUZFT55wgp+IXp5WCY/a4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=KxawHLOmZ1p7N2/qyB2RtiOw8B4tt7NE0whsnUZgwK2Kr4sI/kzTiJYt9dWcgzslB
	 D+jTl6Ucu/e5SdHT24TTnnJ+o9PD8VO958yfmstiVeSKU3ztxxSicwLW1kD1HJsmkb
	 RwrPC6/OQC9UHltCX3rGDHAG5skSQ6fl1vlx7Eos=
Date: Tue, 15 Dec 2026 16:35:35 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	shakeel.butt@linux.dev,rostedt@goodmis.org,roman.gushchin@linux.dev,
	ridong.chen@linux.dev,qi.zheng@linux.dev,muchun.song@linux.dev,
	mhocko@kernel.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,
	ljs@kernel.org,kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,
	david@fromorbit.com,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,axelrasmussen@google.com,chenridong@xiaomi.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104130817.849089-7-ridong.chen@linux.dev>
References: <20261104130817.849089-7-ridong.chen@linux.dev>
Subject: [merged mm-stable] mm-mglru-add-lruvec_gen_size-helper.patch removed from -mm tree
Message-Id: <20261216003535.9EE491F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: add lruvec_gen_size() helper
has been removed from the -mm tree.  Its filename was
     mm-mglru-add-lruvec_gen_size-helper.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ridong Chen <chenridong@xiaomi.com>
Subject: mm/mglru: add lruvec_gen_size() helper
Date: Wed, 04 Nov 2026 21:08:16 +0800

The number of pages of a given type in a generation is computed by
summing lrugen->nr_pages[gen][type][] over all zones and clamping each
per-zone counter to >= 0, since the counters are updated locklessly and
can transiently go negative. This loop is open-coded in
lruvec_evictable_size() and in the debugfs lru_gen output.

Add lruvec_gen_size() to compute it from a seq, and convert both users. 
Put it in mm/vmscan.h so that the vmscan tracepoints, which include that
header, can use it as well.  An upcoming tracepoint and the MGLRU
swappiness rework will also use it.

No functional change.

Link: https://patch.msgid.link/20261104130817.849089-7-ridong.chen@linux.dev
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Barry Song <baohua@kernel.org>
Reviewed-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Dave Chinner <david@fromorbit.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Ridong Chen <ridong.chen@linux.dev>

 mm/vmscan.c |   18 ++++++------------
 mm/vmscan.h |   16 ++++++++++++++++
 2 files changed, 22 insertions(+), 12 deletions(-)

--- a/mm/vmscan.c~mm-mglru-add-lruvec_gen_size-helper
+++ a/mm/vmscan.c
@@ -4195,18 +4195,15 @@ static void set_initial_priority(struct
 
 static unsigned long lruvec_evictable_size(struct lruvec *lruvec, int swappiness)
 {
-	int gen, type, zone;
+	int type;
 	unsigned long seq, total = 0;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 	DEFINE_MAX_SEQ(lruvec);
 	DEFINE_MIN_SEQ(lruvec);
 
 	for_each_evictable_type(type, swappiness) {
-		for (seq = min_seq[type]; seq <= max_seq; seq++) {
-			gen = lru_gen_from_seq(seq);
-			for (zone = 0; zone < MAX_NR_ZONES; zone++)
-				total += max(READ_ONCE(lrugen->nr_pages[gen][type][zone]), 0L);
-		}
+		for (seq = min_seq[type]; seq <= max_seq; seq++)
+			total += lruvec_gen_size(lrugen, type, seq);
 	}
 
 	return total;
@@ -5696,20 +5693,17 @@ static int lru_gen_seq_show(struct seq_f
 		seq = 0;
 
 	for (; seq <= max_seq; seq++) {
-		int type, zone;
+		int type;
 		int gen = lru_gen_from_seq(seq);
 		unsigned long birth = READ_ONCE(lruvec->lrugen.timestamps[gen]);
 
 		seq_printf(m, " %10lu %10u", seq, jiffies_to_msecs(jiffies - birth));
 
 		for (type = 0; type < ANON_AND_FILE; type++) {
-			unsigned long size = 0;
 			char mark = full && seq < min_seq[type] ? 'x' : ' ';
 
-			for (zone = 0; zone < MAX_NR_ZONES; zone++)
-				size += max(READ_ONCE(lrugen->nr_pages[gen][type][zone]), 0L);
-
-			seq_printf(m, " %10lu%c", size, mark);
+			seq_printf(m, " %10lu%c",
+				   lruvec_gen_size(lrugen, type, seq), mark);
 		}
 
 		seq_putc(m, '\n');
--- a/mm/vmscan.h~mm-mglru-add-lruvec_gen_size-helper
+++ a/mm/vmscan.h
@@ -3,6 +3,7 @@
 #define _MM_VMSCAN_H
 
 #include <linux/gfp_types.h>
+#include <linux/mm_inline.h>
 #include <linux/nodemask.h>
 #include <linux/swap.h>
 #include <linux/types.h>
@@ -115,4 +116,19 @@ struct scan_control {
 	struct reclaim_state reclaim_state;
 };
 
+#ifdef CONFIG_LRU_GEN
+/* The number of pages of @type in the generation @seq, summed over all zones */
+static inline unsigned long lruvec_gen_size(struct lru_gen_folio *lrugen,
+					    int type, unsigned long seq)
+{
+	int gen = lru_gen_from_seq(seq);
+	unsigned long size = 0;
+
+	for (int zone = 0; zone < MAX_NR_ZONES; zone++)
+		size += max(READ_ONCE(lrugen->nr_pages[gen][type][zone]), 0L);
+
+	return size;
+}
+#endif /* CONFIG_LRU_GEN */
+
 #endif /* _MM_VMSCAN_H */
_

Patches currently in -mm which might be from chenridong@xiaomi.com are

mm-mglru-account-refaults-regardless-of-the-evicting-memcg.patch

