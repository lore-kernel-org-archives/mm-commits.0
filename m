Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065607;
	b=f5rupSFDXEPCb9J7aiIdHITUcm0bbA1P6RWiR3XQoFvJMCzICWrSZkoJIA89ic+4WwlT
	 S/1pCXu5VxUCkmiZQbxRGZGF+vVB3jVSPk81jPl8g4lWgF7LRnDuEs8UdJY8lD1i3A20S
	 gw1E6Y0RTTC510L+JEwnQTwtbdd4HbCREQSAcObHP+1tSMxJOJ+h6D0601zeFgIdamYf/
	 4R4haDSzB3ycAETYgwwfj4i6Ya24gcmydTz+Yf/l4X7X+5MER+fg6Ycn8Z6KMOMUhzegO
	 p863NKUI4EuakwYJA6VnT/IbdRiUBQnn0pRAnJckzgN9D69njNCGsllHMTwfI1uNWLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065607;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nWAD9Mvoue86uJucwRbtbRr2IQ+cLnLh/RkWVS+NoqQ=;
	b=ZE/6yUvPURTDN6PAYjW125BZKZfSGx6lTbreUwfwyKdoaCJc6NdY12GnIi5yhziA9rIi
	 WxlSALjCL5R9exqailPejOd3TfigYSsIYKCv+LKf7Q4aoIEen7MX0YBhjO5KOFGKSt0bY
	 clA0lzrJD+oPSu+zJY/uBUVT3k0e7oA2x6w+k9iaV/eK26ipTz1TGdocidTZm7HvFjZGy
	 4DeqErlwxK30hvtDXlQruz6GoX0eYSRbr1JfUPR1o9SFbQ8pQZtSdzwNkEEYlLrDI/urT
	 pReXBSPy4iwSMC+jd2Ofe5lPsL07Jl3toTyoDEd5xD34bLuVbkGazCtXrAmkc/4O9Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=y9HZinTU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8A960A2613
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=y9HZinTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742B91F01562;
	Sat, 12 Dec 2026 08:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065607;
	bh=nWAD9Mvoue86uJucwRbtbRr2IQ+cLnLh/RkWVS+NoqQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=y9HZinTUl+nqrCxwG6I+rZIWH8Tu3fgyasVOZvmPxGKoL5JRvBk0tyv2D6wvpAw14
	 WKuQNetMURRbFg+W8/JgoQ0zqEV6HdrLJavGVDYPUBjTt9mdhuu8tQtu1Zd7bPcE4z
	 S8jbVc8Skxa2k+dig2kOG1QepiBixv/MTZgNN+ng=
Date: Sat, 12 Dec 2026 00:53:27 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,tj@kernel.org,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	harry@kernel.org,hannes@cmpxchg.org,ast@kernel.org,shakeel.butt@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204215709.4129739-2-shakeel.butt@linux.dev>
References: <20261204215709.4129739-2-shakeel.butt@linux.dev>
Subject: [merged mm-stable] memcg-add-nmi-stat-deltas-before-marking-the-css-updated.patch removed from -mm tree
Message-Id: <20261212085327.742B91F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: memcg: add NMI stat deltas before marking the css updated
has been removed from the -mm tree.  Its filename was
     memcg-add-nmi-stat-deltas-before-marking-the-css-updated.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shakeel Butt <shakeel.butt@linux.dev>
Subject: memcg: add NMI stat deltas before marking the css updated
Date: Fri, 04 Dec 2026 13:57:08 -0800

Patch series "memcg: fix memcg stat updates made in NMI".

Two fixes for memcg stat updates made in NMI.  Both affect only the
architectures where this_cpu operations are not NMI safe but atomics are
(CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC: powerpc, sparc64, and arm and sh
where cmpxchg is NMI safe).  There, stat updates made in NMI go to
atomics, and flush_nmi_stats() folds them in when the css is flushed.

Patch 1 fixes the order in account_kmem_nmi_safe() and
account_slab_nmi_safe().  They mark the css for flushing before they add
the delta, so a flush on another CPU can run in between and miss the
delta.  The delta then waits for the next update of that memcg, or never
reaches the ancestors if the memcg is freed first.

