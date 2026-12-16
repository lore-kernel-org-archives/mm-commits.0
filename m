Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381555;
	b=dyD9xCnjWCKb2q1wrj62+7JwrasT4w+9hLl2l6Js2/ZoxAxefUimEfMeOeuB8/LFshf9
	 SRr/qytOOSRjPxXDiFz+/AuJnQcJlGwruw/8XYNoQhAGwPUEG9nUSf9Wa3s+55qMSrL3D
	 fKsSVl+zUFa4tRjZgPj9WrWn5bssJVUPaCr5ZeUTcuBBMK1MAVFuaTPXTPDU1beWyFiO7
	 63YyvuKyopg2iyekZYN8qRBmrijfQwjRnwHhGta67OvKcR6mxuuaiCTwByNwjVlrfQUD3
	 2UXeqfxWlfDNp/8plCJo3eOW+PQaZEjo+qL/d6PscYL2aJNYMuKFFpTNLUnB0o5CPMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381555;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EkBKlUqqrxQWE+qNt2pXxARB4CxKlEO+rekTQA1QQ7g=;
	b=Yf30cuRSznmkBUUomvTrJAClHP0Bxi7R6OiBnM53IG9u9LfJEcvnz2Ivi/NJpHJfCAOa
	 5pelp2kjL3Rzli2UzF975GdcpRpbu2MssD76xq3Y7HVsllkCVXRZ9VSgeAk4kLTZoY/4z
	 h75D5Qhhz59CA1LmCBEQGa14MNxJwcloCT5HK0yUMvTzmmokWsJJLJ/gDRoaJ3PW2e9eA
	 cXAwq1Im8XDMI9LU19NXVzr1jK+5RlLvePzLsITgZo02NWlNzQ00Hks9FmTn8JQyDW67+
	 +7AkfFjXPsu2sqhwV8mPKJFYVeYz3b+FSaSdaWNrpwp+2Sd3DKbGPCds/6EMIMP7pZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Fi4cc6mj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10D7606A33B
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Fi4cc6mj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4591F01562;
	Wed, 16 Dec 2026 00:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381555;
	bh=EkBKlUqqrxQWE+qNt2pXxARB4CxKlEO+rekTQA1QQ7g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Fi4cc6mjsdcddsXTXq/LK5wwX/uT2XMWpHztY3oRbdPdJzZyfSwoizvtiW2bmABpa
	 /LiULZdjmlBCuIZHV9QmqYQCOmJ75ytwhTb8SucQ/iod0Y6dOZE2md6+dOueHkEWO8
	 Qy5WgJtMWOP7ERD+mXqarVxXbd8jKJfXO9uVC5Po=
Date: Tue, 15 Dec 2026 16:39:15 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,surenb@google.com,shakeel.butt@linux.dev,rppt@kernel.org,
	ridong.chen@linux.dev,qi.zheng@linux.dev,paulmck@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,kasong@tencent.com,hannes@cmpxchg.org,
	david@kernel.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,axelrasmussen@google.com,max.kellermann@ionos.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123135200.4086519-6-max.kellermann@ionos.com>
References: <20261123135200.4086519-6-max.kellermann@ionos.com>
Subject: [merged mm-stable] mm-mglru-reschedule-between-memcg-reclaim-attempts.patch removed from -mm tree
Message-Id: <20261216003915.8F4591F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: reschedule between memcg reclaim attempts
has been removed from the -mm tree.  Its filename was
     mm-mglru-reschedule-between-memcg-reclaim-attempts.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Max Kellermann <max.kellermann@ionos.com>
Subject: mm/mglru: reschedule between memcg reclaim attempts
Date: Mon, 23 Nov 2026 14:52:00 +0100

shrink_one() can return immediately for empty or protected memcgs, and
try_to_shrink_lruvec() can break out before reaching its cond_resched(). 
A scan through many memcgs can repeatedly rotate entries without giving
other runnable tasks a scheduling opportunity.

Call cond_resched_tasks_rcu_qs() (as the existing shrink_lruvec() loop
does) after shrink_one(), while the memcg reference still pins the cursor
and before reacquiring the RCU read lock.  Also call it between bins and
nulls-marker retries, covering scans that skip every entry.

Link: https://patch.msgid.link/20261123135200.4086519-6-max.kellermann@ionos.com
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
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

 mm/vmscan.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/mm/vmscan.c~mm-mglru-reschedule-between-memcg-reclaim-attempts
+++ a/mm/vmscan.c
@@ -5691,6 +5691,9 @@ static void shrink_many(struct pglist_da
 	gen = get_memcg_gen(READ_ONCE(pgdat->memcg_lru.seq));
 	bin = first_bin = get_random_u32_below(MEMCG_NR_BINS);
 restart:
+	/* Yield between bins/retries that contain only skipped entries. */
+	cond_resched_tasks_rcu_qs();
+
 	op = 0;
 	memcg = NULL;
 
@@ -5721,6 +5724,14 @@ restart:
 
 		op = shrink_one(lruvec, sc);
 
+		/*
+		 * Empty or protected memcgs can bypass the
+		 * rescheduling points in page reclaim.  The memcg
+		 * reference pins our cursor while we yield outside
+		 * the RCU read-side critical section.
+		 */
+		cond_resched_tasks_rcu_qs();
+
 		rcu_read_lock();
 
 		if (should_abort_scan(lruvec, sc))
_

Patches currently in -mm which might be from max.kellermann@ionos.com are


