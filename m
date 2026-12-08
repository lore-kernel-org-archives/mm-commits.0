Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754056;
	b=w9PUtdJ5vhPbQgDFxdnlrVVSP5elOILDBDlLVMVunwBXFYKm7tyd/jH2CTpOYVZd5uX+
	 sWhn9JKRM6g/LzetgiSddmDJY65IOPOo9/UBvezbVTvo/zIX0Z3GRhEDsaLCwBSHesjAu
	 3aaZ7nKcdKSFg/I+5udkOT/5ezv9dagcM6GQ+VdUNeDBzgrvEdYTucJtwliidpOmoqqT+
	 Ujgaj2gO3oppUxiNI9Jpl2JIO60WbJDTiCvQhFZz7SqfWzWVnKEFvrm7czxSl5pPwD3Xi
	 6ux3PgjRmzKughyjZDEbrdsDq97ETPe0DCSGXLnEvTRExF+v67ThvKMKO50i7pnEnYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754056;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=D6NhngBzIc1nYNVyNEdrl+qTZ2KYbG9MoZu9K7Z/epM=;
	b=cNh2FKtMrU0U+Ah68ZHTuStt4gc6No/qLuqg2/nVXMj8ZSpX1Y6+7Mq+giEkgNVpxoht
	 BBvSi/YD7rvl4h+9r7Q5gOZXOawGgFgV4JdoOl+u41pPqkiEB3jt+14V6CDxBx9eoo+6s
	 wmGgdt/YFu1eTyFYnlej5nJvxZlh6B+GpMu6Vc3DuNUsz/zVPtEa6O7MYlvYNmX1EX243
	 rUKRZVAw3myEJLttM/EFu1WpiOfqHednjzu9UVzq7wH+uMpjnqR1nNIeNu3QB81BeO2ik
	 xKKWz8ZajFrRCOBCLx/hDnHMfhp8nZLHIq+qZuM4B1WCQbz/g+8LPxuXelVSJ0AhyVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=B3cpqgG5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9042C606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=B3cpqgG5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D0B1F00936;
	Tue,  8 Dec 2026 18:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754056;
	bh=D6NhngBzIc1nYNVyNEdrl+qTZ2KYbG9MoZu9K7Z/epM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=B3cpqgG5CFmknBnIPVr1a72BvaAI0Lkrv5zt6vM1cleuk+nSTSh56M/JL9GdGE6gV
	 pzFLgXOFbixh4284roX6XYpjSnKTNZVZ63Knw8nacADQQTG/mH6R8ctGHsoCwP84o8
	 hoVwTfVRUaeNw7JWUAmTNvA2sY0WCjKtJlG93K2I=
Date: Tue, 08 Dec 2026 10:20:55 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch removed from -mm tree
Message-Id: <20261208182056.59D0B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON
Date: Thu, 03 Dec 2026 12:37:46 +0100

When UFFDIO_COPY places a new folio into a MAP_SHARED hugetlb mapping,
hugetlb_mfill_atomic_pte() checks EOF under
filemap_invalidate_lock_shared() and holds it until the folio is mapped,
such that a concurrent truncation either unmaps the new folio, or we see
the new i_size. For other file-backed mappings, mfill_file_over_size()
checks EOF for all userfaultfd operations.

However, we don't check EOF for UFFDIO_COPY into MAP_PRIVATE mappings,
where the new folio does not go into the page cache, and we don't check
it for UFFDIO_POISON at all.

Consequently, both can install an anonymous folio or a poison marker
beyond EOF, even without racing with truncation. Accessing that range
then maps the stale folio or reports memory poison instead of raising
SIGBUS, and once the file is extended again, the stale folio or poison
marker remains instead of a fresh folio getting faulted in.

Reproduced by truncating a file and using UFFDIO_COPY in a private
mapping or UFFDIO_POISON on the truncated range: both succeed, and after
extending the file again, accessing the page returns the copied data or
raises SIGBUS. Further, artificially delaying hugetlb_mfill_atomic_pte()
before allocating the folio, while another thread truncates the file,
leaves the page beyond EOF mapped.

