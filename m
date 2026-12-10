Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942536;
	b=XDkmJOD8lAk/yaYZKGjrMzEpeZ9mteg9KYfyRLpNnZZPAE1JZHW56VTs4wU+XM+qf0St
	 Ji7iKXzna5B5f9zyjyjOi2EQCO0VDZQTQGMRhZ3VXtt+V5fBAGm9U1r/EWwfvZ+7KtrKE
	 Cdf+43C5G8NKKI1f9h4KnfqnXRpyJof5PfDGyEsfdDH58P5MnzpeQ+v1GwcfndZEqKfEr
	 e1Wv6+7vIFVtzXM28eYq5ixiFn3QCyfoQVogEMMcrQvdw89gTE8gIMA/SSNYUB0t8rDYq
	 YYRlg/TU0tj64u6ZUCNnuP8ohCrOohhDlCa8gXzDa19xl75Fx4CCjyuiAyYwo3Fo1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942536;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Xj/JIcyUfJ76A15vmtK8DIVv6WPtIh+30wLO1486dHk=;
	b=nnwe525k/oACM9197xSn6zieogkqS7907lc/JivuiabKwApgDu2f2sNk6e0ShbHHWFyq
	 nnbWeE48wIbRuZamI9KO5qLxGFgCvFaHTN0pd1S14axd8bng8PHH6x79MXqJX4S40f1Yn
	 sAtaNZEqtwl9/AraH7WGztqf6IJuv7gFdPn0uybq3MedBFfCwcV3iVKAQZWTj6TCCcQEn
	 ArpG+h397LTaFwXyGFBRB3bLMJFdmISJT69Sy35Kw+owdxvumyzN0EEL3VgYnFbZnOcND
	 XDxpsQPWS7ywbvLvYtr6F2nQ1iR+xWLgaUuuz3AF99ngSBIcAsWNT+ALNxtXI0/SNkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TDURrHNm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829AE606A331;
	Thu, 10 Dec 2026 22:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TDURrHNm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B211F0092B;
	Thu, 10 Dec 2026 22:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942536;
	bh=Xj/JIcyUfJ76A15vmtK8DIVv6WPtIh+30wLO1486dHk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TDURrHNm37HVHhnravtbqD6onWa9ZJvxx/eThatgwTT0tk4AXm+nzyTo23jNs8iTV
	 G9Lj37SgLAllCKBrL58B3xjKOrEIiivBBqtqUFxjQMQ0gt1ja4E9DzP2/i69Rzw9ww
	 JUbmR/S1JY8ycqZI+zJYsCQUnyUuUtB8CblCnn58=
Date: Thu, 10 Dec 2026 14:42:15 -0800
To: mm-commits@vger.kernel.org,xu.xin@linux.dev,willy@infradead.org,
	vbabka@kernel.org,surenb@google.com,stable@vger.kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,pfalcato@suse.de,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,kees@kernel.org,josef@toxicpanda.com,
	joey.gouly@arm.com,jannh@google.com,hughd@google.com,gourry@gourry.net,
	david@kernel.org,chengming.zhou@linux.dev,catalin.marinas@arm.com,
	bunk@stusta.de,azpijr@gmail.com,a.p.zijlstra@chello.nl,aaw@google.com,
	mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261121-some-more-ai-fixes-v1-4-236e925d9b64@kernel.org>
References: <20261121-some-more-ai-fixes-v1-4-236e925d9b64@kernel.org>
Subject: [merged mm-stable] mm-vma-fix-uncharge-after-failed-stack-relocation.patch removed from -mm tree
Message-Id: <20261210224216.50B211F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vma: fix uncharge after failed stack relocation
has been removed from the -mm tree.  Its filename was
     mm-vma-fix-uncharge-after-failed-stack-relocation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/vma: fix uncharge after failed stack relocation
Date: Sat, 21 Nov 2026 16:02:30 +0000

An execve() that fails to relocate its stack can underflow
vm_committed_as, and the commit limit of vm.overcommit_memory=2 then no
longer holds.

exit_mmap() uncharges vma_pages() of each VMA with VMA_ACCOUNT_BIT, so
the charge has to match the size of the VMA. relocate_vma_down() expands
the stack VMA by the relocation distance without a charge, and relies on
its vma_shrink() to make the two match again. But it returns with the
VMA still expanded if move_page_tables() can't allocate a page table,
for example at the memory cgroup limit, or if vma_shrink() fails:

    relocate_vma_down()             charged    vma_pages()
    ===================             =======    ===========
                                    L          L
    vma_expand()                    L          L + shift
    move_page_tables() fails
      return -ENOMEM

    exit_mmap()
      tear_down_vmas()
      vm_unacct_memory(L + shift)   -shift

On x86-64 with 4-level page tables, the distance is up to 16 GiB for a
64-bit program, and about 128 TiB for a 32-bit one.

Fix the issue by giving back the charge of the stack VMA where its
relocation fails, and excluding the VMA from what exit_mmap() uncharges.
The argument pages of the dying task are then outside the commit charge
until exit_mmap() frees them.

Link: https://patch.msgid.link/20261121-some-more-ai-fixes-v1-4-236e925d9b64@kernel.org
Fixes: b6a2fea39318 ("mm: variable length argument support")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
  Link: https://lore.kernel.org/179536262938.412063.9413830491196612418.b4-reply@b4
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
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
Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/vma_exec.c |   22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

--- a/mm/vma_exec.c~mm-vma-fix-uncharge-after-failed-stack-relocation
+++ a/mm/vma_exec.c
@@ -45,6 +45,7 @@ int relocate_vma_down(struct vm_area_str
 	struct vm_area_struct *next;
 	struct mmu_gather tlb;
 	PAGETABLE_MOVE(pmc, vma, vma, old_start, new_start, length);
+	int err;
 
 	BUG_ON(new_start > new_end);
 
@@ -68,8 +69,10 @@ int relocate_vma_down(struct vm_area_str
 	 * process cleanup to remove whatever mess we made.
 	 */
 	pmc.for_stack = true;
-	if (length != move_page_tables(&pmc))
-		return -ENOMEM;
+	if (length != move_page_tables(&pmc)) {
+		err = -ENOMEM;
+		goto err_unacct;
+	}
 
 	tlb_gather_mmu(&tlb, mm);
 	next = vma_next(&vmi);
@@ -93,7 +96,20 @@ int relocate_vma_down(struct vm_area_str
 
 	vma_prev(&vmi);
 	/* Shrink the vma to just the new range */
-	return vma_shrink(&vmi, vma, new_end);
+	err = vma_shrink(&vmi, vma, new_end);
+	if (err)
+		goto err_unacct;
+
+	return 0;
+
+err_unacct:
+	/*
+	 * The vma now spans more than was charged, so exit_mmap() must not
+	 * derive the uncharge from its size.
+	 */
+	vm_unacct_memory(length >> PAGE_SHIFT);
+	vma_clear_flags(vma, VMA_ACCOUNT_BIT);
+	return err;
 }
 
 /*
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