Patch 2 sends the MEMCG_KMEM update in memcg_uncharge_kmem() through
account_kmem_nmi_safe().  memcg_uncharge_kmem() runs in NMI when
kmalloc_nolock() or kfree_nolock() evicts an object stock slot, and it
still calls mod_memcg_state(), whose per-CPU read-modify-writes are not
NMI safe there.  Hitting it also needs slub_debug and a page size below
64K.

A separate series makes percpu_ref gets, puts and releases NMI safe.  The
two series don't depend on each other.

Testing:

- Built for x86-64 (W=1 on mm/memcontrol.o at each patch), and for
  ppc64le with 4K pages and ppc32 with LLVM, where
  CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC=y.

- On x86-64 with ARCH_HAS_NMI_SAFE_THIS_CPU_OPS turned off, so that the
  atomic NMI paths are used, a test runs kmalloc_nolock() and
  kfree_nolock() in NMI, through a self NMI IPI, across 8 memcgs.
  memcg_uncharge_kmem() ran in NMI 7 or 8 times per run, and afterwards
  MEMCG_KMEM matched the page counter in every memcg. The race that
  patch 1 fixes needs a flush to land between two instructions, and the
  test does not reproduce it.

- The cgroup selftests test_core, test_kmem and test_memcontrol in a VM
  give the same results with and without the series. The test cases
  that fail in that VM also fail on the base kernel.


This patch (of 2):

On CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC architectures,
account_kmem_nmi_safe() and account_slab_nmi_safe() keep stat updates made
in NMI in atomics, which flush_nmi_stats() folds in when the css is
flushed.  Since commit 8dcb0ed834a3 ("memcg: cgroup: call
css_rstat_updated irrespective of in_nmi()"), they mark the css updated
first and add the delta second.  Regular stat updates do it the other way
around.

With this order, a flush on another CPU can take the css off the update
list and run flush_nmi_stats() between the two steps.  The delta then
lands after the flush, while the css is no longer on the update list.  It
waits there until the next update marks the css again.  If the memcg is
freed first, the delta never reaches the ancestors, because
css_rstat_exit() only flushes csses that are on the update list.

Add the delta first.  If the css is not on the update list yet,
__css_rstat_updated() puts it there with fully ordered cmpxchg operations,
so a flush that takes the css off the list also sees the delta.  If the
css is already on the list, a concurrent flush can still miss the update. 
That is the race described in css_process_update_tree(), which regular
updates have too.

Link: https://lore.kernel.org/20261204215709.4129739-1-shakeel.butt@linux.dev
Link: https://patch.msgid.link/20261204215709.4129739-2-shakeel.butt@linux.dev
Fixes: 8dcb0ed834a3 ("memcg: cgroup: call css_rstat_updated irrespective of in_nmi()")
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

 mm/memcontrol.c |   14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

--- a/mm/memcontrol.c~memcg-add-nmi-stat-deltas-before-marking-the-css-updated
+++ a/mm/memcontrol.c
@@ -3011,12 +3011,15 @@ static inline void account_slab_nmi_safe
 	} else {
 		struct mem_cgroup_per_node *pn = memcg->nodeinfo[pgdat->node_id];
 
-		/* preemption is disabled in_nmi(). */
-		__css_rstat_updated(&memcg->css, smp_processor_id());
 		if (idx == NR_SLAB_RECLAIMABLE_B)
 			atomic_add(nr, &pn->slab_reclaimable);
 		else
 			atomic_add(nr, &pn->slab_unreclaimable);
+		/*
+		 * Mark the css after the update, like regular stat updates
+		 * do. Preemption is disabled in_nmi().
+		 */
+		__css_rstat_updated(&memcg->css, smp_processor_id());
 	}
 }
 #else
@@ -3235,9 +3238,12 @@ static inline void account_kmem_nmi_safe
 	if (likely(!in_nmi())) {
 		mod_memcg_state(memcg, MEMCG_KMEM, val);
 	} else {
-		/* preemption is disabled in_nmi(). */
-		__css_rstat_updated(&memcg->css, smp_processor_id());
 		atomic_add(val, &memcg->kmem_stat);
+		/*
+		 * Mark the css after the update, like regular stat updates
+		 * do. Preemption is disabled in_nmi().
+		 */
+		__css_rstat_updated(&memcg->css, smp_processor_id());
 	}
 }
 #else
_

Patches currently in -mm which might be from shakeel.butt@linux.dev are


