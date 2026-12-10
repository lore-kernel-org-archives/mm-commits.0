Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942524;
	b=bdi6oOc1Ekiq1IF4qshb3SfQZQku4E1M/Dg+CkZqqlvOhYXD5AckByTrDuKhLkx2rPoV
	 oyw1OyjnkqO84Q70Ntlyq4PPYySwMKCSbv264rUcyyH4suOdYyyBVhs3DZPsbQOjte2Co
	 9N1AGIqF0/PZnqK18oVN7xfczP4Ol07B6eqW0DbS4MQowPagB+ibOyVhOpb33AzxAC+Jm
	 BNwmnSmfe/a9+zYcLzu+VwVM8wtx87fvEtyakgC5Y5eqyQMnxuK4enBx4g5XUMXUQkbhr
	 mFx4VOZQ3jH8QPaefPmIbT3+jg4ziDaSYYqyBpP8N5Y9+LpC4xmZGXvLaanQTyNUHfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942524;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WBNzPBJ93In2qIwy03yZWGC3EH6mK9Uz5PSGmqRsEGo=;
	b=OAF7RwvDyb4hEBf23hC90NXxS5teeteb/GuYgRAqPME6oX3gngA/Vqy95jB7wTE8hxf/
	 dJDBApwAmsnXHVtI9LTO6hif64kVuxyqhkH2HP3EdtuI5+6QJ14jQnZxK+oOkyt5HIl6K
	 rcYxeov2HlKOEFh1dqyxBmHcXJS1VPAUVKWToxpKUILAMrvj1pX6RgdttO7/TJtpaD/D9
	 YO73W7k4xhpkRJRjJM3k0fWi2jwCsm9R8jEIgSWw+7uhbKCLDax6HPQDbnGnOi/FNciZH
	 j0Dibw7W/Yk/lcRri6XTrRUflx6XHZZCmr4hZYVNLzwP8RyE9seE2Xgd+86yQLnPpQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lRKKY5PP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4FC606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lRKKY5PP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65C501F0092B;
	Thu, 10 Dec 2026 22:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942524;
	bh=WBNzPBJ93In2qIwy03yZWGC3EH6mK9Uz5PSGmqRsEGo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=lRKKY5PPMWyDyl0pZzSp47d78VVBLLL1jjbEI8qor/me5q3Xs+5EQZK1u1W7DgYdk
	 WjZywXXNp2JnPsV3qedqzo6KV3+291TmgRyPA+YQGktkrhxnxDvRsEr1HDuZFlbuiI
	 wtzClaO0G3cIFUm6YPtEiLQOoPP1QHQ7h/Y57d64=
Date: Thu, 10 Dec 2026 14:42:04 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shakeel.butt@linux.dev,rppt@kernel.org,riel@surriel.com,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,kuba@kernel.org,jp.kobryn@linux.dev,
	hannes@cmpxchg.org,david@kernel.org,baohua@kernel.org,
	xueyuan.chen21@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127-socket_pressure-v1-1-1d3a60c1dbb7@gmail.com>
References: <20261127-socket_pressure-v1-1-1d3a60c1dbb7@gmail.com>
Subject: [merged mm-stable] mm-vmpressure-exclude-costly-order-reclaim-from-socket-pressure-accounting.patch removed from -mm tree
Message-Id: <20261210224204.65C501F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmpressure: exclude costly-order reclaim from socket pressure accounting
has been removed from the -mm tree.  Its filename was
     mm-vmpressure-exclude-costly-order-reclaim-from-socket-pressure-accounting.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Xueyuan Chen <xueyuan.chen21@gmail.com>
Subject: mm/vmpressure: exclude costly-order reclaim from socket pressure accounting
Date: Fri, 27 Nov 2026 20:27:02 +0800

vmpressure() accumulates reclaim statistics but only checks the order of
the last sample when closing a window.  As a result, costly-order reclaim
can still trigger socket pressure indirectly or discard accumulated
low-order reclaim statistics.

Skip costly-order reclaim before updating the counters.

Link: https://patch.msgid.link/20261127-socket_pressure-v1-1-1d3a60c1dbb7@gmail.com
Fixes: f2a950170f7a ("mm/vmpressure: skip socket pressure for costly order reclaim")
Signed-off-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Rik van Riel <riel@surriel.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Barry Song <baohua@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Jakub Kicinski <kuba@kernel.org>

 mm/vmpressure.c |   18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

--- a/mm/vmpressure.c~mm-vmpressure-exclude-costly-order-reclaim-from-socket-pressure-accounting
+++ a/mm/vmpressure.c
@@ -156,6 +156,14 @@ void vmpressure(gfp_t gfp, int order, st
 		if (!memcg || mem_cgroup_is_root(memcg))
 			return;
 
+		/*
+		 * Costly-order reclaim relies on compaction, so its efficiency
+		 * is a poor signal for socket pressure. Exclude these samples
+		 * before they can affect the window.
+		 */
+		if (order > PAGE_ALLOC_COSTLY_ORDER)
+			return;
+
 		spin_lock(&vmpr->sr_lock);
 		scanned = vmpr->scanned += scanned;
 		reclaimed = vmpr->reclaimed += reclaimed;
@@ -168,15 +176,7 @@ void vmpressure(gfp_t gfp, int order, st
 
 		level = vmpressure_calc_level(scanned, reclaimed);
 
-		/*
-		 * Once we go above COSTLY_ORDER, reclaim relies heavily on
-		 * compaction to make progress. Reclaim efficiency was never a
-		 * great proxy for pressure to begin with, but it's outright
-		 * misleading with these high orders. Don't throttle sockets
-		 * because somebody is attempting something crazy like an order-7
-		 * and predictably struggling.
-		 */
-		if (level > VMPRESSURE_LOW && order <= PAGE_ALLOC_COSTLY_ORDER) {
+		if (level > VMPRESSURE_LOW) {
 			/*
 			 * Let the socket buffer allocator know that
 			 * we are having trouble reclaiming LRU pages.
_

Patches currently in -mm which might be from xueyuan.chen21@gmail.com are

mm-memcontrol-expose-anon-and-file-reclaim-statistics-in-memorystat.patch

