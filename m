Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381619;
	b=Mff+ui5mjTJy9OXlNHNdbzA9av6ZDcHGWcw+pAqFwffqCJ/wrkh1/pXzx27bwfDN1OUp
	 XvhRifvEkAbfe/w7EEianWGLA2IXnohNyV946tF2zSq6MOkEPj3+d0egAhShBcwLKJmtx
	 yxJES+14itbI8MlIZbfwdcThLKqa1vMfQvJ7zDZt9TSKmvJHYV381rXhNV2+hR8o6mydJ
	 fkffslnXJEZ4zok8Lmoc2ww2ERsEg6+lvHopXKEEXGwU0Sp4YpC03j8nTfR9iSwJuFdE7
	 8vJQiGa4iX4aP4H7a3acxY7b20ftRnQcwRlmK0K8dImBT3pXEwHSymnuuF38nlqugyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381619;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=NkntE1o1xT/Zr1MQy0IJpuP0ilJ/evU3jeJX72l2wV4=;
	b=1lPc0C8P4XafWu/xFnNuWxLJGpD1XfoKhy9ULL0du2PEQOgu+eh5tymME3UkAWbwg9m+
	 NsdP3pLtjm+PXpVhaKwZx1YuLtdUG/vfhaMyI6+xgsNF3e6d4fEBCq2cuLXBF7FAQpOwi
	 p0Z0XwIxkZfVJ5fV6i/7FZWzwCCfxjrudC6KUhpb7zf9UgUurqh1ba5yc6Wlvn6b2q2pM
	 dQaQdNT5ll7CE+A/sodgQ508pGC6Uayobng8jjqHiz9EcbQYzhAruwQLGvK7zzPkeaC9x
	 LGn6VMN6iw/IZAHVOiH9C+WIOJ7tWR0F7w7MMIwbNmkZzs1M8XfifVbOkKbwUCSo61w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SFwT1aGw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFE3606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SFwT1aGw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B85B1F00936;
	Wed, 16 Dec 2026 00:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381619;
	bh=NkntE1o1xT/Zr1MQy0IJpuP0ilJ/evU3jeJX72l2wV4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=SFwT1aGwDKBKRRlbxwaLW00zaXTuT/cBBSopxrovjpUtvomTCPOpSprGNcv0bmWb1
	 eH2s+UbrSjsH6QfowWCRK2SpabxntEPoXj+OouuBQ7m+q6J6KMXkANiPM7B0+vfT6U
	 zfhOc6L2m2cAaf0rIYY2ogbEXpMsw4XbDtzASK8I=
Date: Tue, 15 Dec 2026 16:40:18 -0800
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
Subject: [merged mm-stable] mm-mglru-reparent-without-aging-the-parent-memcg-fix.patch removed from -mm tree
Message-Id: <20261216004019.2B85B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: allow drained aging at extreme swappiness under higher pressure
has been removed from the -mm tree.  Its filename was
     mm-mglru-reparent-without-aging-the-parent-memcg-fix.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: mm/mglru: allow drained aging at extreme swappiness under higher pressure
Date: Mon, 14 Dec 2026 14:35:48 +0800

Drained aging is currently disabled at extreme swappiness values to avoid
aging the unpreferred type unnecessarily.  However, this can prevent aging
in some corner cases:

- At swappiness=1, a parent memcg with no file folios may receive file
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

mm-swap-update-stale-comments-in-get_swap_device.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

