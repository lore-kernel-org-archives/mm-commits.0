Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942538;
	b=iT/TW86ck9Pgl90s+Bqdqo7m3Sr8yCJJOJvqk20NwIZzYc4cvAvUMQPfM16+0TYQX88r
	 0/S/5mMQ3cIxZG+k/HnIHPc9wq3qJ/wAimWmt7PsVkKnRrVdweTZyo43L4iw+583h7w2N
	 r06K17dIOeXBZ3u5y9PEL6IpwsD7UcH9j5eDxIlq3jGtpAbnw2mrYIi2jU/UZf6KXaBcM
	 N3fc4CiJuj3CaM+nLpkFnrUF5WkbFvz6upuSo/Gfl3dwWQ168Yn8tnr6016eDQt4lCnBw
	 goJksKB7XcpSdq3oI/C4THt9hmD33iUCr9O/tfByr1fXGdrzXhYdKaq9KZxrR1b5b2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942538;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6sctE7dGH1/hFOxqSNLjsRrLTfs3RUj/DBP+pI/JVVs=;
	b=elTP0mrBkdTprGj6yW8XFRiaYIQpQ+fA1s+NxcACiZaPFOPLYMTD/RKAzElbEyeI4rx4
	 UeGlEjzbluB2VuXkPNxQNbvyg/OdSKTf7sp63qxjy2yTf4q4LnU2V++RrYzLeTCgvNusU
	 LZlzm3+yp6p7r9HHBUx42d+dVE2eIHYQ+4/Ql+phuDUh2fqW+arPzijNpsQzaIaSM5f4B
	 bzteAibIqI1fsg+ucMtokLzRZZWqX62Ybnns63ZQrTRocvFwsAoTpBBoARMCpuD6dTPE6
	 yRdPRUqxthacQVEctWYWYH958TkMWO3H+ilHZ8g4+ayZujD23jcWZ4Fmdv63EOKqpOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uAFMwHhN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF41606A32D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uAFMwHhN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A722F1F0092B;
	Thu, 10 Dec 2026 22:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942538;
	bh=6sctE7dGH1/hFOxqSNLjsRrLTfs3RUj/DBP+pI/JVVs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uAFMwHhNboHXTa2eknWShygwlvvo80PBe23wlxy6RHhD7PnhhkBdoef53EHVCZhFT
	 dDYNrRhP9TF98gmXU+Iv/ra74bl1fvB4YdWCbGoaTIPm0XW9pBzc1y+02huS8Ppqiu
	 FiGZ7bOUR3dD+lPxyLwD8wlAdDyTz7BhhxkBZp94=
Date: Thu, 10 Dec 2026 14:42:18 -0800
To: mm-commits@vger.kernel.org,xu.xin@linux.dev,willy@infradead.org,
	vbabka@kernel.org,surenb@google.com,shakeel.butt@linux.dev,rppt@kernel.org,
	pfalcato@suse.de,mhocko@suse.com,ljs@kernel.org,liam@infradead.org,
	kees@kernel.org,josef@toxicpanda.com,joey.gouly@arm.com,jannh@google.com,
	hughd@google.com,gourry@gourry.net,david@kernel.org,chengming.zhou@linux.dev,
	catalin.marinas@arm.com,bunk@stusta.de,azpijr@gmail.com,
	a.p.zijlstra@chello.nl,aaw@google.com,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261121-some-more-ai-fixes-v1-6-236e925d9b64@kernel.org>
References: <20261121-some-more-ai-fixes-v1-6-236e925d9b64@kernel.org>
Subject: [merged mm-stable] mm-mremap-respect-guard-gaps-on-in-place-expansion.patch removed from -mm tree
Message-Id: <20261210224218.A722F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mremap: respect guard gaps on in-place expansion
has been removed from the -mm tree.  Its filename was
     mm-mremap-respect-guard-gaps-on-in-place-expansion.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mremap: respect guard gaps on in-place expansion
Date: Sat, 21 Nov 2026 16:02:32 +0000

Growing a mapping in place can let it use up the guard gap below a
stack, so that the stack can't grow any further, or overflows into the
mapping instead of faulting.

A mapping has to stay out of the gap of the next VMA unless the caller
fixed its address. But vma_expandable() only checks that the new range
doesn't intersect the next VMA, and it passes MAP_FIXED to
get_unmapped_area(), which skips the gap check there.

Fix the issue by stopping in-place growth at the start of the gap.

Growing a mapping into or within the gap of a stack or shadow stack now
fails with ENOMEM without MREMAP_MAYMOVE, or if the mapping can't be
moved.

Link: https://patch.msgid.link/20261121-some-more-ai-fixes-v1-6-236e925d9b64@kernel.org
Fixes: 1be7107fbe18 ("mm: larger stack guard gap, between vmas")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
  Link: https://lore.kernel.org/179536256259.412063.8859349312024671580.b4-reply@b4
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Kees Cook <kees@kernel.org>
Cc: Peter Zijlstra <a.p.zijlstra@chello.nl>
Cc: Ollie Wild <aaw@google.com>
Cc: Adrian Bunk <bunk@stusta.de>
Cc: Xu Xin <xu.xin@linux.dev>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Joey Gouly <joey.gouly@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Josef Bacik <josef@toxicpanda.com>

 mm/mremap.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/mm/mremap.c~mm-mremap-respect-guard-gaps-on-in-place-expansion
+++ a/mm/mremap.c
@@ -1508,10 +1508,12 @@ static unsigned long mremap_to(struct vm
 static int vma_expandable(struct vm_area_struct *vma, unsigned long delta)
 {
 	unsigned long end = vma->vm_end + delta;
+	struct vm_area_struct *next;
 
 	if (end < vma->vm_end) /* overflow */
 		return 0;
-	if (find_vma_intersection(vma->vm_mm, vma->vm_end, end))
+	next = find_vma(vma->vm_mm, vma->vm_end);
+	if (next && end > vm_start_gap(next)) /* intersection, or in its gap */
 		return 0;
 	if (get_unmapped_area(NULL, vma->vm_start, end - vma->vm_start,
 			      0, MAP_FIXED) & ~PAGE_MASK)
_

Patches currently in -mm which might be from mason@kernel.org are

kfence-use-a-nofault-store-to-zero-the-guard-page.patch
mm-filemap-update-the-folio-order-range-atomically.patch
mm-userfaultfd-account-memory-allocated-for-unmap-events.patch
mm-userfaultfd-drop-fork-context-reference-outside-event_wqhlock.patch
mm-madvise-dont-declare-oom-for-madv_willneed-swapin.patch
mm-mprotect-fix-unpaired-notifier-start-at-address-0.patch
mm-list_lru-fix-xarray-node-leak-at-destroy.patch
mm-list_lru-charge-per-memcg-lists-and-xarray-nodes.patch
mm-cachestat-count-each-page-only-once.patch
mm-cachestat-restart-the-walk-after-each-entry.patch
percpu-queue-the-balance-work-on-an-unbound-workqueue.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch
mm-mglru-count-all-generations-as-evictable.patch
mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch
mm-mglru-report-root-reclaim-to-memorypressure_level.patch
mm-hugetlb-fix-truncated-copy-result-in-uffdio_copy.patch
hugetlbfs-fix-deadlock-between-hole-punching-and-memory-failure.patch
hugetlbfs-recheck-the-vma-range-after-the-lock-wait.patch
mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch
hugetlbfs-seal-shm_hugetlb-files-against-growth.patch
mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch
mm-hugetlb_cgroup-track-in-use-folios-per-cgroup.patch
mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch
mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch
mm-make-mm_count-an-atomic_long_t.patch

