Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794926;
	b=Ta2HQeE08Hu/kLKPotkk1nrsBr0LlfZqd6F5HTGZhmjFNntkWRA4fepMC5AKRlCpTHef
	 AekC/AW2H8ti9izrMmOIqfpZ7cDaObHpyQDVaY72JudF8Mua5TzZKt1w0gkCdOv7ej2C5
	 SjzooEJEDjsgpgTYLfoRibdRnEpP8nWvTSBQ84ka+4QZfbGKwGzZgwYod3XaOaoL/KV3Y
	 I+SkgGHY1fupMxk9vACBgAz1C/9h2LgQBESgDIiO5c1VouPG6MNsylld3oaYrzEZN9gJX
	 dJBHnFR1sR9av8wemoQ6Sg/Jj+Bn0EpIVFKu2eOOkQejTDT2EV1LKah0Gr3fq/Az2zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794926;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4DBV8/uK9V2AtHZCVDjRKarRbhxL/hxO66gDGNrypzA=;
	b=VqOuJemYo3qEaXY4ibmFBXcVIFHhJYccxWHFHhjnsu24lP5y7EoAx9TPAqWxUnXoiXwL
	 2ZspaBCnNQhhOAXJzzAand6kHwAQ48UqodkN95hvrwtQpT6HOjjwyElsoubSpg+EtJDqF
	 XnwNHSjUEbD6IJZ22TBNKrekPOdlNh31HnvyvVoXoKtSC/0GB3KPvO2Ub5Xw/+SkyACqe
	 sRoORci65Iz+pqcKpYXuGmzJjjQ8/2vKM34Ybzjs8v52k14uisqTjSEcAK6KC1rVtgKTn
	 XA/egp5ZSXiHIbltqeFgTPBQlHN9hqYsgaz8tbZBYZ/QJzH9mZZw7M+NLOzO8JGb+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u42rPLuO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00A9606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u42rPLuO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7011F0092B;
	Wed,  9 Dec 2026 05:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794926;
	bh=4DBV8/uK9V2AtHZCVDjRKarRbhxL/hxO66gDGNrypzA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=u42rPLuOlvJP2zBGccOZr/HwmPMOF2Sv17k/biu8/xq985vPuFUfBNB4QjgjbZGpK
	 H6anZ/apKq4q5myJKaBCFOcJy5UCw8Qf7fTjSrVk/qQcLVHddrVmLH3WVR7OpI5i97
	 5fZiTKZHU1Su131tPUzN8CPjNsI6PE1qNUMMrfL0=
Date: Tue, 08 Dec 2026 21:42:06 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	sshegde@linux.ibm.com,skhan@linuxfoundation.org,rppt@kernel.org,
	ritesh.list@gmail.com,rdunlap@infradead.org,qi.zheng@linux.dev,
	pavrampu@linux.ibm.com,osalvador@suse.de,npiggin@gmail.com,
	mpe@ellerman.id.au,mhocko@suse.com,maddy@linux.ibm.com,ljs@kernel.org,
	liam@infradead.org,lance.yang@linux.dev,david@kernel.org,corbet@lwn.net,
	chleroy@kernel.org,muchun.song@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261019090830.1917657-4-songmuchun@bytedance.com>
References: <20261019090830.1917657-4-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-remove-vmemmap_wrprotect_hvo.patch removed from -mm tree
Message-Id: <20261209054206.9D7011F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: remove vmemmap_wrprotect_hvo()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-remove-vmemmap_wrprotect_hvo.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm/hugetlb_vmemmap: remove vmemmap_wrprotect_hvo()
Date: Mon, 19 Oct 2026 17:08:29 +0800

Shared vmemmap tail pages are now mapped read-only during initial
population, so already optimized HugeTLB bootmem folios no longer need a
separate write-protection pass.

Remove vmemmap_wrprotect_hvo() and skip these folios during boot-time
optimization.

Link: https://patch.msgid.link/20261019090830.1917657-4-songmuchun@bytedance.com
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Qi Zheng <qi.zheng@linux.dev>

 include/linux/mm.h   |    2 --
 mm/hugetlb_vmemmap.c |   16 +++++-----------
 mm/sparse-vmemmap.c  |   23 -----------------------
 3 files changed, 5 insertions(+), 36 deletions(-)

--- a/include/linux/mm.h~mm-hugetlb_vmemmap-remove-vmemmap_wrprotect_hvo
+++ a/include/linux/mm.h
@@ -5422,8 +5422,6 @@ int vmemmap_populate_hugepages(unsigned
 			       int node, struct vmem_altmap *altmap);
 int vmemmap_populate(unsigned long start, unsigned long end, int node,
 		struct vmem_altmap *altmap);
-void vmemmap_wrprotect_hvo(unsigned long start, unsigned long end, int node,
-			  unsigned long headsize);
 void vmemmap_populate_print_last(void);
 #ifdef CONFIG_MEMORY_HOTPLUG
 void vmemmap_free(unsigned long start, unsigned long end,
--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-remove-vmemmap_wrprotect_hvo
+++ a/mm/hugetlb_vmemmap.c
@@ -605,19 +605,13 @@ static void __hugetlb_vmemmap_optimize_f
 	nr_to_optimize = 0;
 	list_for_each_entry(folio, folio_list, lru) {
 		int ret;
-		unsigned long spfn, epfn;
 
-		if (boot && folio_test_hugetlb_vmemmap_optimized(folio)) {
-			/*
-			 * Already optimized by pre-HVO, just map the
-			 * mirrored tail page structs RO.
-			 */
-			spfn = (unsigned long)&folio->page;
-			epfn = spfn + hugetlb_vmemmap_size(h);
-			vmemmap_wrprotect_hvo(spfn, epfn, folio_nid(folio),
-					HUGETLB_VMEMMAP_RESERVE_SIZE);
+		/*
+		 * Bootmem gigantic folios may already be marked optimized when
+		 * their vmemmap layout was prepared earlier, so skip them here.
+		 */
+		if (boot && folio_test_hugetlb_vmemmap_optimized(folio))
 			continue;
-		}
 
 		nr_to_optimize++;
 
--- a/mm/sparse-vmemmap.c~mm-hugetlb_vmemmap-remove-vmemmap_wrprotect_hvo
+++ a/mm/sparse-vmemmap.c
@@ -386,29 +386,6 @@ int __meminit vmemmap_populate_basepages
 	return 0;
 }
 
-/*
- * Write protect the mirrored tail page structs for HVO. This will be
- * called from the hugetlb code when gathering and initializing the
- * memblock allocated gigantic pages. The write protect can't be
- * done earlier, since it can't be guaranteed that the reserved
- * page structures will not be written to during initialization,
- * even if CONFIG_DEFERRED_STRUCT_PAGE_INIT is enabled.
- *
- * The PTEs are known to exist, and nothing else should be touching
- * these pages. The caller is responsible for any TLB flushing.
- */
-void vmemmap_wrprotect_hvo(unsigned long addr, unsigned long end,
-				    int node, unsigned long headsize)
-{
-	unsigned long maddr;
-	pte_t *pte;
-
-	for (maddr = addr + headsize; maddr < end; maddr += PAGE_SIZE) {
-		pte = virt_to_kpte(maddr);
-		ptep_set_wrprotect(&init_mm, maddr, pte);
-	}
-}
-
 void __weak __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
 				      unsigned long addr, unsigned long next)
 {
_

Patches currently in -mm which might be from muchun.song@linux.dev are


