Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794981;
	b=xY5p0LvhRFux7nnv7I65SZYAef6TvtD6ASCdZOs3J08rdVLlWCqoa4wpzCv6TndtpDtZ
	 41sKdXEFdAi5YFYxVTIDHR+3/UjfURr8xj+hYbIe3xxWdQ15H2M11jIf8FPZUWdsFPxIL
	 F9LpBgm7ok31hjNSjSHyxb5JQE3Y4Y+qnhbkqPyllg2VB82wzIkTSEvgNxv3E+4VL7ClU
	 9GfrV9unfkjuwTYiwBEN6ZVubaJ6lVI0lAZ9z7o8n37mEHJj7oV4+7MwjYPv4dY5p/owZ
	 MYnD6oqYYi8U3EbXqlUWvVEWyupoZDOBx26AfEebcZpzQskozj7ehF2xoWwC14YfnLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794981;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QckD5+CqdhwwibHnKL0FvdXdSJf2C/qAk/ZtLdVLmyw=;
	b=zpbVZWGg5FZGOLhFQXpqFUrcTQOSC7zwcxMdXaBGzEpzlxBpksAAp9eMIXbg9XwsF9aO
	 nPmkIqFYeo6nfj6t4GrArk6wJLYjQycBX4TDOODzZj1mkTiVuCYk8gufX01piu9ZlF22J
	 BesqA4RinpFD6Kc4xzhSyTmHvrX5nrcfYnw0TKar8qNGOQXmTBEv/Z2aq5nycXSg/Tdpi
	 q49v2raYRzTKs7kNIxejPmr6wprFoV2X/mRpyjxkGWqVgx3zriIAvLNwr7KW7o5lLLLBN
	 x6aWBU1MBj/RcoUS8mAqu/CKas3SPecjJhdsEaog4oNGXztHjnbTewVCdxyz7xw/P7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ESpIDU2G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6923A606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ESpIDU2G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320501F00936;
	Wed,  9 Dec 2026 05:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794981;
	bh=QckD5+CqdhwwibHnKL0FvdXdSJf2C/qAk/ZtLdVLmyw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ESpIDU2GAPWVTU2aDy80NORP6CKCWx85uWhNsWpGvnVW6sS+6zW9H9RuBo5B0EV+t
	 uOt/0DzAnto8Wdh34qVUMVQE9rIm7G3c/RWRYYOt2fr039MvX7pIxNSoHLHEjvQtr3
	 6/a7jZlTB/XFE20O24C6hyr/+fSNrY8t/qkIAbp0=
Date: Tue, 08 Dec 2026 21:43:00 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mhocko@suse.com,mhocko@kernel.org,harry@kernel.org,
	hannes@cmpxchg.org,shakeel.butt@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261030205418.341214-5-shakeel.butt@linux.dev>
References: <20261030205418.341214-5-shakeel.butt@linux.dev>
Subject: [merged mm-stable] memcg-use-high_work-for-remote-charges.patch removed from -mm tree
Message-Id: <20261209054301.320501F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: memcg: use high_work for remote charges
has been removed from the -mm tree.  Its filename was
     memcg-use-high_work-for-remote-charges.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shakeel Butt <shakeel.butt@linux.dev>
Subject: memcg: use high_work for remote charges
Date: Fri, 30 Oct 2026 13:54:15 -0700

Some charges go to a cgroup outside the current mm's cgroup and its
ancestors. The high handler uses current->mm, so it cannot handle these
overages. Filesystem notifications and remote page faults can take
this path.

Use mm_match_cgroup() before checking the high limits. If it does not
match, use high_work instead of recording task overage or doing
synchronous reclaim and throttling. Charges to the current mm's cgroup
or one of its ancestors keep their current handling. Tasks without an
mm also use the worker.

Like kernel threads, remote chargers skip memory.swap.high throttling
and its high-event reporting, and a fast allocator can outrun the worker.
The memory.max and memory.swap.max checks stay the same.

Link: https://patch.msgid.link/20261030205418.341214-5-shakeel.butt@linux.dev
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Tejun Heo <tj@kernel.org>
Acked-by: Michal Hocko <mhocko@suse.com>
Acked-by: Muchun Song <muchun.song@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Harry Yoo <harry@kernel.org>

 mm/memcontrol.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/mm/memcontrol.c~memcg-use-high_work-for-remote-charges
+++ a/mm/memcontrol.c
@@ -2720,7 +2720,8 @@ static void memcg_enforce_high(struct me
 			       gfp_t gfp_mask)
 {
 	bool allow_spinning = gfpflags_allow_spinning(gfp_mask);
-	bool use_worker = !in_task() || (current->flags & PF_KTHREAD);
+	bool use_worker = !in_task() || (current->flags & PF_KTHREAD) ||
+		!current->mm || !mm_match_cgroup(current->mm, memcg);
 
 	/*
 	 * If the hierarchy is above the normal consumption range, schedule
@@ -2743,6 +2744,7 @@ static void memcg_enforce_high(struct me
 		 * Don't make an unrelated interrupted task handle this charge.
 		 * Kernel threads may be working for other tasks, so let a worker
 		 * reclaim instead.
+		 * Remote charges need reclaim from their charged hierarchy.
 		 */
 		if (use_worker) {
 			if (mem_high) {
@@ -2771,7 +2773,7 @@ static void memcg_enforce_high(struct me
 		}
 	} while ((memcg = parent_mem_cgroup(memcg)));
 
-	/* Interrupts and kernel threads stop here. */
+	/* Interrupts, kernel threads, and remote chargers stop here. */
 	if (use_worker)
 		return;
 
_

Patches currently in -mm which might be from shakeel.butt@linux.dev are

memcg-warn-when-memory-cgroup-ids-run-out.patch
memcg-add-nmi-stat-deltas-before-marking-the-css-updated.patch
memcg-make-memcg_uncharge_kmem-nmi-safe.patch
percpu_ref-make-get-and-put-nmi-safe-where-this_cpu-ops-are-not.patch
percpu_ref-defer-the-release-function-when-the-last-put-is-in-nmi.patch

