Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794980;
	b=FXZOdORLcAmOi+8ULcdng0O307SB8JPhgnQfLajd1xZ/c+wPBKFIGxUlweqvWgf70uMr
	 1B2LUAU3FiCLUcufjM4ILOqz8g+D4ymLNh82f5WX/XmM89eX2ANv3FB/nwbqqWKjLTb8G
	 uBASQAY1GvHnOAW8ucg+xRD//fsBZOfGOi2nRzDG01SJfp3pO6s77vy20/1bfkL604sLp
	 zDqKt9kRn0Opr7VHB8C/1XBFqrltup2zXcPRLaEBVK8voxb2EHoMnliHu2WTrchGM6ycV
	 zJ/lCg08+aeiZ3kIXJTJiAG8oQKS5nDDLNax9itb4OITtre0tCuTr2g4A0WBnOVfSZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794980;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=OP1VHhWGkYDWxneoA+LLivayrPXBmmoP71vqt5rysLw=;
	b=j9KUPcFUzR6PI/Uj+MonuIQmMYEPogHPjIZTKjkJJEd6Rn09C9zm+vTvKEoydOiYNIYi
	 vZCC2lrMCrQKIZKTA1+a6u/5mp08REBNel9b+4DTuRpEDGsnKqJnEpGaV6unf5G3n8v0H
	 KYE0KbAG/cHFq2wcss+QFbWO8bQUc3h1BidILCCEzfdzxrDEdUtGaey0PVK0/Z5E717uh
	 SATa+AQCOrg53966xTLVW1X+EpIUAj69AHxNwfIN+BS/BK3mYxLRZStIjarjBYjRiop7g
	 /QX8sbFoLUiU6m+0Y+wH4VJAACGOqC3eglNXy70y9Pif5QxratfJVsYjaXqmcz2uk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kex9bju8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B03F606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kex9bju8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76A11F0092B;
	Wed,  9 Dec 2026 05:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794980;
	bh=OP1VHhWGkYDWxneoA+LLivayrPXBmmoP71vqt5rysLw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=kex9bju8r2pOpfsQAeTh2CW0S++1T86VXH0fj8kOPWT6hKuUsnqRnC1Nkxbw21NJB
	 fWOAfDWPXqpeqqJX/WX4PNfnMyaCO5Gq4SEmNfa7c3wZ6CewOUn+Ly+cqjq2r+MMfe
	 AP6meRUilOrlqWOMgVBem/S+3Z99kN/ndWyVgCMc=
Date: Tue, 08 Dec 2026 21:42:59 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mhocko@suse.com,mhocko@kernel.org,harry@kernel.org,
	hannes@cmpxchg.org,shakeel.butt@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261030205418.341214-4-shakeel.butt@linux.dev>
References: <20261030205418.341214-4-shakeel.butt@linux.dev>
Subject: [merged mm-stable] memcg-use-high_work-for-kernel-threads.patch removed from -mm tree
Message-Id: <20261209054259.D76A11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: memcg: use high_work for kernel threads
has been removed from the -mm tree.  Its filename was
     memcg-use-high_work-for-kernel-threads.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shakeel Butt <shakeel.butt@linux.dev>
Subject: memcg: use high_work for kernel threads
Date: Fri, 30 Oct 2026 13:54:14 -0700

Kernel threads never return to userspace, so deferred memory.high
reclaim does not run. Reclaim and throttling during a charge can also
delay work they do for other tasks.

Treat kernel threads like interrupts. Queue high_work for the first
cgroup over memory.high and skip reclaim and throttling in the charging
thread.

User workers created by create_io_thread() and vhost_task_create() keep
their current behavior. Vhost kernel threads use the new path, even when
they borrow the owner's mm.

The worker requests a fixed batch of pages each time. A fast allocator
can keep usage well above memory.high. Kernel threads also skip
memory.swap.high throttling and its high-event reporting. The memory.max
and memory.swap.max checks stay the same.

Link: https://patch.msgid.link/20261030205418.341214-4-shakeel.butt@linux.dev
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Tejun Heo <tj@kernel.org>
Acked-by: Michal Hocko <mhocko@suse.com>
Acked-by: Muchun Song <muchun.song@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Harry Yoo <harry@kernel.org>

 mm/memcontrol.c |   13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

--- a/mm/memcontrol.c~memcg-use-high_work-for-kernel-threads
+++ a/mm/memcontrol.c
@@ -2720,6 +2720,7 @@ static void memcg_enforce_high(struct me
 			       gfp_t gfp_mask)
 {
 	bool allow_spinning = gfpflags_allow_spinning(gfp_mask);
+	bool use_worker = !in_task() || (current->flags & PF_KTHREAD);
 
 	/*
 	 * If the hierarchy is above the normal consumption range, schedule
@@ -2738,8 +2739,12 @@ static void memcg_enforce_high(struct me
 		swap_high = page_counter_read(&memcg->swap) >
 			READ_ONCE(memcg->swap.high);
 
-		/* Don't bother a random interrupted task */
-		if (!in_task()) {
+		/*
+		 * Don't make an unrelated interrupted task handle this charge.
+		 * Kernel threads may be working for other tasks, so let a worker
+		 * reclaim instead.
+		 */
+		if (use_worker) {
 			if (mem_high) {
 				if (allow_spinning)
 					schedule_work(&memcg->high_work);
@@ -2766,6 +2771,10 @@ static void memcg_enforce_high(struct me
 		}
 	} while ((memcg = parent_mem_cgroup(memcg)));
 
+	/* Interrupts and kernel threads stop here. */
+	if (use_worker)
+		return;
+
 	/*
 	 * Reclaim is set up above to be called from the userland
 	 * return path. But also attempt synchronous reclaim to avoid
_

Patches currently in -mm which might be from shakeel.butt@linux.dev are

memcg-warn-when-memory-cgroup-ids-run-out.patch
memcg-add-nmi-stat-deltas-before-marking-the-css-updated.patch
memcg-make-memcg_uncharge_kmem-nmi-safe.patch
percpu_ref-make-get-and-put-nmi-safe-where-this_cpu-ops-are-not.patch
percpu_ref-defer-the-release-function-when-the-last-put-is-in-nmi.patch

