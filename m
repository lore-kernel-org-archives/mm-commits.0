Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794978;
	b=Wf+qSiZpAHw0vvJcJpRhKrH/U/2SHZvYej6s93KEziMBukm5vWyVkn+6QzZ/qqm8wDzP
	 tEISGs25AxLaVaWGW64eqYEJfwY1EfbZn1I54vIy3WgkjSWnAgYN67/YnPvciAyo8P+Me
	 TgqC5QXQIADfznOLkX/NWriQvZoRywHE+PvCk+3UPw3nciqgHnNCZaYO4vFsdCIYwooEh
	 rBd18zcFnWCIt9uwe/2MaGwE4Jc0BkkZth+2pAa3GkPq9PQAPphM4iBr++vFw4CHOZdXO
	 VJTIR3vac0tsxKSzW9mlde+q6KjQ5NRHbLZPxQQ53+/iV+pxxQYownhpcXKrNpV5JEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794978;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=agHx8+5Qw6RRzZSujZNR3b5se6duDfwoaa0n/R/cTHw=;
	b=bbpl3xBDCcz0Sq87D0YGPk93wLorvjeg8pFGBcuZfFiKFDFctEJQ7xXB2JmsD7FhcCez
	 SDbFUbEigd3qDfK7eo3EaGuznTEzS3Hw7OozZQ7cMYM5GkmyO/Fq9XRUtHTgiIZ20K0Eu
	 /Mse7Alr0ZuZyS5JYj6ccRtSXIeHwBs1uGU9zrhGv1DfcXkL8sSpbFFTnm0NYXoTSnrFX
	 14vqS3BfyWGuPmXQlwdj9F+epxbcWOaOHY9pdAPW4uphttjEBf2clvYmatJeXre4VN08F
	 IPfFIupM+mlvcCypkuOjn5jKILyWBXjQuyCVV8thi7qW9JzEf2+GPtk3hJWR2dMp0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ISVeNnvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C209B606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ISVeNnvp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4F71F0092B;
	Wed,  9 Dec 2026 05:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794978;
	bh=agHx8+5Qw6RRzZSujZNR3b5se6duDfwoaa0n/R/cTHw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ISVeNnvptd4cDsQ17hVHPjT52FWnVj64ifNaLvVQHgzkzsyw6mGBwLqdqG84r0NuU
	 htN2X5PDO6lX8JGJvkWW7k7KXhqb8mEf+YAH6LCQLB78Y9wVKNt4UvvRP2JgltB8f9
	 IfWYR6w0CWGAbyePCZUxWoGrfEz7X/trNE1JYrOo=
Date: Tue, 08 Dec 2026 21:42:58 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mhocko@suse.com,mhocko@sus.com,mhocko@kernel.org,
	harry@kernel.org,hannes@cmpxchg.org,shakeel.butt@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261030205418.341214-3-shakeel.butt@linux.dev>
References: <20261030205418.341214-3-shakeel.butt@linux.dev>
Subject: [merged mm-stable] memcg-force-charges-from-reclaim-before-trying-the-limits.patch removed from -mm tree
Message-Id: <20261209054258.8C4F71F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: memcg: force charges from reclaim before trying the limits
has been removed from the -mm tree.  Its filename was
     memcg-force-charges-from-reclaim-before-trying-the-limits.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shakeel Butt <shakeel.butt@linux.dev>
Subject: memcg: force charges from reclaim before trying the limits
Date: Fri, 30 Oct 2026 13:54:13 -0700

Reclaim can charge memory, for example when zswap stores a page.
try_charge_memcg() forces these PF_MEMALLOC charges, but only after
they fail at a limit. A charge that fits still has memory.high
enforced. That can make a task in direct reclaim do more reclaim and
sleep longer later, and kswapd records overage that it never handles.

It is also a problem for the next patches, which make kernel threads
queue high_work. The worker charges memory from its own reclaim, so it
can queue itself again. With those patches but not this one, the worker
queued itself in 118 of 284 runs in a VM test with incompressible zswap
data.

