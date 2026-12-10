Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942418;
	b=GZJbur09s9wB32bqJLHvGyDIzrSU4JgKNoj4EYsHTGE6NBi7s7nyfv+jxHFgWNSHpOcM
	 F/08RrvJnPR0MSTNH8ZNAm7/99jgQ/IVXJxh71u3t6vFWUa21eKbsBgSFva8vZjQ2pFfC
	 Es5Bi+QDXYk0m7Qbh231/KxKEUBj/HpDgZQabFV914O6hw38tez7NeNNbYfwrKPdH8sH7
	 zD3HdoU8cHqQoEu8pzwQhVH6LwPjC1PlGyB3C3XnO1+Dren9Chp8Mux6+EKbxrk/oOYC+
	 T1UOpeX/KY37YLfgnaArO3TK5LJPDUj1Vkgruy7hHCGO24Nl46G9uxh0JjE0qPcr7Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942418;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TZHKMPljWvTT1uOZ8cHwxR0KunOGWNHCncG8OYatJO4=;
	b=eUwJOvLZQn9Ek+FMYKr+PucBdbyhTrPoBlg3pEsESJxGbqD7fXTaDpPcUGsV9nEHFaf6
	 VwVNX78rPZFGkk481losev4Akf8wyaZMOS0j8XGz+nE/J6ykcPeYgyIBXjjRA8vjhGvV6
	 PhqhUN3kC1P4zJXIJTMLGPrsDR8YDvi0Bvrjg8lnlButz0m/GmDAZ5+xYju7NtwXkgvL6
	 kpfOTpw8h4Dj8GjzJ+XCIWS8Cht5zb6Lv4mS7DJ8Oy0I2mOVjLddZ54P8musthp3P7IIH
	 bT85aEQMFF12H6uYeeD62daayEBFVgssvoELbtrDyUFA1/P1E+DaNEJ4iwdW8Rq8vhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R+8ZPBUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BA6606A682
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R+8ZPBUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13B3A1F00936;
	Thu, 10 Dec 2026 22:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942418;
	bh=TZHKMPljWvTT1uOZ8cHwxR0KunOGWNHCncG8OYatJO4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=R+8ZPBUS3lHBZhOyARUMokjnKghTm1CocyvQ9+VNEB5iba97YN4LyTyaqf/xf/Xg3
	 /WX21tqK6j4iuvnfpoxeQZaCbFjc2c9ymOAfaKCjM5kKMfYhsctXQWzMXFcdQkpZcA
	 nz0KYo1EJCoe2qwIdei7hm9ptWxkXYIjNCXdvbPg=
Date: Thu, 10 Dec 2026 14:40:17 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	mhocko@suse.com,ljs@kernel.org,lizhe.67@bytedance.com,liam@infradead.org,
	lance.yang@linux.dev,jthoughton@google.com,david@kernel.org,
	balbirs@nvidia.com,apopple@nvidia.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120100856.16929-2-songmuchun@bytedance.com>
References: <20261120100856.16929-2-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-mm_init-verify-zones-for-template-initialized-pages.patch removed from -mm tree
Message-Id: <20261210224018.13B3A1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mm_init: verify zones for template-initialized pages
has been removed from the -mm tree.  Its filename was
     mm-mm_init-verify-zones-for-template-initialized-pages.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/mm_init: verify zones for template-initialized pages
Date: Fri, 20 Nov 2026 18:08:46 +0800

Patch series "mm: Unify memmap initialization for compound pages", v3.

This series is split out from the earlier, larger series "mm: Generalize
HVO for HugeTLB and device DAX" [1].  That series generalized vmemmap
optimization across HugeTLB and device DAX.  One remaining piece is the
separate compound struct page initialization used by boot-time gigantic
HugeTLB pages and compound ZONE_DEVICE ranges.

In v3, Li Zhe's template-copy work is integrated directly into the generic
compound-page initialization changes instead of being stacked as two
prerequisite patches.  The shared memmap_init_compound_page() helper now
covers both compound ZONE_DEVICE ranges and boot-time gigantic HugeTLB
folios.  ZONE_DEVICE retains memcpy_nontemporal(), while normal memory
uses memcpy().

The first four patches make the generic memmap initialization code
suitable for sharing.  They add zone-consistency verification, factor the
PFN-independent page state, simplify ZONE_DEVICE template setup, and
introduce the common compound-page initialization helper.

The next four patches remove the boot-time HugeTLB HVO special handling,
initialize all bootmem hugepage struct pages in one place, switch HugeTLB
to the common helper, and make the now-local page initializer static.

The final three patches centralize early CMA pageblock setup and move
MIGRATE_MOVABLE pageblock initialization into the shared memmap helpers.

After this series, boot-time HugeTLB and compound ZONE_DEVICE ranges,
including device DAX, use the same helpers for compound-page and pageblock
initialization.


This patch (of 11):

Template-based ZONE_DEVICE initialization bypasses
__init_single_page(), which means copied struct pages do not run the
vmemmap zone consistency check.

Verify each destination after copying the template so the fast path gets
the same validation as regular page initialization.

Link: https://lore.kernel.org/20261120100856.16929-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261120100856.16929-2-songmuchun@bytedance.com
Link: https://lore.kernel.org/20260513130542.35604-1-songmuchun@bytedance.com/ [1]
Link: https://lore.kernel.org/20261112112816.55095-1-lizhe.67@bytedance.com/ [2]
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Li Zhe <lizhe.67@bytedance.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: James Houghton <jthoughton@google.com>

 mm/mm_init.c |    1 +
 1 file changed, 1 insertion(+)

--- a/mm/mm_init.c~mm-mm_init-verify-zones-for-template-initialized-pages
+++ a/mm/mm_init.c
@@ -1082,6 +1082,7 @@ static void zone_device_page_init_from_t
 		set_page_address(template, __va(pfn << PAGE_SHIFT));
 #endif
 	memcpy_nontemporal(page, template, sizeof(*page));
+	vmemmap_optimization_verify_zone(page);
 }
 
 /*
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

