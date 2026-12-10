Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942540;
	b=e3KxWXXYfsOjGiLVCcKPgwKPtLUDrVjLiPs1hWBoxCnVTKmf4qFR5JPvxTPnzQ4baUkA
	 8Ovz2aPqsavqKUDuvMsd0Pz1TAQdIs/gtLaeGDy+vuXIRxBZhlKqVjd63N/QH1P5nEbn4
	 k3nib5KScVI33bE8b9iMCPtftRbLa3QaiDQmwwk1rpfA2aGfGWbnCoChmvBFoJsNJCdUM
	 5aRFKYI1aWdp2i7fAi+17VarMaINe8ZKr3yvG4wCGMVE0SqqAOAGzwpqimWet6m9e9B4O
	 hXLJ/JMRVi3cBFky153wTOpOuwtU9NIEtooaYO18yF/hpFRb2JxBnx0fyW8gb708SeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942540;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=IUZtL/cioaTFG2WaVqa1W+/VwZQLgsuGqDJotEAWnDY=;
	b=u9QayRJzMvvNWYomjliH+h0rltYfCfPTTv5iZGlDzJMpheieRRTcB+HC+Rd6pUL+daFk
	 autf7P+FsXnawGaz1JMDFJHFiUyxW/xEdHX7oVJ40ARnglFHaNEkDXx1VNn3beUUOyof3
	 wwb3l0EZUN0/+WauK4XQgpXr9JdxUTOP2b9CsufqtrOwRnaBkExXd+QFgtrbdveJMrh44
	 fhD6a1W/g6JDjP4yLs8vXODkx0DghBWc/JFCx9eOhuhazgsQ1gE+lKYWrN86ULNrTb4jy
	 hSSm+tm6MkkbYIMuHmQtzY1lBn8FwpwmXGCkxuQm1wliVOQDFU7+VHYt4DJiu2DtZnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XSdtW8pj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1475E606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XSdtW8pj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5C2F1F00936;
	Thu, 10 Dec 2026 22:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942539;
	bh=IUZtL/cioaTFG2WaVqa1W+/VwZQLgsuGqDJotEAWnDY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XSdtW8pjLA1iHskBntOlzt9tOwsBKn7RcKJ5gMrp40YIwdtPrnIxGDXu2n4Gt7oap
	 it1zUKpAPLKYIaktoKxwF3Q/YEsRab7o/lNUypMA/QCkZcOwudxl5C8hjMopve6/eb
	 /MNwTzCVmVbA7wlMDQVQIqJIx0i3dI+sT/xy8XaA=
Date: Thu, 10 Dec 2026 14:42:19 -0800
To: mm-commits@vger.kernel.org,xu.xin@linux.dev,willy@infradead.org,
	vbabka@kernel.org,surenb@google.com,shakeel.butt@linux.dev,rppt@kernel.org,
	pfalcato@suse.de,mhocko@suse.com,ljs@kernel.org,liam@infradead.org,
	kees@kernel.org,josef@toxicpanda.com,joey.gouly@arm.com,jannh@google.com,
	hughd@google.com,gourry@gourry.net,david@kernel.org,chengming.zhou@linux.dev,
	catalin.marinas@arm.com,bunk@stusta.de,azpijr@gmail.com,
	a.p.zijlstra@chello.nl,aaw@google.com,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261121-some-more-ai-fixes-v1-7-236e925d9b64@kernel.org>
References: <20261121-some-more-ai-fixes-v1-7-236e925d9b64@kernel.org>
Subject: [merged mm-stable] mm-vma-make-brk-mappings-non-executable-under-mdwe.patch removed from -mm tree
Message-Id: <20261210224219.D5C2F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vma: make brk mappings non-executable under MDWE
has been removed from the -mm tree.  Its filename was
     mm-vma-make-brk-mappings-non-executable-under-mdwe.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/vma: make brk mappings non-executable under MDWE
Date: Sat, 21 Nov 2026 16:02:33 +0000

With PR_SET_MDWE in effect, brk() and the ELF loader can still create
anonymous mappings that are both writable and executable.

MDWE only holds if every path that decides the flags of a VMA asks
map_deny_write_exec(). mmap_region() and do_mprotect_pkey() do, but
do_brk_flags() does not. It always sets VMA_WRITE_BIT, and it gets
VMA_EXEC_BIT in any of these cases:

    VMA_DATA_DEFAULT_FLAGS is
      VMA_DATA_FLAGS_TSK_EXEC    the personality has READ_IMPLIES_EXEC
                                 (e.g. x86, arm, arm64, mips)
      VMA_DATA_FLAGS_EXEC        always
                                 (the default, e.g. m68k, sh, sparc)
    vm_brk_flags(is_exec)        elf_load() of a PT_LOAD with PF_X and
                                 p_memsz > p_filesz

Fix the issue by dropping VMA_EXEC_BIT if MDWE is in effect, so that
brk() and execve() keep working where the bit is only a default.

Under MDWE, a task that runs code from its heap, or from the part of an
executable PT_LOAD beyond p_filesz, now gets SIGSEGV in the cases above.

mprotect(PROT_READ | PROT_EXEC) on these mappings now fails with
-EACCES. While the personality has READ_IMPLIES_EXEC, so does
mprotect(PROT_READ), as on any other anonymous mapping that is not
executable.

[ljs@kernel.org: switched to MMF_HAS_MDWE test, tweaked commit msg]
Link: https://patch.msgid.link/20261121-some-more-ai-fixes-v1-7-236e925d9b64@kernel.org
Fixes: b507808ebce2 ("mm: implement memory-deny-write-execute as a prctl")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
  Link: https://lore.kernel.org/179536252140.412063.16869457803147347876.b4-reply@b4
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

 mm/vma.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/mm/vma.c~mm-vma-make-brk-mappings-non-executable-under-mdwe
+++ a/mm/vma.c
@@ -3235,6 +3235,10 @@ int do_brk_flags(struct vma_iterator *vm
 	vma_flags_set(&vma_flags, VMA_ACCOUNT_BIT);
 	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
 
+	/* The flags are implied, so under MDWE drop exec rather than fail. */
+	if (mm_flags_test(MMF_HAS_MDWE, mm))
+		vma_flags_clear(&vma_flags, VMA_EXEC_BIT);
+
 	vma_flags = ksm_vma_flags(mm, NULL, vma_flags);
 	if (!may_expand_vm(mm, &vma_flags, len >> PAGE_SHIFT))
 		return -ENOMEM;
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

