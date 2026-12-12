Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065549;
	b=n04dPfFWfpsqmMnRggxk30p5efqckzDvRMQYxLw0Ty+B+G6NydTasqoMzOiv4q1zXdp5
	 DrtgHwUHQvMop5KE6NkG39evCsjpu1REeJTqWJBvFmCc0JqOc5/uUg4CuGu+GmJRuT3fr
	 HKPuH1DG4oCKELxpDM969mZCORVtuuqXBd2YuVWpZ8xt7Ub8sCKlV4efcZoxIKsVEqAjS
	 buHaxkwaNd4JRixTMbg2x8T4YrzklChl3YMXxKqJquydpy0fas5y1kvCavJYI2eNlEV/Z
	 zIGJWP31qZemW+aY+k5YndqX9A7UFoer4RJlas2QTBAuWrXul4Nt+bJ29cdamzMOm1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065549;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=B22UFXQV4K2ozj58Qvp48FeH6Cga5v7pTQkiyYe7QoY=;
	b=f2P//uLIa8rsxfN88ldpn91aW4iAivKAXeBPtoBV/pPYUNLXMYJ7nJTwDPMSSuVEvr42
	 +oq9wmDKKPysSCC+2uA7P5raF1C8I5CEaRy1voo1kh71dNV2/smVh8n/5AQizUl+uWx4p
	 2tL6ig9sN+BHG6a/zxRao9h+YcpO+0nKzOl2NRwu5u1qa7ThyuAqctatyaf8AJ7XmbfnP
	 MwjFbZ2HJdwa853CMxE6cNxWO8TAqKYYjYo2Sa4cUQFVvIOI14Q3Xz34FQ26QQR/9Yn3a
	 XmLBFv8OaAW3E+S2VVZoWofG2cCbxXkmYKTIEnBnn8lm8cAmATXyx2qdGjPZyE0PpKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mGos4ta+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0EC606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mGos4ta+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2089B1F01562;
	Sat, 12 Dec 2026 08:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065549;
	bh=B22UFXQV4K2ozj58Qvp48FeH6Cga5v7pTQkiyYe7QoY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mGos4ta+noynjsMS+aujTSEUnitgPJAoNEkkxa59uQ5kIu8SB+DjohFuj3+eqMweX
	 oPsRddaP1BBDft2QiOsBdyAikeNHmw7Tw0yZNOZIrTMQeF+Hp7oBkc9V2JRKer1TpR
	 ZtPMAsHlR2ArObXZDQJtRMLTNDi0QxSbqBSaSMY8=
Date: Sat, 12 Dec 2026 00:52:28 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	littleswimmingwhale@gmail.com,hannes@cmpxchg.org,mingyu.he@shopee.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261112041348.66915-1-mingyu.he@shopee.com>
References: <20261112041348.66915-1-mingyu.he@shopee.com>
Subject: [merged mm-stable] mm-bpf-always-flush-memcg-stats-when-explicitly-requested.patch removed from -mm tree
Message-Id: <20261212085229.2089B1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/bpf: always flush memcg stats when explicitly requested
has been removed from the -mm tree.  Its filename was
     mm-bpf-always-flush-memcg-stats-when-explicitly-requested.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Runli <mingyu.he@shopee.com>
Subject: mm/bpf: always flush memcg stats when explicitly requested
Date: Thu, 12 Nov 2026 12:13:48 +0800

memcg_rstat_updated() stops walking the ancestors when a memcg exceeds
the flush threshold. A concurrent flush can leave an ancestor below the
threshold, so the early exit prevents it from receiving further updates.

Consider root and leaf on a 4-CPU system, with a threshold of 256.
CPU 0 is flushing another CPU's stats after CPU 1's stats have already
been flushed. The counts below are shared stats_updates counters:

  CPU 0 (root flush)                CPU 1 (leaf updates)
  ------------------               --------------------
  clear leaf->stats_updates
                                   add 64 to leaf and root
  clear root->stats_updates
  finish flush
                                   leaf = 64, root = 0
                                   4 more batches of 64:
                                     leaf = 320, root = 256
                                   next update:
                                     leaf > threshold
                                     break; root is not updated

