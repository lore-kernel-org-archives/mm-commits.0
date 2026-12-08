Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714434;
	b=2d90BA1ti57jzSl3pSaK6Ur0rDUriwlD0Bbad4NAktJRZ2ejujzbl8L9gf+/6zi4PD1T
	 7wB16LqAYzo6bhrlNWleDMpfKIcuxRTtVCKszhqF+g7lwB2iPzJQc2aJlhhHsJPrSYNxs
	 JveuzRZKSTeu9GgfvI3i/wSNGAC65PG5nEgchPL0ftqcwOmQ9w5aQ5YqBqSW3ZmJemFhn
	 4nbQa8w4IioWrtz/+gFUW9avaQOAbWlghWgYF9A4JEX1JmETKNSTfFV7IbbDU6q+QGahm
	 Wa0FO0ydqq1DfDjdHJJg0zgpRPyjZyKXTDgHCcAdWQbnov4fUH6xhaacfHNFH/IbASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714434;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xPRhlWGjxAh3GKGyb9YubqcVKZ0ukTqSANpsvNc6+iY=;
	b=UMg8szm0LnfyGkARnNwcMkKjSEsheQe4rsJ+M14tBdRMmIsXMxS5z9AdDh1OajGrL9c0
	 uvWHwam/V0VBvDw+C7c+RCNU7dt+y6El/tfuRvjHe43tlmwz6qirbxxAYAQXbW8ZYJjWf
	 yyzwO7zhAQkrkx7sz9/CzN+CqCmgYrzAIuHSLAKMTkyXPtZdW3lnmZZd0cSKbT104Rlqf
	 L5fWoIfcIxdt3MymPb2M3l0rkjRChL+/vrIvvUYS2znm7OJR+J36iezAxs4Xk4+5Z5YrK
	 g8eFgUJ1axFxn97B/WrTPj41hboBXDO79wwwPzYJQe5kCHytmOlMcvZNUG673gcCA5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DOZ9IGIb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85097606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 07:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DOZ9IGIb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E395C1F0092B;
	Tue,  8 Dec 2026 07:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796714434;
	bh=xPRhlWGjxAh3GKGyb9YubqcVKZ0ukTqSANpsvNc6+iY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DOZ9IGIbQxo5xwQv1v1Asxm6sfj3jyJaLRH0Ub4mE2MDJa0xLvNZFds57YP19Qk8e
	 Oka139G+Oajee+1hcdV+d1m4xePoEbX5kU/daVSHijc0fZpL0fK3ZcaPgF0J3d1EJ/
	 7qpNhGGUoxcaax0n9NCQPMEh8b0x1qRsTGKii5S8=
Date: Mon, 07 Dec 2026 23:20:33 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,skhan@linuxfoundation.org,shakeel.butt@linux.dev,
	rppt@kernel.org,rdunlap@infradead.org,qi.zheng@linux.dev,mhocko@suse.com,
	liam@infradead.org,kasong@tencent.com,hanchuanhua@xiaomi.com,
	hanchuanhua802@gmail.com,david@kernel.org,corbet@lwn.net,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,axelrasmussen@google.com,
	baohua@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203084013.13396-1-baohua@kernel.org>
References: <20261203084013.13396-1-baohua@kernel.org>
Subject: + mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch added to mm-unstable branch
Message-Id: <20261208072033.E395C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Date: Thu, 3 Dec 2026 16:33:50 +0800
has been added to the -mm mm-unstable branch.  Its filename is
     mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch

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
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 16:33:50 +0800
Subject: fix-mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command.patch

Also mention that the swappiness override can override the memcg's
swappiness in cgroup v1.

Link: https://patch.msgid.link/20261203084013.13396-1-baohua@kernel.org
Signed-off-by: Barry Song <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: David Hildenbrand <david@kernel.org>
Cc: <hanchuanhua802@gmail.com>
Cc: <hanchuanhua@xiaomi.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>

 Documentation/admin-guide/mm/multigen_lru.rst |   18 ++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

--- a/Documentation/admin-guide/mm/multigen_lru.rst~mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix
+++ a/Documentation/admin-guide/mm/multigen_lru.rst
@@ -125,10 +125,11 @@ generation ``max_gen_nr+1``:
     ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
 
 ``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
-and the valid range is [0-200, max]. If it is set to ``0``, the page
-table walk skips anon and shmem VMAs; if it is set to ``max``, it skips
-file VMAs other than shmem; otherwise, it scans both. For any nonzero
-value, anon and shmem VMAs are scanned even when swap is off.
+or ``memory.swappiness`` in cgroup v1. The valid range is [0-200, max].
+If it is set to ``0``, the page table walk skips anon and shmem VMAs;
+if it is set to ``max``, it skips file VMAs other than shmem; otherwise,
+it scans both. For any nonzero value, anon and shmem VMAs are scanned
+even when swap is off.
 ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
 employs heuristics to reduce the overhead, which is likely to reduce
 the coverage as well.
@@ -153,10 +154,11 @@ generations less than or equal to ``min_
 
 ``min_gen_nr`` should be less than ``max_gen_nr-1``, since
 ``max_gen_nr`` and ``max_gen_nr-1`` are not fully aged and therefore
-cannot be evicted. ``swappiness``
-overrides the default value in ``/proc/sys/vm/swappiness`` and the valid
-range is [0-200, max], with max being exclusively used for the reclamation
-of anonymous memory. ``nr_to_reclaim`` limits the number of pages to evict.
+cannot be evicted. ``swappiness`` overrides the default value in
+``/proc/sys/vm/swappiness`` or ``memory.swappiness`` in cgroup v1.
+The valid range is [0-200, max], with ``max`` being used exclusively
+for the reclamation of anonymous memory. ``nr_to_reclaim`` limits
+the number of pages to evict.
 
 A typical use case is that a job scheduler runs this command before it
 tries to land a new job on a server. If it fails to materialize enough
_

Patches currently in -mm which might be from baohua@kernel.org are

arm64-vmalloc-allow-arch_vmap_pte_range_map_size-to-batch-multiple-cont_pte.patch
mm-vmalloc-extend-page-table-walk-to-support-larger-page_shift-sizes-and-eliminate-page-table-rewalk.patch
mm-vmalloc-map-contiguous-pages-in-batches-for-vmap-if-possible.patch
mm-vmalloc-align-vm_area-so-vmap-can-batch-mappings.patch
mm-mglru-avoid-placing-rejected-folios-below-populated-gen.patch
mm-mglru-run-aging-when-one-type-is-drained.patch
mm-mglru-run-aging-when-one-type-is-drained-fix.patch
mm-mglru-restrict-eviction-accounting-to-eligible-zones.patch
mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch
mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch
mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch

