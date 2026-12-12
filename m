Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065608;
	b=QqRz5Tw711/swWaYcdqiCoAO5XbzHhxshntkpeGIchLEczYM7odAOoNU4tCX3NRfVKKs
	 XcJxaKkkAkzJJrRO6RJ9owCd/F0nDw6/RdU44wIcCGM18DTxIptH/82oQL7mtujI/20ot
	 wa6uk5dipEsjlqRli70WOQvq4CR1+JzvtNP1TohjlkNuXimlgVxOnnPFlpmgfysyCccjQ
	 zcHm+bSd40+GpEVzVdrD8VxmSfuukM1cwZwaQmiuJpivvLgVBWUI8ruSNNIyNziLNyWmT
	 Y5OWWweG7X7DPPB8FETc/JLlSxzj1WvRmsMT0R04oJFM1OwGEP3CYe6xzzex5qXzlXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065608;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=u4I41R6EBhZpJiCNYM4iiR9Uv7qJjNq7YTdu9LwdrGg=;
	b=OAXBdpXTLEZjgqm5krhSwntgZ7SqO8qjOwQD9JXG6DJfmsm1PKcVZz8Qn8TS21GRNbYJ
	 Rc6w0R/7pXR/4K1X46hbFxRwp0Smse9yIu4I+W65mrYrIZlxGXcHqOHi/c87OQQowsrUN
	 CUR86vqwMNasnasx8KfzmUidSIHEeguG7/e8D6tE+Fub9WOWAQ3NnqL54N2H+sk0tSb1q
	 m3W/F4Wf9vmVua7olaPWeLuz/GxCjrPjh+yXee03A8BHdBYuBHw8Gf9Ng4CDzm4lS8Jdt
	 6UzyCPFX4TV2Ze3qpgyA9s+LDh8kAPmtqUFP1CmsgdKRHGCb0nAxWphbus8hkXuDs3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Kx8jFPXK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA31606A336
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Kx8jFPXK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3EFE1F00936;
	Sat, 12 Dec 2026 08:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065608;
	bh=u4I41R6EBhZpJiCNYM4iiR9Uv7qJjNq7YTdu9LwdrGg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Kx8jFPXKZE4d4SvFAWf2rdgg/k4Sf7AgIj9+eQW+eWunNA5JWRVcOmlOp24FpIFu2
	 jTPDkcwo1KG+GkZ2rly9WGurdrXn8QYsxegcnseIHiRCJWh+QIwe1t5netQIFcG18D
	 8otW+P13tmuk+u1pHC8mtCYmqyBIB5eGaebQZFuk=
Date: Sat, 12 Dec 2026 00:53:28 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,tj@kernel.org,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	harry@kernel.org,hannes@cmpxchg.org,ast@kernel.org,shakeel.butt@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204215709.4129739-3-shakeel.butt@linux.dev>
References: <20261204215709.4129739-3-shakeel.butt@linux.dev>
Subject: [merged mm-stable] memcg-make-memcg_uncharge_kmem-nmi-safe.patch removed from -mm tree
Message-Id: <20261212085328.A3EFE1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: memcg: make memcg_uncharge_kmem() NMI safe
has been removed from the -mm tree.  Its filename was
     memcg-make-memcg_uncharge_kmem-nmi-safe.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shakeel Butt <shakeel.butt@linux.dev>
Subject: memcg: make memcg_uncharge_kmem() NMI safe
Date: Fri, 04 Dec 2026 13:57:09 -0800

On architectures where this_cpu operations are not NMI safe but atomics
are (CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC), MEMCG_KMEM updates that can
run in NMI must go through account_kmem_nmi_safe().  The objcg charge and
uncharge paths do, but memcg_uncharge_kmem() still calls mod_memcg_state()
directly.

memcg_uncharge_kmem() runs in NMI when kmalloc_nolock() or kfree_nolock()
has to evict an object stock slot that holds at least a page of charged
bytes:

  __refill_obj_stock()
    drain_obj_stock_slot()
      memcg_uncharge_kmem()
        mod_memcg_state()

If the NMI interrupted mod_memcg_state() on the same CPU, the nested
read-modify-write of the per-CPU MEMCG_KMEM counter, or of the rstat
update counter, loses one of the two updates.

Use account_kmem_nmi_safe() in memcg_uncharge_kmem().  Outside NMI it
still calls mod_memcg_state(), so nothing changes there.

Hitting this needs slub_debug, because on these architectures
kmalloc_nolock() only works on slab debug caches.  It also needs a base
page size below 64K, because an object stock slot holds at most U16_MAX
bytes, and a kernel without PREEMPT_RT, where local_trylock() always fails
in NMI.

Kernels without commit afe9ae3fda96 ("mm: memcontrol: factor out memcg
kmem uncharge sequence") have the same mod_memcg_state() call open-coded
in drain_obj_stock_slot(), or in drain_obj_stock() in older ones. 
Backports to them need the change there.

Link: https://patch.msgid.link/20261204215709.4129739-3-shakeel.butt@linux.dev
Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Tejun Heo <tj@kernel.org>

 mm/memcontrol.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/memcontrol.c~memcg-make-memcg_uncharge_kmem-nmi-safe
+++ a/mm/memcontrol.c
@@ -138,10 +138,11 @@ bool mem_cgroup_kmem_disabled(void)
 }
 
 static void memcg_uncharge(struct mem_cgroup *memcg, unsigned int nr_pages);
+static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val);
 
 static void memcg_uncharge_kmem(struct mem_cgroup *memcg, unsigned int nr_pages)
 {
-	mod_memcg_state(memcg, MEMCG_KMEM, -nr_pages);
+	account_kmem_nmi_safe(memcg, -nr_pages);
 	memcg1_account_kmem(memcg, -nr_pages);
 	if (!mem_cgroup_is_root(memcg))
 		memcg_uncharge(memcg, nr_pages);
_

Patches currently in -mm which might be from shakeel.butt@linux.dev are