Root remains at the threshold, which is insufficient to trigger a flush,
while further leaf updates keep taking the early exit. The periodic
forced flush restores progress, but until then the root's aggregated
statistics can fall far behind. For example, page cache grows at rate of
1 GiB/s, a two-second wait can leave the reported usage about 2 GiB below
the actual usage.

Make bpf_mem_cgroup_flush_stats() force a flush without waiting for the
periodic flusher, while preserving the memcg flush bookkeeping.

Link: https://patch.msgid.link/20261112041348.66915-1-mingyu.he@shopee.com
Signed-off-by: Runli <mingyu.he@shopee.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Shakeel Butt <shakeel.butt@linux.dev>
Link: https://lore.kernel.org/all/avKy9oMwDRjKjfzm@linux.dev/
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: <littleswimmingwhale@gmail.com>

 include/linux/memcontrol.h |    5 +++++
 mm/bpf_memcontrol.c        |    5 +++--
 mm/memcontrol.c            |   17 +++++++++++++++++
 3 files changed, 25 insertions(+), 2 deletions(-)

--- a/include/linux/memcontrol.h~mm-bpf-always-flush-memcg-stats-when-explicitly-requested
+++ a/include/linux/memcontrol.h
@@ -973,6 +973,7 @@ void mod_memcg_lruvec_state(struct lruve
 			    enum node_stat_item idx, int val);
 
 void mem_cgroup_flush_stats(struct mem_cgroup *memcg);
+void mem_cgroup_flush_stats_force(struct mem_cgroup *memcg);
 void mem_cgroup_flush_stats_ratelimited(struct mem_cgroup *memcg);
 
 void mod_lruvec_kmem_state(void *p, enum node_stat_item idx, int val);
@@ -1439,6 +1440,10 @@ static inline void mem_cgroup_flush_stat
 {
 }
 
+static inline void mem_cgroup_flush_stats_force(struct mem_cgroup *memcg)
+{
+}
+
 static inline void mem_cgroup_flush_stats_ratelimited(struct mem_cgroup *memcg)
 {
 }
--- a/mm/bpf_memcontrol.c~mm-bpf-always-flush-memcg-stats-when-explicitly-requested
+++ a/mm/bpf_memcontrol.c
@@ -154,11 +154,12 @@ __bpf_kfunc unsigned long bpf_mem_cgroup
  * bpf_mem_cgroup_flush_stats - Flush memory cgroup's statistics
  * @memcg: memory cgroup
  *
- * Propagate memory cgroup's statistics up the cgroup tree.
+ * Flush the memory cgroup subtree and propagate its statistics up the cgroup
+ * tree, regardless of the number of pending updates.
  */
 __bpf_kfunc void bpf_mem_cgroup_flush_stats(struct mem_cgroup *memcg)
 {
-	mem_cgroup_flush_stats(memcg);
+	mem_cgroup_flush_stats_force(memcg);
 }
 
 /**
--- a/mm/memcontrol.c~mm-bpf-always-flush-memcg-stats-when-explicitly-requested
+++ a/mm/memcontrol.c
@@ -826,6 +826,23 @@ void mem_cgroup_flush_stats(struct mem_c
 	__mem_cgroup_flush_stats(memcg, false);
 }
 
+/**
+ * mem_cgroup_flush_stats_force - unconditionally flush memory cgroup statistics
+ * @memcg: root of the subtree to flush, or NULL for the root memory cgroup
+ *
+ * Flush the statistics regardless of the number of pending updates.
+ */
+void mem_cgroup_flush_stats_force(struct mem_cgroup *memcg)
+{
+	if (mem_cgroup_disabled())
+		return;
+
+	if (!memcg)
+		memcg = root_mem_cgroup;
+
+	__mem_cgroup_flush_stats(memcg, true);
+}
+
 void mem_cgroup_flush_stats_ratelimited(struct mem_cgroup *memcg)
 {
 	/* Only flush if the periodic flusher is one full cycle late */
_

Patches currently in -mm which might be from mingyu.he@shopee.com are


