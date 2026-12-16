Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381583;
	b=MYqMElwDk6cCyegaoFSJxkXTsp5Il4Wly4FpQWZr6BHgYLjcSdX3RZNXiLjLJb2GK+fE
	 HMtFO8RC/4IHnDksiQQBNQPCoMrOxNY6yR5I++Ot2IpWsHMZJ0pWty5zAnkGI2rhq0GLH
	 6cK3UB4QvACN9rggnudndPW2C0N3yVVrwY1aeweK8fnlKE6W6FhX2JLkuIkpTL0L5IMOp
	 SjgrP5pfAVN8nhsxsFb7ubqMt6jp6mkJi3Dsm3mR2sDc/Xs3rawV68Mdoh4zgu+gjbe9k
	 5mtbd77wU21ytojSxmdrKKnlTJTQFy92zYOTHg4lVckmIGz2ShKZCz0uU0YL55X3AjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381583;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hFdnnNs6s6pTCfTMkM3ICTMeF9zdxmMeJ9naeL3dmkw=;
	b=GpWCuzGUiY/FIZqdznJDryfUBToZ0rlCHUCCXWdFaHR2m/vtRM2NvvQpPtwveuFY0aFt
	 EG4e1tYYuov+sk6f73p9wZBzh5/HYYo5hhrnJdCpvhvtAmB86z1f5hwffC/ZJyEFXTh8T
	 k0lIoAw1CYFbTo6t6vwXsy+0WoXwJHGPfJvqDtx/0RKyr1EFf9sYSjSTVF/FRNKUqZdcc
	 sywe7McL/Pp4VHWfODwyGwssBxuWx+zT4Q4+Gal6aWWA0EfujMsDC/i6+2dhaKCDvQcK+
	 wfVD9qI0r2Qhot8sSsSvSMiTBJSyN7yKVJpnNH+lOYSa8pO3DXraOdTkJ60Wnbs/65Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="jK1Ceh/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6AE606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jK1Ceh/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07FD21F00936;
	Wed, 16 Dec 2026 00:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381583;
	bh=hFdnnNs6s6pTCfTMkM3ICTMeF9zdxmMeJ9naeL3dmkw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=jK1Ceh/AlqgBSXm2BezDNA1KAIGwOCPrrq58XDvThgLqXNFbjuM13JbQBSB9mvZfT
	 UjUqex0jQdGYW75BA1/9TyEFruGU4haqZXkvtZbkq/k9Ob/pRed/X3I5ElUNeTuDNf
	 +gKuSVHcJmDGkDdqejOl/YBBDSucIl85OFZl7d9U=
Date: Tue, 15 Dec 2026 16:39:42 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205032627.4745-6-songmuchun@bytedance.com>
References: <20261205032627.4745-6-songmuchun@bytedance.com>
Subject: [merged mm-stable] powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch removed from -mm tree
Message-Id: <20261216003943.07FD21F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: powerpc/mm: remove radix-specific vmemmap PMD overrides
has been removed from the -mm tree.  Its filename was
     powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Sat, 05 Dec 2026 11:26:25 +0800

PowerPC radix vmemmap population has private implementations of
vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
helpers in mm/sparse-vmemmap.c.

Remove the radix-specific overrides so the common helpers are used
instead, along with the per-PTE ptesync in
radix__vmemmap_pte_populate(). Since commit 4edd70ee6a7d
("mm/sparse-vmemmap: flush_cache_vmap() after hotplugging vmemmap"),
the generic sparse vmemmap code calls flush_cache_vmap() after vmemmap
population. On PowerPC, that provides the necessary ptesync.

[songmuchun@bytedance.com: fix powerpc by using __pa()]
  Link: https://patch.msgid.link/20261205050238.35554-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261205032627.4745-6-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Pavithra <pavrampu@linux.ibm.com>
Cc: Qi Zheng <qi.zheng@linux.dev>

 arch/powerpc/mm/book3s64/radix_pgtable.c |   26 ---------------------
 mm/sparse-vmemmap.c                      |    2 -
 2 files changed, 1 insertion(+), 27 deletions(-)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -978,31 +978,6 @@ int __meminit radix__vmemmap_create_mapp
 	return 0;
 }
 
-int __meminit vmemmap_check_pmd(pmd_t *pmdp, int node,
-				unsigned long addr, unsigned long next)
-{
-	int large = pmd_leaf(*pmdp);
-
-	if (large)
-		vmemmap_verify(pmdp_ptep(pmdp), node, addr, next);
-
-	return large;
-}
-
-void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
-			       unsigned long addr, unsigned long next)
-{
-	pte_t entry;
-	pte_t *ptep = pmdp_ptep(pmdp);
-
-	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
-	entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
-	set_pte_at(&init_mm, addr, ptep, entry);
-	asm volatile("ptesync": : :"memory");
-
-	vmemmap_verify(ptep, node, addr, next);
-}
-
 static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
 						     int node,
 						     struct vmem_altmap *altmap,
@@ -1053,7 +1028,6 @@ static pte_t * __meminit radix__vmemmap_
 		if (reuse)
 			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
-		asm volatile("ptesync": : :"memory");
 	}
 	return pte;
 }
--- a/mm/sparse-vmemmap.c~powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides
+++ a/mm/sparse-vmemmap.c
@@ -440,7 +440,7 @@ int __meminit vmemmap_populate_basepages
 void __weak __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
 				      unsigned long addr, unsigned long next)
 {
-	WARN_ON_ONCE(!pmd_set_huge(pmd, virt_to_phys(p), PAGE_KERNEL));
+	WARN_ON_ONCE(!pmd_set_huge(pmd, __pa(p), PAGE_KERNEL));
 }
 
 int __weak __meminit vmemmap_check_pmd(pmd_t *pmd, int node,
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

