Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942465;
	b=kBk4bHH5dmuPf8khJtCPRHsGM5kQbmKJI18STI1rGHSwPMCjjjM4sswrvZ+8n+Checix
	 zyuqw24/L5LZJEM3nciQqdTzNCygSKQY2v1EcD2/RKsSrVuaXQZVEHe3S0HWJMKeTlQZS
	 6jUPz3hEVAnnY/DgXmA/g0akRtQphkcoE1eeUjcRKAVzY4X6YaQYSAXDZo+WKyPzBmOAv
	 L4ymqKrTeGuKNQQqV0ZnMJKazQog4kircgXXlLRUML0ICaU0iovB5jqjAXPzimdzSfEZc
	 8cv3PDS69q5++EVAKn6HXIYq9zVISkVI8u1dU4U6Cre2b1VXHkaDBJoW5oWpkA4O6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942465;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=vDG7A86XTWSolVncA8fYXk7lC+FIJsJUiAgSyrtLQ5w=;
	b=CPndRG2HK4eoWA6gtdTw42RKNKH/9XDuJlqaN8gonq/f6XrICgyXL+r6vkPGxIeO4BTF
	 pkBfAeiF2beJU/pptKFZFkGxmzm1eeKpgLV2s42qNqE/AWoH665LgRcF/CvNdrylgrzJH
	 cMtOJyNQRizeslAEiUdhsPxj1mT9nue54hTpqCf1x0QH46NuHapZ5adan3/hre/I0wZUo
	 Dm6MlWKH54SsrpDHKJvL3tYQ+2YC+2Mbf/f1obUKSXDWP3rOU+BO2JqKupQwJJdyRScUh
	 nLn/3aEb6+jwahjtPYJVG7DDwB5Z4bvKuMmjAOySMbYqx8iKsbO+LUyrqOKNa0rI1Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YE4eA7vE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD87606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YE4eA7vE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060601F00936;
	Thu, 10 Dec 2026 22:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942465;
	bh=vDG7A86XTWSolVncA8fYXk7lC+FIJsJUiAgSyrtLQ5w=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=YE4eA7vExxh4kJK9xqvfAoLbVEGz4EgOM4CCBXyCUdqgYptbq8AY3CoZbz30RQOd1
	 RxInKsvZO5gylsq05yf32BZyA8CWpH4LpUtlDvEtoBAMLNSAN5BQs1ZmXttiRKO83B
	 qDnwAKKqaUqo/AEBKaRo/tnSH1XoIx6EBzfSR0pM=
Date: Thu, 10 Dec 2026 14:41:04 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,hannes@cmpxchg.org,
	shakeel.butt@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124020800.2313930-1-shakeel.butt@linux.dev>
References: <20261124020800.2313930-1-shakeel.butt@linux.dev>
Subject: [merged mm-stable] memcg-warn-when-memory-cgroup-ids-run-out.patch removed from -mm tree
Message-Id: <20261210224105.060601F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: memcg: warn when memory cgroup IDs run out
has been removed from the -mm tree.  Its filename was
     memcg-warn-when-memory-cgroup-ids-run-out.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shakeel Butt <shakeel.butt@linux.dev>
Subject: memcg: warn when memory cgroup IDs run out
Date: Mon, 23 Nov 2026 18:08:00 -0800

Every memory cgroup gets a 16-bit private ID, so a host can have at most
65,535 of them at a time, counting dead ones.  A dead memcg keeps its ID
as long as any swap slot still records it.  On Meta hosts that create many
short-lived cgroups, dead cgroups held this way filled the whole ID space.
After that, every mkdir of a cgroup with the memory controller failed
with -EBUSY: systemd could not start units, and container setup failed.

This was hard to see:

- Nothing is logged when the ID allocation fails. The only sign is
  -EBUSY from mkdir.
- Since commit 8290f45995f5 ("memcg: move memcg private ID refcount to
  objcg"), a dead memcg is freed even while swap still holds its ID. So
  nr_dying_subsys_memory in cgroup.stat can be 0 while the IDs run out.

Print a rate limited warning when the ID allocation fails because all IDs
are in use.

Link: https://patch.msgid.link/20261124020800.2313930-1-shakeel.butt@linux.dev
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>

 mm/memcontrol.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/mm/memcontrol.c~memcg-warn-when-memory-cgroup-ids-run-out
+++ a/mm/memcontrol.c
@@ -4302,8 +4302,12 @@ static struct mem_cgroup *mem_cgroup_all
 
 	error = xa_alloc(&mem_cgroup_private_ids, &memcg->private_id, NULL,
 			 XA_LIMIT(1, MEM_CGROUP_ID_MAX), GFP_KERNEL);
-	if (error)
+	if (error) {
+		if (error == -EBUSY)
+			pr_warn_ratelimited("memcg: all %lu memory cgroup IDs are in use, cannot create a new memory cgroup\n",
+					    MEM_CGROUP_ID_MAX);
 		goto fail;
+	}
 	error = -ENOMEM;
 
 	memcg->vmstats = kzalloc_obj(struct memcg_vmstats, GFP_KERNEL_ACCOUNT);
_

Patches currently in -mm which might be from shakeel.butt@linux.dev are

memcg-add-nmi-stat-deltas-before-marking-the-css-updated.patch
memcg-make-memcg_uncharge_kmem-nmi-safe.patch
percpu_ref-make-get-and-put-nmi-safe-where-this_cpu-ops-are-not.patch
percpu_ref-defer-the-release-function-when-the-last-put-is-in-nmi.patch