Let's fix it by checking EOF under the invalidate lock for all
UFFDIO_COPY and UFFDIO_POISON, and holding it until we installed the PTE.
UFFDIO_CONTINUE maps an existing page cache folio under the fault
mutex, which serializes against its removal on truncation.

This has low urgency, as it requires UFFDIO_COPY into a private mapping
or UFFDIO_POISON beyond EOF. No need to CC stable.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org
Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
Fixes: 8a13897fb0da ("mm: userfaultfd: support UFFDIO_POISON for hugetlbfs")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@kernel.org>
Cc: Hongfu Li <lihongfu@kylinos.cn>
Cc: Jinmeng Zhou <jinmengzhou22@gmail.com>
Cc: Mina Almasry <almasrymina@google.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Guillaume Morin <guillaume@morinfr.org>
Cc: Yang Shi <shy828301@gmail.com>
Cc: James Houghton <jthoughton@google.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Harry Yoo <harry@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Sasha Levin <sashal@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Hongbo Li <lihongbo22@huawei.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Andi Kleen <ak@linux.intel.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Joern Engel <joern@lazybastard.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>

 mm/hugetlb.c |   37 ++++++++++++++++++++++---------------
 1 file changed, 22 insertions(+), 15 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison
+++ a/mm/hugetlb.c
@@ -6529,13 +6529,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_
 	bool folio_in_pagecache = false;
 	pte_t dst_ptep;
 
+	/*
+	 * Check EOF and keep truncation out until we mapped the new folio or
+	 * installed the poison marker: truncation unmaps or removes it
+	 * afterwards.
+	 */
+	if (!is_continue) {
+		filemap_invalidate_lock_shared(mapping);
+		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
+			if (*foliop) {
+				folio_put(*foliop);
+				*foliop = NULL;
+			}
+			ret = -EFAULT;
+			goto out;
+		}
+	}
+
 	if (uffd_flags_mode_is(flags, MFILL_ATOMIC_POISON)) {
 		ptl = huge_pte_lock(h, dst_mm, dst_pte);
 
 		/* Don't overwrite any existing PTEs (even markers) */
 		if (!huge_pte_none(huge_ptep_get(dst_mm, dst_addr, dst_pte))) {
 			spin_unlock(ptl);
-			return -EEXIST;
+			ret = -EEXIST;
+			goto out;
 		}
 
 		VM_WARN_ON_ONCE(size == PMD_SIZE && hugetlb_pmd_shared(dst_pte));
@@ -6546,19 +6564,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_
 		update_mmu_cache(dst_vma, dst_addr, dst_pte);
 
 		spin_unlock(ptl);
-		return 0;
-	}
-
-	if (alloc_pagecache_folio) {
-		filemap_invalidate_lock_shared(mapping);
-		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
-			if (*foliop) {
-				folio_put(*foliop);
-				*foliop = NULL;
-			}
-			ret = -EFAULT;
-			goto out;
-		}
+		ret = 0;
+		goto out;
 	}
 
 	if (is_continue) {
@@ -6727,7 +6734,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_
 	spin_unlock(ptl);
 	ret = 0;
 out:
-	if (alloc_pagecache_folio)
+	if (!is_continue)
 		filemap_invalidate_unlock_shared(mapping);
 	return ret;
 out_release_unlock:
_

Patches currently in -mm which might be from david@kernel.org are

mm-mprotect-dont-skip-uffd-marker-install-when-racing-with-pte-table-reclaim.patch
mm-userfaultfd-prevent-poison-marker-loss.patch
mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch
mm-hugetlb-preserve-reservations-when-shrinking-on-highmem.patch
mm-hugetlb-account-temporary-folios-separately.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch
mm-memfd-recheck-the-page-cache-before-allocating-a-hugetlb-folio.patch
mm-hugetlb-count-again-if-the-reserve-map-shrank.patch
mm-hugetlb-account-restored-reservations-before-freeing-folios.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush.patch
mm-userfaultfd-reject-dax-mappings.patch
mm-filemap-avoid-retrying-faults-on-uffd-wp-markers.patch
hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch
mm-rmap-dont-fail-unmapping-hugetlb-folios-from-private-vmas.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

