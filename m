Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931624;
	b=gecemrLbQ7Mzvd5ladr1VMflLsDo2KQJzNNVfUwuZ3QJWnynFU8/k30SLJ/XpsmBOMqW
	 uMCis6QseC7pRccjweUAeA96wt+tsf7Jir6bj61MrIE0cVzUJ8AiHEJzzt7S8n5fGYUCZ
	 G4CFqov67+sSwSUG8YKa/wO+vogXrGYZRqOHC1AGJMAaKGeyFd0+iy4+eQY8ypw189GNQ
	 76Y5SoIFiSM+i83iTuMM99z2s9QK73o4IyyFEvbEksnFHJVTn74B5jDXxxmdTkMSoem54
	 PfhBYrrFaExzr9AdZaYtbzIrPW6GP8z9+a6lFWaxslBHoTpUnGs88sHqQLreXTo9+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931624;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+XpkRD776DZ2nekEmcRuTYi2Jz5+zmzzcfNajgksD6Y=;
	b=vdIeOqEZMMXMQA+1Kk+GOC4QQ01OmRt4UuUnRNFY40O2w576t7MZ0bcLt8v1vOMS2u+C
	 G5Ymy8x34hga07TaL3uEW5XkN3ckTm9AVKKYNm+ERX75xMWo51B1Jkz0ebsFBxpWkNGfO
	 K2ldAslccbsVJCrZAuXVVtDPVXUmJguvzPqpfg1SfXVz3gGz80viPOtvK2OujO8ykgmmT
	 xHHyyimxQUWIH/bPyJxhs7CArXQ7nax0HKAyERP6WxipfX2Oq3VECw8IUgsGojdsev3qp
	 K3qey8XlrfFDWxYVVmayNM/e3y8NNMf8fG4Jj2vNZ8oNEWBiQlfMCekpiuyc9cAVdSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eVrtCLIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4957606A32F;
	Thu, 10 Dec 2026 19:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eVrtCLIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FB561F00936;
	Thu, 10 Dec 2026 19:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796931624;
	bh=+XpkRD776DZ2nekEmcRuTYi2Jz5+zmzzcfNajgksD6Y=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=eVrtCLIh2EuJD244dRJjWZZ70ilOAN+ykMcjbSiP+dyIMonT6Fqaqmo9Dnh9hj4hb
	 8FQ7kc6tN+KhI+lAvwhT6ELOyXdAvJT3QWM862z+8t1xfw48Iqjpru86wyMbqMDAqn
	 QQ6w0K+u3gArkwrGrLwZLAIyn31oVcMKz9CC+9KQ=
Date: Thu, 10 Dec 2026 11:40:23 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	hannes@cmpxchg.org,zhuhui@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
Subject: + revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch added to mm-unstable branch
Message-Id: <20261210194024.5FB561F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
has been added to the -mm mm-unstable branch.  Its filename is
     revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch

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
From: Hui Zhu <zhuhui@kylinos.cn>
Subject: Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
Date: Thu, 10 Dec 2026 16:38:55 +0800

This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.

The dying-memcg stat redirection relies on a synchronization contract: an
updater that observes !CSS_DYING must land its per-cpu increment before
reparent_state_local() moves the local stats to the parent.  The original
code held rcu_read_lock() across the check and the update, and the css
kill path keeps at least two RCU grace periods between setting CSS_DYING
and reparenting (percpu_ref_kill_and_confirm() + queue_rcu_work()), which
drains any in-flight updater.

The reverted commit dropped the RCU lock from the fast path and only
disabled preemption later, at get_cpu() inside __mod_memcg_state().  On
PREEMPT_RCU the updater can be preempted between the CSS_DYING check and
the update; the context switch reports a quiescent state, the grace period
completes, and reparenting runs before the increment lands.  The delta is
then stranded in the dying child and lost permanently.  This affects local
stats only (cgroup v1 memory.stat, lruvec state_local/ shadow), typically
via workingset_refault(); v2 hierarchical stats uploaded through the rstat
tree are unaffected.  CONFIG_PREEMPT_NONE/VOLUNTARY are unaffected as
there is no schedule point in the window.

An alternative fix was attempted: move get_cpu()/put_cpu() into the helper
and preempt_disable() before the CSS_DYING check, so no quiescent state
can be reported between check and update.  This closes the race but
regresses the fast path.

Testing was done in QEMU (x86_64, 10 vCPU, 8G, KVM) with PREEMPT_DYNAMIC +
PREEMPT_RCU, CONFIG_MEMCG_V1=y, classic LRU (lru_gen=0) and preempt=full. 
Correctness used a deterministic A/B race test: a debug patch widens the
check->update window of workingset_refault() updates and counts increments
that land after reparenting (debugfs "stranded").  The optimized kernel
stranded 50/50 rounds (positive control); the preempt_disable fix stranded
0/50, confirming it fixes the race.  Performance used an anon churn
benchmark (madvise(MADV_DONTNEED) + refault loop in a memcg, pages/s
median of 7 runs), with an A/B/A boot order to cancel drift.  The fix
measured ~1.2% slower than the optimized kernel and ~0.5% slower than this
revert (1172714 vs 1178173 pages/s).

The unconditional rcu_read_lock() restored here is only a nesting count
under PREEMPT_RCU, so reverting fixes the race at lower cost than the
preempt_disable fix and avoids its overhead.  Revert the optimization.

Link: https://patch.msgid.link/20261210083855.482119-1-hui.zhu@linux.dev
Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Muchun Song <muchun.song@linux.dev>
Closes: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |   14 --------------
 1 file changed, 14 deletions(-)

--- a/mm/memcontrol.c~revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying
+++ a/mm/memcontrol.c
@@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
 static inline struct mem_cgroup *
 get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 {
-	/*
-	 * Fast path: the caller holds a reference to @memcg, so reading
-	 * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
-	 * is only needed to walk up to a non-dying ancestor, which
-	 * happens only while a memcg is actually being offlined.
-	 */
-	if (!memcg_is_dying(memcg)) {
-		*rcu_locked = false;
-		return memcg;
-	}
-
 	rcu_read_lock();
 	*rcu_locked = true;
 
@@ -937,9 +926,6 @@ get_non_dying_memcg_start(struct mem_cgr
 
 static inline void get_non_dying_memcg_end(bool rcu_locked)
 {
-	if (!rcu_locked)
-		return;
-
 	rcu_read_unlock();
 }
 
_

Patches currently in -mm which might be from zhuhui@kylinos.cn are

mm-mglru-use-a-smaller-batch-in-fill-drain_evictable.patch
mm-mglru-reset-the-mm-iteration-cursor-in-try_to_inc_max_seq_nowalk.patch
mm-memcg-fix-zero-throttle-delay-on-32-bit-kernels.patch
mm-memcg-fix-memoryhigh-throttle-lost-to-u64-overflow.patch
revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch

