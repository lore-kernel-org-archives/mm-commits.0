Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065574;
	b=sA4croOeKqzthFcSqCnzut1dTuCjI0hvB2MM4Iiy1y8+iGhnv8awST4ZnXC23EdVh8l/
	 A2iagTWHBmqJYNMtUWWINjdjMYSMl9Gnw4QI419RfuCjjeyGrtnhS4sTQ7BafPIM9UpjJ
	 g7Fw7wxYvhK7JYaZzoKP9jwu9PEEM3Li0IHirgSyuZIFt23uS0n0ouH2LPEzRJzT5pl6n
	 lTmttWWyYvvHt0Xlgc+Sr3gB0uUVIK2fipauOo4z53Wy5zXQJWIQ2RJkCpJGte3U5aZMY
	 sHqZ0xs3groiHl95OPlUJM7FsHvKyj7jjZV9gpCqWc9w3DtAj19Gfct66+8wV/OASXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065574;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0gWKxGUr3xjfXSXfUAHEOGNRbq4SN/uHKu7fkg7MThw=;
	b=RczEDhawyQZ2rb7wsVWFC9PzQ2zqtcNQiWV4Ys8UHKAeAC/UVG1u9OVTYYuoUxAumznr
	 IIglK5ALX2vwdDUNd/QDNuzvz70Se6+EZnCoxbQKc7uP5+cjJAtwU8JyVRojX5/bXz0ZC
	 yjKfvkl5TBS9E4rXY26bkh0YPxHBTkfffawNHr3opV8KOucBPoACp+xSkwoU/T6Ya22jT
	 TSepF3B9SfTJHc4VnejZWhgVxXwgbJtJCeuhVBfsdMuEZ9NUxcCvZcqRFEO95gFT81Nnk
	 318HIytC6GX8ymG0utKFF1PlvezhkHlnjejQ4PRN+sKmJuV+DkTSOphCHBO2Zp5AKUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nJCFkR1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC4E606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nJCFkR1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B391A1F01562;
	Sat, 12 Dec 2026 08:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065573;
	bh=0gWKxGUr3xjfXSXfUAHEOGNRbq4SN/uHKu7fkg7MThw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nJCFkR1H5oTGXgC9ihKuonHMhrQRdzw12aHwzFdPmpJdp6QzMyA9r6xLO33ZRhLfi
	 FebzusS/uX7IQ9vMQe6evqSyrnXYZNGkCFD/o7IHzT48vEltk8pfPxQkUxhO8/zsVi
	 mWrQopGFCRPPgmLYq7R2dAYrOAJQHbJPvfKJU490=
Date: Sat, 12 Dec 2026 00:52:53 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,nobody@kernel.org,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201095840.3034368-6-songmuchun@bytedance.com>
References: <20261201095840.3034368-6-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-drop-obsolete-restore-refcount-warning.patch removed from -mm tree
Message-Id: <20261212085253.B391A1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: drop obsolete restore refcount warning
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-drop-obsolete-restore-refcount-warning.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: drop obsolete restore refcount warning
Date: Tue, 01 Dec 2026 17:58:39 +0800

Commit bd225530a4c7 ("mm/hugetlb_vmemmap: fix race with speculative
PFN walkers") added this warning alongside RCU protection that
serialized page_ref_add_unless() against HVO remapping. The zero head
refcount was part of that protocol while the vmemmap was folded or
unfolded.

That RCU protection was later removed by commit 32c440d67e6c ("mm:
drop fake head checks") and commit 01b1d0ffb6f7 ("hugetlb: remove
VMEMMAP_SYNCHRONIZE_RCU"). Commit 0120a603afad
("mm/hugetlb_vmemmap: map the shared tail page writable") now handles
the original race by allowing a late cmpxchg to fail safely against
the zero refcount on the shared tail page.

The head folio refcount no longer participates in this protection.
Drop the stale warning from the restore path.

The matching warning in the optimize path remains necessary because
that path copies the head struct page. A zero refcount prevents
concurrent users from acquiring a reference and writing to it during
the copy. Document this requirement at the warning.

Link: https://patch.msgid.link/20261201095840.3034368-6-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: nobody <nobody@kernel.org>

 mm/hugetlb_vmemmap.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-drop-obsolete-restore-refcount-warning
+++ a/mm/hugetlb_vmemmap.c
@@ -348,6 +348,11 @@ static int vmemmap_optimize_folio(const
 
 	rwsem_assert_held(&vmemmap_remap_rwsem);
 
+	/*
+	 * The refcount must remain zero to prevent concurrent users from
+	 * acquiring a reference and writing to the head struct page while it
+	 * is copied during remapping.
+	 */
 	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);
 
 	if (!vmemmap_optimizable_order(folio_order(folio)))
@@ -408,7 +413,6 @@ static int __hugetlb_vmemmap_restore_fol
 	int ret;
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);
 
 	if (!folio_test_hugetlb_vmemmap_optimized(folio))
 		return 0;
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

