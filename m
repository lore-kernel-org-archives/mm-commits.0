Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028901;
	b=GaU3Lay4z0+Cp+zzEsnx2xT5cYGazOubH36F9++UBN/LAxzvVnKds0+dB2bPEQV5GpBc
	 RPEw/CBPS3sXPNa90jhrsRkMMmnBaxRLFcN8lbbzOJpZMrAwRgKTnMA7mvLfLsmLD1qgF
	 pX7fCm050rWC9kzjlxZwP0W62VEghbjh8NKl7ESfH5feIQylvsiMFCAH9thasbMJwWNYu
	 5nAD/C/u6Q6unoeCXAvPC+5oJuGAbAo1leu2U6HtW/d2zfk5nEA57GdpFtQXXR47diaUZ
	 2TZ1Tn3wi+7K85kFpEuwFct6ZO5waw/WI7GFEaeN0qgHAwiO9IqFt3HtP8jx1rdifQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028901;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=55lp9Pep3MUgJibHg1pHRHj+9eIFlGV/gzI4K8wqzMQ=;
	b=xLlpMC7IoxilMzhN58cdaO1V+C6pNUZNCeP5mF9roN3UOKCIcZgGs4uW6LWHZdSvBHoW
	 EgRz5WydR+XCEP8bB3fVkntgFNOpLSzVRo987POrCA5dkXUb8TS4SNfei00VVpUFo9dhE
	 TIXup7VQOCc78eeZcSUCBnLd/N6Q832ZfiVR7grP03po4rFj3q33zvQXQOEyDytTRxa6z
	 ZkVFSKUjyqXApsLaGrpzeaHfzO8Lsx1ge/09kTpp2USriqQkZ/BPq0qdq+yvp0nRRnNcR
	 0WmEqkKIxDkwbUZPBFOqYlNtOAvGbtHYA6l+60PxOCRNOWUGMDv9M/TmJTzJxT1Lolg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vdvmNgHW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F092606A31A
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 22:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vdvmNgHW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8C01F01563;
	Fri, 11 Dec 2026 22:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797028900;
	bh=55lp9Pep3MUgJibHg1pHRHj+9eIFlGV/gzI4K8wqzMQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vdvmNgHWiTHEHTiX8/e+Lj4Lked39oGgFStxXrbB86sSc+2AdkjgSL3Oq36pF+JCD
	 voPsX6jlTPhLTdUSSvEVfywQCGVGHjufz7fHjmLIuBJ4NqLHJeQwxSgNm7i2wfUo7x
	 bwdr7DBAc47zBXPk5yYKQ0srsOx/EaJPMDlK1uIo=
Date: Fri, 11 Dec 2026 14:41:40 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-2-songmuchun@bytedance.com>
References: <20261211094320.1731184-2-songmuchun@bytedance.com>
Subject: + mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch added to mm-unstable branch
Message-Id: <20261211224140.BD8C01F01563@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch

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
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
Date: Fri, 11 Dec 2026 17:43:14 +0800

Patch series "mm: Centralize vmemmap optimization code", v2.

Vmemmap optimization code is currently split between hugetlb_vmemmap.c and
sparse-vmemmap.c.  The remapping, shared-tail allocation and optimized PTE
population mechanisms belong to the common vmemmap optimization layer
rather than to HugeTLB policy or sparse vmemmap population.

Centralize these mechanics in a new mm/vmemmap-optimization.c.  The first
three patches prepare the move by making comments and helper names
generic.  The next three move the common HugeTLB and sparse-vmemmap
implementations, then localize the shared-tail helper.  The final patch
records the reviewers who have agreed to help maintain the vmemmap
optimization code.

No functional change is intended.


This patch (of 7):

The self-hosted vmemmap check is based on the natural alignment of a
large folio and the placement of vmemmap pages at the start of a
memmap-on-memory region. Neither property is specific to HugeTLB.

Update the comment to describe the alignment requirement in terms of
large folios.

No functional change.

Link: https://lore.kernel.org/20261211094320.1731184-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261211094320.1731184-2-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>

 mm/hugetlb_vmemmap.c |    9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment
+++ a/mm/hugetlb_vmemmap.c
@@ -109,11 +109,10 @@ static int vmemmap_pmd_entry(pmd_t *pmd,
 	spin_lock(&init_mm.page_table_lock);
 	head = pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
 	/*
-	 * Due to HugeTLB alignment requirements and the vmemmap
-	 * pages being at the start of the hotplugged memory
-	 * region in memory_hotplug.memmap_on_memory case. Checking
-	 * the vmemmap page associated with the first vmemmap page
-	 * if it is self-hosted is sufficient.
+	 * When using memmap_on_memory, vmemmap backing pages are at the start
+	 * of the hotplugged memory region. Due to the natural alignment of
+	 * large folios, it is sufficient to check whether the first vmemmap
+	 * backing page of the folio is self-hosted.
 	 *
 	 * [                  hotplugged memory                  ]
 	 * [        section        ][...][        section        ]
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message.patch
mm-hugetlb_vmemmap-fold-vmemmap_should_optimize-into-its-callers.patch
mm-hugetlb_vmemmap-drop-the-redundant-hstate-argument.patch
mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch
mm-hugetlb_vmemmap-drop-obsolete-restore-refcount-warning.patch
mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check.patch
mm-memory-failure-fix-races-when-handling-free-hugetlb-folios.patch
mm-move-max_folio_vmemmap_align-to-mmzoneh.patch
xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch
mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch
mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized.patch
mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch
mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch
mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch
mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch
powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch
powerpc-mm-reuse-generic-hvo-vmemmap-population.patch
mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch
mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch
mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch
mm-vmemmap-optimization-move-folio-vmemmap-remapping-helpers.patch
mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch
mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch
maintainers-add-vmemmap-optimization-reviewers.patch

