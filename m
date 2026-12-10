Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942363;
	b=WDhcGUvzfl6z96C0C6sHphbjCbo8Cn77wkeynpiawx9u5qyUo+74RtOWn+uLmuynGkLS
	 E15eFWzg/SHn+bQAiWpkxj4qTDkzIouH+m/zB3g2/rxr7BTFY1tJ5x2g0p39ksZHQ+l/m
	 k4GB75p0RFuyMnDvQy9ILE0cL/UVRD1sEaf82gUaCns+y9d7klECNNKHu/toQ9AIBTP4f
	 kviSPW4T6F9GFb1zFeaZ66OBbXo6YCqxMkFVpIsGYzd46eKaIOUoBUqDPz/0BYUEcMxmr
	 /lAtT4jHeSZtSeI1kiKGq6HlgFwVYksxKk0sA8Aiib2YKqE9fxCsobY2KOM0Y9K9+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942363;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zFMADz16kMCo4/H9QGIq1BUW7RjETPyEQY1YEnBKlA8=;
	b=08gU+Ys3JVEQAdZsuOf/7/V1BZeXmr76aGVQCn3kYMS570V0iGfFH9sV6Yva7l+a9k6r
	 C7+ehyhtf/fN4lMo5/NJqv3WhVVA+h5mQhF3p4SBMVabsi9STMyXPWvH0c3xQ8bpZB1eR
	 eRYTkMzatrn7ub6cGmJSXO4yfw9K5/x4gltWe652/fxeybwD1qX9mqqFoRV4H3ZurKhXB
	 3d+0p4i1bI7AjVbs8Qd0ZUMRKSY+1gKPlZp6hhlqSOdH7BKjlisXP4m/iR8mRkikh6lU2
	 hlov6CQwvJH7Kbv7KcZZlQDQxUntCXGxbVFnI682K5Czo8VhNwrvwJ7kF2EcARyOUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AVafCutn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2990606A329;
	Thu, 10 Dec 2026 22:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AVafCutn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA081F00936;
	Thu, 10 Dec 2026 22:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942363;
	bh=zFMADz16kMCo4/H9QGIq1BUW7RjETPyEQY1YEnBKlA8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AVafCutnFeyyhmiyrQ+0JEl41qoui2NTNHhq3ZTdUmCYds6APQTy+81c732GU7ZM4
	 5pbsJm0w3FqWzy3N6KlHmybADFneFopdI9Kn0o8Va9ebDcMcwXPnNL3tDSyWsIIu9e
	 IJpAHE4pf+JuMZIRAznpTZiZAzZ2frRspc7rItic=
Date: Thu, 10 Dec 2026 14:39:23 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,rppt@kernel.org,
	osalvador@suse.de,osalvador@kernel.org,nao.horiguchi@gmail.com,
	ljs@kernel.org,linmiaohe@huawei.com,joao.m.martins@oracle.com,
	jiaqiyan@google.com,david@kernel.org,azpijr@gmail.com,
	akpm@linux-foundation.org,songmuchun@bytedance.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114112523.75208-3-songmuchun@bytedance.com>
References: <20261114112523.75208-3-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-fix-pmd-split-tlb-flush-race.patch removed from -mm tree
Message-Id: <20261210223923.6DA081F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: fix PMD split TLB flush race
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-fix-pmd-split-tlb-flush-race.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: fix PMD split TLB flush race
Date: Sat, 14 Nov 2026 19:25:22 +0800

Bulk HVO optimization converts vmemmap PMDs for a list of folios into
PTE tables before issuing a single global TLB flush. After publishing
a PTE table, a concurrent single-folio optimization can observe it and
remap its PTEs before the deferred flush:

CPU0                             CPU1
hugetlb_vmemmap_optimize_folios()
  hugetlb_vmemmap_pteify_folio()
    vmemmap_split_pmd()
      pmd_populate_kernel()
      /* TLB flush deferred */
                                 hugetlb_vmemmap_optimize_folio()
                                   vmemmap_pmd_entry()
                                   /* sees a PTE table */
                                   vmemmap_optimize_pte()
                                     set_pte_at()
  flush_tlb_all()

Modern MMUs permit overlapping TLB entries with different mapping
granularities only when they translate to the same physical address. In
this race, the stale PMD translation still points at the original vmemmap
backing range while the new PTE can point at a shared or replacement
vmemmap page for the same virtual address.

Serialize deferred PMD splitting against PTE remapping with the HVO
rwsem. Hold it for write across the split-only pteify batch and its TLB
flush, then downgrade it before remapping the folios' vmemmap pages.
This guarantees that no PTE remapper can observe a newly split PMD until
the stale PMD translations have been invalidated.

Link: https://patch.msgid.link/20261114112523.75208-3-songmuchun@bytedance.com
Fixes: f4b7e3efaddb ("hugetlb: batch PMD split for bulk vmemmap dedup")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fbdc3410-a4cf-457e-88e6-684380fbadfe
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261119090050.6858fd2871d2756c6d3c809a@linux-foundation.org
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Joao Martins <joao.m.martins@oracle.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb_vmemmap.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-fix-pmd-split-tlb-flush-race
+++ a/mm/hugetlb_vmemmap.c
@@ -311,6 +311,9 @@ static inline int vmemmap_restore_range(
  * is skipped, the caller must flush TLBs after all pteify operations are complete
  * before remapping the folio's vmemmap pages.
  *
+ * Note: The caller must hold vmemmap_remap_rwsem for write from the first
+ * pteify operation through the final TLB flush.
+ *
  * Return: %0 on success, negative error code otherwise.
  */
 static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
@@ -321,6 +324,8 @@ static int vmemmap_pteify_folio(const st
 		.flags		= flags,
 	};
 
+	rwsem_assert_held_write(&vmemmap_remap_rwsem);
+
 	return vmemmap_remap_range(start, end, &walk);
 }
 
@@ -400,6 +405,7 @@ static int vmemmap_restore_folio(const s
 	if (ret)
 		return ret;
 
+	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
 }
 
@@ -568,6 +574,7 @@ void hugetlb_vmemmap_optimize_folios(str
 	if (list_empty(folio_list))
 		return;
 
+	down_write(&vmemmap_remap_rwsem);
 	list_for_each_entry(folio, folio_list, lru) {
 		int ret;
 
@@ -592,12 +599,14 @@ void hugetlb_vmemmap_optimize_folios(str
 			break;
 	}
 
-	if (!nr_to_optimize)
+	if (!nr_to_optimize) {
+		up_write(&vmemmap_remap_rwsem);
 		return;
+	}
 
 	flush_tlb_all();
+	downgrade_write(&vmemmap_remap_rwsem);
 
-	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	list_for_each_entry(folio, folio_list, lru) {
 		int ret;
 
@@ -620,6 +629,7 @@ void hugetlb_vmemmap_optimize_folios(str
 	}
 
 	flush_tlb_all();
+	up_read(&vmemmap_remap_rwsem);
 	free_vmemmap_page_list(&vmemmap_pages);
 }
 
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

