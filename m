Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018116;
	b=v5FeK9D3NqoVtNGSpYVfZL6ggImONyyA5yZJg9VcaKlUEDns/x3vbcoadFz8z3puPKcE
	 7y9DDRxGVGusd4aLHVmdl3N+QKjdjBW37bQY7RNA0G2JOpAp3nNAAnZBdvPItaAXth5QH
	 6uEVX85zmvY+HjuDwvUA4PzL9vFgkAAKbU1fYKh+k/HfDsFhP317CX7wUpywxtpu6XWyD
	 mxbOjobu7ATyIbI9ZSxYZrir/HOdSIW5JkTP0UW7n/bU/IPIxg4oXacgdgo/p+jsMQLEd
	 RGBxDJLnK4giTmpApz1ZXxcwmneBzrnknSkJBqqF5Ig8Fm3p4TJDBKKtB9AC62pGyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018116;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=dkbztppuvAf0DcqoVf7RWJ1Jmf21GM26YKosK7cmjpw=;
	b=q47GZ6vocNoGZ6IZTBSnCaNkCKH0rVNnTWiAiTog+xmDsIb/GdQHA4Qb7P8oQy7hLmF8
	 PeS2kPVsQZ1tb5+R5ddZruLCrKEMtDfK2nPcOTakAy/D+z75teNImSdHhOOkbVuWUdfSz
	 JzQ6vaPQlzG1ubbEM182yy7duYD0O3YrlivHIsFa3QEYd0fIn5Be1oA3O4of76bW+6T7l
	 yoUquivFAcGZ/KU1NXKlNfkF63jCNFCMTxPeBxALp7yHHrQDvldvdW6+xuGKk139J/q/G
	 bDjDNHNRpAV2fuBA1v7cMphdyzH64vX6tG5gZbkKUICsY6hohDRL1f+vDKW9D8vb4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AHDVUErP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDE5606A31C;
	Mon, 30 Nov 2026 05:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AHDVUErP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B832B1F00897;
	Mon, 30 Nov 2026 05:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796018115;
	bh=dkbztppuvAf0DcqoVf7RWJ1Jmf21GM26YKosK7cmjpw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AHDVUErP3NujfgcN+zddAn44tlikb86+j62AFb8qD1O7GD6gSH46rc9IUz08xBE2H
	 0JhHF8Jy8qh6cVWmUUAZOgVdyxlxUB6gpbhTG8YOz9Ue1WqACP+5A50Y43GMmif28K
	 OCuliqPyURbt5zj9Ir1eRQHyjrJremML4EtHoL+4=
Date: Sun, 29 Nov 2026 21:55:15 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vbabka@kernel.org,surenb@google.com,stable@vger.kernel.org,
	shakeel.butt@linux.dev,ryan.roberts@arm.com,rppt@kernel.org,riel@surriel.com,
	pfalcato@suse.de,nico.pache@linux.dev,mhocko@suse.com,
	matthew.brost@intel.com,ljs@kernel.org,liam@infradead.org,
	lance.yang@linux.dev,kas@kernel.org,joshua.hahnjy@gmail.com,jannh@google.com,
	hannes@cmpxchg.org,gourry@gourry.net,dev.jain@arm.com,david@kernel.org,
	chris@chrisdown.name,byungchul@sk.com,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,apopple@nvidia.com,usama.arif@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125115014.4014507-3-usama.arif@linux.dev>
References: <20261125115014.4014507-3-usama.arif@linux.dev>
Subject: + fs-proc-task_mmu-dont-read-young-dirty-from-a-non-present-pmd-in-smaps.patch added to mm-new branch
Message-Id: <20261130055515.B832B1F00897@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: fs/proc/task_mmu: don't read young/dirty from a non-present PMD in smaps
has been added to the -mm mm-new branch.  Its filename is
     fs-proc-task_mmu-dont-read-young-dirty-from-a-non-present-pmd-in-smaps.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/fs-proc-task_mmu-dont-read-young-dirty-from-a-non-present-pmd-in-smaps.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
From: Usama Arif <usama.arif@linux.dev>
Subject: fs/proc/task_mmu: don't read young/dirty from a non-present PMD in smaps
Date: Wed, 25 Nov 2026 03:49:58 -0800

smaps_pmd_entry() passes pmd_young() and pmd_dirty() to smaps_account()
for every PMD, including softleaf entries (migration and device-private),
where those bits encode the entry rather than accessed/dirty state.
smaps_pte_entry() only reads them when the entry is present.

On x86_64 the entry's offset is stored inverted across bits 9-58, which
overlap _PAGE_SAVED_DIRTY, so pmd_dirty() returns garbage: a clean 2MB
device-private mapping is accounted as 2048 kB dirty, and lazyfree
accounting is suppressed. pgtable_64.h also warns that the hardware can
set the accessed and dirty bits on non-present entries by mistake.

Only read the bits when the PMD is present.

Link: https://patch.msgid.link/20261125115014.4014507-3-usama.arif@linux.dev
Fixes: c94b6923fa0a ("/proc/PID/smaps: Add PMD migration entry parsing")
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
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
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Chris Down <chris@chrisdown.name>
Cc: <stable@vger.kernel.org>

 fs/proc/task_mmu.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/fs/proc/task_mmu.c~fs-proc-task_mmu-dont-read-young-dirty-from-a-non-present-pmd-in-smaps
+++ a/fs/proc/task_mmu.c
@@ -1020,7 +1020,7 @@ static void smaps_pmd_entry(pmd_t *pmd,
 	struct vm_area_struct *vma = walk->vma;
 	bool locked = vma_test(vma, VMA_LOCKED_BIT);
 	struct page *page = NULL;
-	bool present = false;
+	bool present = false, young = false, dirty = false;
 	struct folio *folio;
 	const pmd_t pmdval = pmdp_get(pmd);
 
@@ -1028,6 +1028,8 @@ static void smaps_pmd_entry(pmd_t *pmd,
 		return;
 	if (pmd_present(pmdval)) {
 		page = vm_normal_page_pmd(vma, addr, pmdval);
+		young = pmd_young(pmdval);
+		dirty = pmd_dirty(pmdval);
 		present = true;
 	} else if (unlikely(thp_migration_supported())) {
 		const softleaf_t entry = softleaf_from_pmd(pmdval);
@@ -1047,8 +1049,7 @@ static void smaps_pmd_entry(pmd_t *pmd,
 	else
 		mss->file_thp += HPAGE_PMD_SIZE;
 
-	smaps_account(mss, page, true, pmd_young(pmdval), pmd_dirty(pmdval),
-		      locked, present);
+	smaps_account(mss, page, true, young, dirty, locked, present);
 }
 #else
 static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
_

Patches currently in -mm which might be from usama.arif@linux.dev are

mm-zswap-use-separate-compression-and-decompression-requests.patch
mm-zswap-use-stack-requests-for-synchronous-decompression.patch
fs-proc-task_mmu-read-the-pmd-once-in-smaps_pmd_entry.patch
fs-proc-task_mmu-dont-read-young-dirty-from-a-non-present-pmd-in-smaps.patch
fs-proc-task_mmu-account-device-private-pmds-as-present-in-smaps.patch

