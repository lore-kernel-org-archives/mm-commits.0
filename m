Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065536;
	b=uQq11TJYtdV40Jt4F/AgKWigmuYKRZvXDl/EKaW5927m7dwDPd6F2qoLCngA4Xjdc2T9
	 44d3PJJlA4YsV5W1lg3VpLL/KKEqcCDC98+5MbhTE9+Tj6b3m1pAuIjFxlbWy7ZfKwadQ
	 z40KWvLwudujsFwJnFbmDhiOC8BoFbGsztIo3sVoOzOBTDEZ+TbcGp7te21L8VGnRTg5o
	 tD2jDQQIk4KT0xAXnonxx1iq2u0to9wnSY5vehd4NqPioHqM/PQOa1ijrrZ0VtRPdWwZl
	 i44hXLw7esEKPFZ9szUCo1y7+DkM2J9TyzALz2uFcTxH8bHrZdvUpfXgTZUtqQlL1XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065536;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=2+HX1hJjxR4GnoGxo8rmfoMiS3ESk9YLOoA4GoZRzVM=;
	b=eH+VXcayxUZtwQqQUNXYx/uPAdxx2DbU4VuF6Rsn5ZqXzBaIq1tvP+OwVob/7IUD0KVB
	 0RRlzOmHySTdVvRn1H9sTWQXF8uOxrUysleWCRlcRNa2OimVl8Pb2RgGQ3SBQWMwG8Wqm
	 1OWFNs3+/ENrZblJMkb07Z68TTNgiu/qnFYyN17BV9V2FNlwkAv4ttLO+Nv7mSmVh3reO
	 ApbHJDA+K3kTdJzkSNPeR7GJBaXUn80w57a6WdyYeJHSrjm5eFDfBZBw1RiuNqRYw89+c
	 gVP8PLLk+ut8o6WNkuHN7hvf+v0Cmv4WaJR7P5+UdJiFafAW0Dsx2IlUylz3zH872lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="po/VBObF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70649606A325;
	Sat, 12 Dec 2026 08:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=po/VBObF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9A11F00936;
	Sat, 12 Dec 2026 08:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065536;
	bh=2+HX1hJjxR4GnoGxo8rmfoMiS3ESk9YLOoA4GoZRzVM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=po/VBObFDyEY5nApHMH3cIH5I1Q7iuO8BhjLoBhA+lb5AvhF+N+4dHZFdbjrALOsX
	 7lgi4chWVqwmq+eZCE5kyQQxrQ0NH0BI0kBQ8hCCW+UjpRh0TVJBUp8+5R43dn9A3I
	 3iiX7KRqecJeRSAPoJrT2Sih6zm+N8eKuyFVXwn8=
Date: Sat, 12 Dec 2026 00:52:15 -0800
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
Subject: [merged mm-stable] fs-proc-task_mmu-dont-read-young-dirty-from-a-non-present-pmd-in-smaps.patch removed from -mm tree
Message-Id: <20261212085216.3E9A11F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/proc/task_mmu: don't read young/dirty from a non-present PMD in smaps
has been removed from the -mm tree.  Its filename was
     fs-proc-task_mmu-dont-read-young-dirty-from-a-non-present-pmd-in-smaps.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
 	bool locked = !!(vma->vm_flags & VM_LOCKED);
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


