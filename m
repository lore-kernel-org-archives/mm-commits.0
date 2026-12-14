Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233866;
	b=DieF3kCOkoHs+H7qhzJbJ79v04yBxzZNHEcloSvvl3GwU7RM5vLrE7ldCGhRLPu4MxkP
	 4WyqeyanIDMchaSTjdEmT7g6TO4p7XowgN5EkistUdz2WcxIqCNosHzTETIOsdGE4Brp1
	 TdZZSlItfYQcO8v6FzkEY5f7bz5GB5iX/YufvMbHEKtcBy9B7FymMnSCk34JToKgwhf6B
	 hlQCPhPWROpsge4Dx6Dhj/THnKpMvZ3/ApKZTB8emCaNw8MdEk3M4bCraN9XZKCJz788I
	 Al9JlUlyrnfh4ZEVSPmYbAF/a0z2JJXmqFksEMp/HizE1jraIvPWoWaNe48uwjWztjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233866;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=RRIHhGCqevW3bVTCwUKxv5mncPrnLgt3wf+8eX/JmyM=;
	b=JsokZXrJMlyZwBJepL0BRSVmjQbY1QrwD8D8H2XFQkmRoingN8o7MAhmNTJzI0fmTsZj
	 3qpo1aVcXaJ3JzZ9DJE06Lzl9ztVxSlSrPie1TASksCVC2LJVGhIxS3qlpePRJjyowd7q
	 s1il6ZlDqnDKtVxpJY5K+0dsEK2iXgRngoddhkBOA9N/w3XuIQLeE9bnwnaBU6QJ4cE//
	 An57L8qEGgzjlpt1LYo+PPcerO+tZ+8JCi7N3w7pGv+SjigF504mNgwgPaawhiTtFyX7X
	 Z40scMmWccRfuRe9LbdQmLD33OdymDGIdou4jehoN8s78DNyV9p4A0wIp4aWL1EaeVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="QFBJUJ+/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD5B606A334
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 07:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QFBJUJ+/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888EB1F00936;
	Mon, 14 Dec 2026 07:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797233865;
	bh=RRIHhGCqevW3bVTCwUKxv5mncPrnLgt3wf+8eX/JmyM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=QFBJUJ+/GTwPKF4DYtC/VMEDqLMLt3+PKyzjrLW6ks6bs7MBJX3OXWuSya1WOHntm
	 YQQ8BuAARziwAxm3EaX/IAMbePrQoOttQbhfC/XveJSQswIJUkTGq5rw/CSOEiD0PT
	 CZmIq6VmFx1ScHGZYxag0vqcxwF6tZ5c2lEokMQs=
Date: Sun, 13 Dec 2026 23:37:44 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,tj@kernel.org,shakeel.butt@linux.dev,rppt@kernel.org,
	roman.gushchin@linux.dev,ridong.chen@linux.dev,qi.zheng@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@suse.com,mason@kernel.org,
	liam@infradead.org,kunwu.chan@gmail.com,kasong@tencent.com,harry@kernel.org,
	hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,axelrasmussen@google.com,baohua@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214073223.78788-1-baohua@kernel.org>
References: <20261214073223.78788-1-baohua@kernel.org>
Subject: + mm-mglru-reparent-without-aging-the-parent-memcg-fix.patch added to mm-unstable branch
Message-Id: <20261214073745.888EB1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mglru: allow drained aging at extreme swappiness under higher pressure
has been added to the -mm mm-unstable branch.  Its filename is
     mm-mglru-reparent-without-aging-the-parent-memcg-fix.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mglru-reparent-without-aging-the-parent-memcg-fix.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: mm/mglru: allow drained aging at extreme swappiness under higher pressure
Date: Mon, 14 Dec 2026 14:35:48 +0800

Drained aging is currently disabled at extreme swappiness values to avoid
aging the unpreferred type unnecessarily.  However, this can prevent aging
in some corner cases:

- At swappiness=0, a parent memcg with no file folios may receive file
  folios through reparenting.
- At swappiness=200, GFP_NOIO reclaim may still have a scan budget for
  file folios, but drained aging remains disabled.

Allow drained aging at extreme swappiness once reclaim priority drops
below AGING_PRIORITY.  This preserves the existing behavior under low
reclaim pressure while allowing aging to make progress under higher
pressure.

Link: https://patch.msgid.link/20261214073223.78788-1-baohua@kernel.org
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Chris Mason <mason@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Ridong Chen <ridong.chen@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>

 mm/vmscan.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/mm/vmscan.c~mm-mglru-reparent-without-aging-the-parent-memcg-fix
+++ a/mm/vmscan.c
@@ -5497,12 +5497,12 @@ static bool try_to_shrink_lruvec(struct
 	bool need_rotate = false, should_age = false, retried = false;
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
-	/*
-	 * Avoid aging the lagging, unpreferred type at extreme swappiness;
-	 * rely on imbalanced aging once priority reaches AGING_PRIORITY
-	 */
+	bool extreme_swappiness = swappiness <= MIN_SWAPPINESS + 1 ||
+				  swappiness >= MAX_SWAPPINESS;
+
+	/* Defer drained aging at extreme swappiness until pressure increases */
 	bool allow_drained_age = sc->priority < DEF_PRIORITY &&
-		swappiness > MIN_SWAPPINESS + 1 && swappiness < MAX_SWAPPINESS;
+		(!extreme_swappiness || sc->priority <= AGING_PRIORITY);
 
 	/*
 	 * Proactive reclaim initiated by userspace for anonymous memory only.
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-mglru-avoid-placing-rejected-folios-below-populated-gen.patch
mm-mglru-run-aging-when-one-type-is-drained.patch
mm-mglru-run-aging-when-one-type-is-drained-fix.patch
mm-mglru-restrict-eviction-accounting-to-eligible-zones.patch
mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch
mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch
mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch
mm-swap-remove-unused-swap_entry_order.patch
mm-mglru-reparent-without-aging-the-parent-memcg-fix.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

