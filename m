Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065587;
	b=J9+JSzDXchI9C14cx8Ms2olOrjw7rBk1WFDgUCrmJ+941ncba5peX0MeGddB0MnYfHPr
	 Kwn8m5RvA9FG+ps9LNPnNuXojvZfgEiCuIpUzvi1Puw0YFUK9WkoMIzLBp12hsuRFqjFK
	 gv1HSoAtEzvnPOrs+PWBZ7OzvRpyLAYaX85+8jzkIR59nbVVAD9OUA99vhcTsxcvFNqmL
	 oli+LiIwWViP7mWWfbmLFvG+IO8CFpQUwAnFJgD3c831QuJQtLABdI84KOVHgS2tfgV56
	 f66m7hVi/RsJG7CelbTbwHEHHBsyqhZl7sCTUqcdILNlrTz9gtgrOCGM+++bupH58TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065587;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=G880Mc8yL8mVMMLxGitF/tj1oNwJILJC9faonpEuHRs=;
	b=OweGqIOcF7cMnMNAVc7Dc6Q41oFUBU9FasvL53OsS4V6LdaYTbGCrDdxbjqeu+e6BY0B
	 AuwTrLwoEa94T1F3wTMAsfCeZ6UjXkdsg34ziLUuKcATeDpOxo2GAJzRYvSvIda7YG9oP
	 +xWwoGLnuQJWw27q4oXGNqy+nVeAL69elUdwx5Kqwi76TrdOd+GZt0iTtMK+2qGbrYVkW
	 45Jk8hMIlMut3o+QtjO5nljgquL9UhCBsSWWiKYTvV623V7hVmt1Z69Qvw060cUen3nju
	 5/ArQXHIRWStL2gReZFw1r8+ahq5YG/jOfTpwTKrLOyxaFfb11jGIL2r+uYLYWc8Neg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qHYL3d2Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A2B606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qHYL3d2Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3ED1F01562;
	Sat, 12 Dec 2026 08:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065586;
	bh=G880Mc8yL8mVMMLxGitF/tj1oNwJILJC9faonpEuHRs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=qHYL3d2QkNeUs7okAcFIOKWcMmq5scp0vQeLXTJCu90turYlg7NAWGtoFUl6X4OFs
	 7yYwzLKnONvGNiY9GU3iKCVH3aviD6lR3lZw+zqAqpbhG5FxQMrgdSB+QpmDhgNi+O
	 /PxLdnuTnUeSJOgv/7csu+5fxIAnBvD3gatdLVpM=
Date: Sat, 12 Dec 2026 00:53:06 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	usama.arif@linux.dev,tz2294@columbia.edu,surenb@google.com,
	shakeel.butt@linux.dev,ryan.roberts@arm.com,pfalcato@suse.de,
	osalvador@suse.de,nico.pache@linux.dev,muchun.song@linux.dev,ljs@kernel.org,
	liam@infradead.org,lance.yang@linux.dev,kas@kernel.org,jannh@google.com,
	dev.jain@arm.com,david@kernel.org,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,chris@chrisdown.name,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
References: <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
Subject: [merged mm-stable] mm-use-softleaf_migration_mkreadable-in-change_protection.patch removed from -mm tree
Message-Id: <20261212085306.AE3ED1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: use softleaf_migration_mkreadable() in change_protection()
has been removed from the -mm tree.  Its filename was
     mm-use-softleaf_migration_mkreadable-in-change_protection.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Down <chris@chrisdown.name>
Subject: mm: use softleaf_migration_mkreadable() in change_protection()
Date: Tue, 01 Dec 2026 20:59:09 -0800

change_protection() downgrades a writable migration entry to a readable
one in change_softleaf_pte(), change_non_present_huge_pmd() and
hugetlb_change_protection().  Each of them open codes the same choice: the
new entry is readable exclusive if the folio is anonymous, since a
writable anon migration entry implies AnonExclusive, and plain readable
otherwise.

PAGEMAP_SCAN's write-protect path needed the same downgrade, so
softleaf_migration_mkreadable() was added to leafops.h for it.  Let's use
it in change_protection() too.  Each site still handles the soft-dirty and
uffd bits itself as before.  hugetlb_change_protection() only looked up
the folio for this choice, so its local goes away.

The other places that choose between readable exclusive and readable
migration entries, such as try_to_migrate_one() and
__split_huge_pmd_locked(), carry over the exclusive state of the page or
of the old entry rather than downgrade a writable one, so they are left
alone.

No functional change intended.

Link: https://patch.msgid.link/1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name
Signed-off-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Tal Zussman <tz2294@columbia.edu>

 mm/huge_memory.c |    7 +------
 mm/hugetlb.c     |    8 +-------
 mm/mprotect.c    |    7 +------
 3 files changed, 3 insertions(+), 19 deletions(-)

--- a/mm/huge_memory.c~mm-use-softleaf_migration_mkreadable-in-change_protection
+++ a/mm/huge_memory.c
@@ -2704,16 +2704,11 @@ static void change_non_present_huge_pmd(
 
 	VM_WARN_ON(!pmd_is_valid_softleaf(*pmd));
 	if (softleaf_is_migration_write(entry)) {
-		const struct folio *folio = softleaf_to_folio(entry);
-
 		/*
 		 * A protection check is difficult so
 		 * just be safe and disable write
 		 */
-		if (folio_test_anon(folio))
-			entry = make_readable_exclusive_migration_entry(swp_offset(entry));
-		else
-			entry = make_readable_migration_entry(swp_offset(entry));
+		entry = softleaf_migration_mkreadable(entry);
 		newpmd = softleaf_to_pmd(entry);
 		if (pmd_swp_soft_dirty(*pmd))
 			newpmd = pmd_swp_mksoft_dirty(newpmd);
--- a/mm/hugetlb.c~mm-use-softleaf_migration_mkreadable-in-change_protection
+++ a/mm/hugetlb.c
@@ -6787,16 +6787,10 @@ long hugetlb_change_protection(struct vm
 		if (unlikely(softleaf_is_hwpoison(entry))) {
 			/* Nothing to do. */
 		} else if (unlikely(softleaf_is_migration(entry))) {
-			struct folio *folio = softleaf_to_folio(entry);
 			pte_t newpte = pte;
 
 			if (softleaf_is_migration_write(entry)) {
-				if (folio_test_anon(folio))
-					entry = make_readable_exclusive_migration_entry(
-								swp_offset(entry));
-				else
-					entry = make_readable_migration_entry(
-								swp_offset(entry));
+				entry = softleaf_migration_mkreadable(entry);
 				newpte = swp_entry_to_pte(entry);
 				pages++;
 			}
--- a/mm/mprotect.c~mm-use-softleaf_migration_mkreadable-in-change_protection
+++ a/mm/mprotect.c
@@ -221,16 +221,11 @@ static long change_softleaf_pte(struct v
 	pte_t newpte;
 
 	if (softleaf_is_migration_write(entry)) {
-		const struct folio *folio = softleaf_to_folio(entry);
-
 		/*
 		 * A protection check is difficult so
 		 * just be safe and disable write
 		 */
-		if (folio_test_anon(folio))
-			entry = make_readable_exclusive_migration_entry(swp_offset(entry));
-		else
-			entry = make_readable_migration_entry(swp_offset(entry));
+		entry = softleaf_migration_mkreadable(entry);
 		newpte = swp_entry_to_pte(entry);
 		if (pte_swp_soft_dirty(oldpte))
 			newpte = pte_swp_mksoft_dirty(newpte);
_

Patches currently in -mm which might be from chris@chrisdown.name are


