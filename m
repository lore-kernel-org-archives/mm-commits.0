Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065535;
	b=T+ZQ36iSMOpBm0oxeVTMk5+wkZrCyihDEruIntvM+Z8WuVAOKqTOaxx3YpHqGBg9zFYF
	 PFEseD3RJi/n+49ndu9r0MZlAV/cLt6mN71r6bUQDi4e2eV4QCsQTNBSHm069VBR9zW8Y
	 O/b3RE8AE3Pub1KD9e5go5/JR3/wEadheEohTn70MuBes6f3dJ5B0qar0ZivxOILaJkiN
	 KeN/eF+Xrr1zmRwCjcGOlOmKH4+KQnlpad4J+EkqOXngHfWFCxsnOVT2DmdsbNjgb9iSB
	 nOLBA2q8rZSyqtow9uGnQEIPZcY0L63xqVDmQOqZGrOyVLf5r38xgGPsC2S/TVaoGeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065535;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0KMXM01b3XD3pajmUowKI2pE6M6qgoj0BnNGrgLUyBQ=;
	b=ASm0HT5bQlu1mMZao2n80URiQ273nxIR0TTz9CDjrgXmXzddG6N1Ay5s+GAkr9HOt8sJ
	 8qHWBzvJB6y2W8MAOgxkbxorm+Fi6tSrlkJmGBMFBZgXR7SZw73Cx3YZsdhrhQs4mkObS
	 f+R8MVkYloD4kQDcA4OMRL2rjxiurU8eLrsBjDFH3t8iWfxAbRudX68d4Oex4yPA/iDzi
	 KkMHzZtDbHWTYonkgxNiF+MCCW4U5O9JJsWlfpflshOmFKfMm/RyE2U5oEfbUiRj8cyLo
	 RIKnnBx/yBFJ7ZaEBQk0J1JeB73TSR8tSQizB9r71m0OsWXsY/tTWOxvGq7mnpUy7Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1PYbj1sh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351A8606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1PYbj1sh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51CB1F01562;
	Sat, 12 Dec 2026 08:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065535;
	bh=0KMXM01b3XD3pajmUowKI2pE6M6qgoj0BnNGrgLUyBQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1PYbj1sh/qTFlVvsGImrUq8alOC2Zs4c7XYhr+7vYkakUFFk8XqYX3rKrPG4dJWsj
	 ALchwndzrdVUsqajjybQkL7qSJMRzHCqdSx6Zpo6jkqkNYnKFyUZGY75Xx4jjjaWwQ
	 phmyojmj+zUmaK2gr5PNmjFQOGqsuCKkW7QzxBVk=
Date: Sat, 12 Dec 2026 00:52:14 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vbabka@kernel.org,surenb@google.com,shakeel.butt@linux.dev,
	ryan.roberts@arm.com,rppt@kernel.org,riel@surriel.com,pfalcato@suse.de,
	nico.pache@linux.dev,mhocko@suse.com,matthew.brost@intel.com,ljs@kernel.org,
	liam@infradead.org,lance.yang@linux.dev,kas@kernel.org,
	joshua.hahnjy@gmail.com,jannh@google.com,hannes@cmpxchg.org,
	gourry@gourry.net,dev.jain@arm.com,david@kernel.org,chris@chrisdown.name,
	byungchul@sk.com,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	apopple@nvidia.com,usama.arif@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125115014.4014507-2-usama.arif@linux.dev>
References: <20261125115014.4014507-2-usama.arif@linux.dev>
Subject: [merged mm-stable] fs-proc-task_mmu-read-the-pmd-once-in-smaps_pmd_entry.patch removed from -mm tree
Message-Id: <20261212085214.E51CB1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/proc/task_mmu: read the PMD once in smaps_pmd_entry()
has been removed from the -mm tree.  Its filename was
     fs-proc-task_mmu-read-the-pmd-once-in-smaps_pmd_entry.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Usama Arif <usama.arif@linux.dev>
Subject: fs/proc/task_mmu: read the PMD once in smaps_pmd_entry()
Date: Wed, 25 Nov 2026 03:49:57 -0800

Patch series "fs/proc/task_mmu: smaps fixes for non-present and
device-private PMDs", v4.

This series contains two fixes for the smaps PMD path, plus the cleanup
they build on. They were extracted from the work on PMD swap entries for
anonymous THPs [1] and can be merged independently.

1. Read the PMD once in smaps_pmd_entry(), the way smaps_pte_entry()
   already does. No functional change.

2. Stop reading the accessed and dirty bits out of a non-present PMD
   in smaps, where they encode the softleaf entry rather than
   accessed/dirty state.

3. Account device-private PMDs using mapcounts in smaps, matching the
   PTE path. Shared mappings get proportional PSS, and exclusive
   mappings are counted as private.


This patch (of 3):

smaps_pmd_entry() dereferences the pmd pointer six times. Read it once
into a local with pmdp_get(), the way smaps_pte_entry() already does
with ptep_get(), so that every test sees the same value.

No functional change intended.

Link: https://lore.kernel.org/20261125115014.4014507-1-usama.arif@linux.dev
Link: https://patch.msgid.link/20261125115014.4014507-2-usama.arif@linux.dev
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Jann Horn <jannh@google.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Chris Down <chris@chrisdown.name>

 fs/proc/task_mmu.c |   11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

--- a/fs/proc/task_mmu.c~fs-proc-task_mmu-read-the-pmd-once-in-smaps_pmd_entry
+++ a/fs/proc/task_mmu.c
@@ -1022,14 +1022,15 @@ static void smaps_pmd_entry(pmd_t *pmd,
 	struct page *page = NULL;
 	bool present = false;
 	struct folio *folio;
+	const pmd_t pmdval = pmdp_get(pmd);
 
-	if (pmd_none(*pmd))
+	if (pmd_none(pmdval))
 		return;
-	if (pmd_present(*pmd)) {
-		page = vm_normal_page_pmd(vma, addr, *pmd);
+	if (pmd_present(pmdval)) {
+		page = vm_normal_page_pmd(vma, addr, pmdval);
 		present = true;
 	} else if (unlikely(thp_migration_supported())) {
-		const softleaf_t entry = softleaf_from_pmd(*pmd);
+		const softleaf_t entry = softleaf_from_pmd(pmdval);
 
 		if (softleaf_has_pfn(entry))
 			page = softleaf_to_page(entry);
@@ -1046,7 +1047,7 @@ static void smaps_pmd_entry(pmd_t *pmd,
 	else
 		mss->file_thp += HPAGE_PMD_SIZE;
 
-	smaps_account(mss, page, true, pmd_young(*pmd), pmd_dirty(*pmd),
+	smaps_account(mss, page, true, pmd_young(pmdval), pmd_dirty(pmdval),
 		      locked, present);
 }
 #else
_

Patches currently in -mm which might be from usama.arif@linux.dev are