Check PF_MEMALLOC before trying the limits. Reclaim charges then skip
memory.high, as they can already go over memory.max. Drop the
PF_MEMALLOC check in memcg_enforce_high(), which no longer sees them.

Other effects:
- As before, the check reads current, so it also catches interrupts on
  a PF_MEMALLOC task such as kswapd. Softirqs set PF_MEMALLOC
  themselves for swap over network, so the check can't be limited to
  task context.
- These charges no longer charge a batch or refill the per-cpu stock.
- MEMCG_MAX still goes to the first cgroup that the charge puts over
  its limit. On cgroup v1, memory.failcnt no longer counts them.
- high_work can still run again and again when there is nothing left
  to reclaim. This only stops reclaim from queuing more reclaim.

Link: https://patch.msgid.link/20261030205418.341214-3-shakeel.butt@linux.dev
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Michal Hocko <mhocko@suse.com>
Acked-by: Muchun Song <muchun.song@linux.dev>
Acked-by: Michal Hocko <mhocko@sus.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Tejun Heo <tj@kernel.org>
Cc: Harry Yoo <harry@kernel.org>

 mm/memcontrol.c |   29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

--- a/mm/memcontrol.c~memcg-force-charges-from-reclaim-before-trying-the-limits
+++ a/mm/memcontrol.c
@@ -2774,7 +2774,6 @@ static void memcg_enforce_high(struct me
 	 * when it rechecks the overage and simply bail out.
 	 */
 	if (current->memcg_nr_pages_over_high > MEMCG_CHARGE_BATCH &&
-	    !(current->flags & PF_MEMALLOC) &&
 	    gfpflags_allow_blocking(gfp_mask))
 		__mem_cgroup_handle_over_high(gfp_mask);
 }
@@ -2799,6 +2798,21 @@ retry:
 	if (consume_stock(memcg, nr_pages))
 		return ret;
 
+	/*
+	 * Reclaim may need memory to free memory. Let it go over the
+	 * limits for a while rather than fail or OOM kill. Doing this
+	 * before trying the limits also skips memory.high, so the
+	 * high_work worker can't queue itself from its own reclaim.
+	 */
+	if (unlikely(current->flags & PF_MEMALLOC)) {
+		/* Find the cgroup this charge puts over its limit, if any. */
+		for (mem_over_limit = memcg; mem_over_limit;
+		     mem_over_limit = parent_mem_cgroup(mem_over_limit))
+			if (mem_cgroup_margin(mem_over_limit) < nr_pages)
+				break;
+		goto force;
+	}
+
 	if (!allow_spinning)
 		/* Avoid the refill and flush of the older stock */
 		batch = nr_pages;
@@ -2821,15 +2835,6 @@ retry:
 		goto retry;
 	}
 
-	/*
-	 * Prevent unbounded recursion when reclaim operations need to
-	 * allocate memory. This might exceed the limits temporarily,
-	 * but we prefer facilitating memory reclaim and getting back
-	 * under the limit over triggering OOM kills in these cases.
-	 */
-	if (unlikely(current->flags & PF_MEMALLOC))
-		goto force;
-
 	if (unlikely(task_in_memcg_oom(current)))
 		goto nomem;
 
@@ -2925,9 +2930,9 @@ force:
 out:
 	/*
 	 * Don't forget to raise a MEMCG_MAX event for forced or rejected
-	 * requests.
+	 * requests. mem_over_limit is NULL if a PF_MEMALLOC charge fits.
 	 */
-	if (!raised_max_event)
+	if (!raised_max_event && mem_over_limit)
 		__memcg_memory_event(mem_over_limit, MEMCG_MAX, allow_spinning);
 
 	return ret;
_

Patches currently in -mm which might be from shakeel.butt@linux.dev are

memcg-warn-when-memory-cgroup-ids-run-out.patch
memcg-add-nmi-stat-deltas-before-marking-the-css-updated.patch
memcg-make-memcg_uncharge_kmem-nmi-safe.patch
percpu_ref-make-get-and-put-nmi-safe-where-this_cpu-ops-are-not.patch
percpu_ref-defer-the-release-function-when-the-last-put-is-in-nmi.patch

