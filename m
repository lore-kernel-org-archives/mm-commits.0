Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065572;
	b=wo1gAG/5CmJ1aCKeehP8rXWvO4mPN5KFQVYqTFMG7QT45N7NAPQmlFJGqSxOhoKQaevX
	 u/AbyTK7JprfWjFsYU5+0DSBOaTlMWI+4tzsH6QkYfjrvp3V/VoT20E0EwyMGJe3G7f2R
	 om19JCQ7toGGfJCFaXSMwJO/arNlgbOXS+T47xgZkr5qIV9qwagdTyp4x1ysuBHL51Duo
	 Bl/yhOijCu1r4knHYXZgab5tq6IDAmk/jse1W41JgUTGyp3VlnJkKc0J+z8yhdeSHCi6b
	 xs3PRnYMKaSQl9ryu3l62m8jsBrthOnnHRYVfUv2K7UkNqzSwOYx6xhzy3JfRt9SYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065572;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aeaUEg5eju0zEMHz4jw1io6Tip6zak0RXESquufu9qE=;
	b=H7/cppgVAv54dPipskONz0l1oplJBHi7DwvO4Q60PlWTxU0tZNQKIghdnCMhV53RyyeM
	 amybOB1gBJTzRKoa1OJlFPEsR+IZtMIyxvcshKiPOvP23RFT2p6Z45YCUL+LvuHH5C1Mo
	 hKmQ82iabqRJxvg5Z+53TZ1AsIWEtTnXrJnj6LRL7ZdqrUSBiU8BdUaiJ3OQW6iuaOxYX
	 XV7l62/ak/OtWaflUGC/2QVQ27hzLCaXx29iMc0qcB/Hs2BneitB5Tzur6GU/pjrUv64m
	 KNtWoxdw75XM8u1whvyzNbKacyxAJdR0Cv1y31NWMpVpRwPSUSNQwR/izhi22V0jncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Hx/dCNs5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3746606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Hx/dCNs5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73DD91F00936;
	Sat, 12 Dec 2026 08:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065572;
	bh=aeaUEg5eju0zEMHz4jw1io6Tip6zak0RXESquufu9qE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Hx/dCNs5PaK6CAi5JVKM8Ut8yE6K9d7BWA9BFzH3p7knd/LU8pWGPNMTTREJrElj8
	 VtENyhqphO6iMxVO+gGYRJF25qEjM0VAm0OjhDLkBla7pB9RNwHSXo2DTqFsVCPLA0
	 wdlv4HD67jAu5+50N5J9e3+Y5bFOOMXOavBiW/t0=
Date: Sat, 12 Dec 2026 00:52:52 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,nobody@kernel.org,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201095840.3034368-5-songmuchun@bytedance.com>
References: <20261201095840.3034368-5-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch removed from -mm tree
Message-Id: <20261212085252.73DD91F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: open-code free_vmemmap_page()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: open-code free_vmemmap_page()
Date: Tue, 01 Dec 2026 17:58:38 +0800

free_vmemmap_page() has a single caller. Open-code it in
free_vmemmap_page_list() and remove the helper.

No functional change.

Link: https://patch.msgid.link/20261201095840.3034368-5-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: nobody <nobody@kernel.org>

 mm/hugetlb_vmemmap.c |   29 +++++++++--------------------
 1 file changed, 9 insertions(+), 20 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-open-code-free_vmemmap_page
+++ a/mm/hugetlb_vmemmap.c
@@ -172,30 +172,19 @@ static int vmemmap_remap_range(unsigned
 	return 0;
 }
 
-/*
- * Free a vmemmap page. A vmemmap page can be allocated from the memblock
- * allocator or buddy allocator. If the PG_reserved flag is set, it means
- * that it allocated from the memblock allocator, just free it via the
- * free_reserved_page(). Otherwise, use __free_page().
- */
-static inline void free_vmemmap_page(struct page *page)
-{
-	if (PageReserved(page)) {
-		memmap_boot_pages_add(-1);
-		free_reserved_page(page);
-	} else {
-		memmap_pages_add(-1);
-		__free_page(page);
-	}
-}
-
-/* Free a list of the vmemmap pages */
 static void free_vmemmap_page_list(struct list_head *list)
 {
 	struct page *page, *next;
 
-	list_for_each_entry_safe(page, next, list, lru)
-		free_vmemmap_page(page);
+	list_for_each_entry_safe(page, next, list, lru) {
+		if (PageReserved(page)) {
+			memmap_boot_pages_add(-1);
+			free_reserved_page(page);
+		} else {
+			memmap_pages_add(-1);
+			__free_page(page);
+		}
+	}
 }
 
 static int alloc_vmemmap_page_list(struct list_head *head,
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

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

