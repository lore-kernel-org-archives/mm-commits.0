Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754034;
	b=CRKUcsAuSEOTB8NLJLwdu6aHJQwcbN7Fl7rYx3INVw+HdIcHVEii8fhThmqkW7hhSb0j
	 8bE+XSlvGAiz3oiI9oKzREZ3q/LO6yV1U7w4HC8WIKdtyHA6vyMuL9NZjSiaKDPbzxklE
	 3jo3GUZDaxYhT5le8EwxtkTdl4igg22yDIsom4gjze0BMgPr81Z+MWJRqsGhTYPIkpTno
	 4ApTE8LJtAaOjbSM0dCqTX4QBkCyKaOcK37zOMyOSaYffqvFYUTWj+X225y3Mi0MTfx20
	 jITt6M1hZpJLOJBp8dkYGAgSlJJrZLPTbE8JtvO/6dLpsK5uqGujfFJE1fzv5A0lWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754034;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZNIYZsRdXM9XmEWcQo84r19QZ/cGBCivZd907vVRJsw=;
	b=g2gHpceZc3Py7qwKIPxzjScmbxUsYNB0IiUN6O9vUiD0dbHybtgchFoDF/KZ/mgls8eh
	 Q1U7/aHZUJjGxflruEQoQV/lwdw09IaN8y2RfPxtH9odH5fwaJRD6qxeZX5/0x8XKqz8m
	 ZydkyeFGV8lyZJDNncmCu1++qjmm/VS8BAlQ6P7lyzjUWB44+tfbRHfJpsM77Kwub0E4i
	 aVmAyHzPvpBPTg2yv1RJaaxaAxIYfmZxcvA4nxTXVP6Sc4USpRBHq7BHIade8PhS2ppq/
	 kK1r5m2MZoGaJzloQz1wdpyDlH077sPyXukNWHxF3kpBZ6lSQkCSdVvGVlQBwmM0ytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gSQ7FpT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9FA606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gSQ7FpT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A47A1F0092B;
	Tue,  8 Dec 2026 18:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754034;
	bh=ZNIYZsRdXM9XmEWcQo84r19QZ/cGBCivZd907vVRJsw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gSQ7FpT96/ELL1H1lZQkTU8aCc/qD5enfhmxEWuOVcqnLim2h2r/v1fQnbjuXDlIa
	 1CLqNMvI0oRgaxSeDlZAXkMp3KF2A/FI1wGQIk2p93wSmY13Cokl/q7tJmxgI3YYIz
	 vSOlJUX8PTX+0sTHVlkyN95PcHB+GejWb4to8EdI=
Date: Tue, 08 Dec 2026 10:20:33 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-10-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-10-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] mm-hugetlb-wait-for-deferred-frees-before-failing-an-allocation.patch removed from -mm tree
Message-Id: <20261208182034.3A47A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: wait for deferred frees before failing an allocation
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-wait-for-deferred-frees-before-failing-an-allocation.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: wait for deferred frees before failing an allocation
Date: Thu, 03 Dec 2026 12:37:33 +0100

With optimized vmemmap, we defer freeing surplus folios to a workqueue,
which restores the vmemmap and frees the folio, or adds it back to the
pool if restoring the vmemmap fails.

However, until the worker has run, the memory is neither in the buddy nor
in the pool.

Consequently, a task that unmaps surplus folios and immediately faults
in new ones can get SIGBUS.

Reproduced by artificially delaying the worker, filling memory with
surplus folios, unmapping one and touching a new one: the task gets
SIGBUS.

Let's fix it by waiting for deferred frees and retrying once if an
allocation fails while frees are pending.

This has low urgency, as it requires overcommitting surplus folios under
memory pressure. No need to CC stable.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-10-9bbeabb555d2@kernel.org
Fixes: b65d4adbc0f0 ("mm: hugetlb: defer freeing of HugeTLB pages")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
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
Cc: Jiaqi Yan <jiaqiyan@google.com>

 mm/hugetlb.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/hugetlb.c~mm-hugetlb-wait-for-deferred-frees-before-failing-an-allocation
+++ a/mm/hugetlb.c
@@ -3220,6 +3220,9 @@ static struct folio *__alloc_hugetlb_fol
 	};
 
 	folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
+	/* Wait for deferred freeing and retry once before giving up. */
+	if (IS_ERR(folio) && flush_work(&free_hpage_work))
+		folio = hugetlb_alloc_folio(h, &mpoli, memcg_mm, alloc_flags);
 
 	mpol_cond_put(mpol);
 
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
mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch
fs-proc-task_mmu-dont-clear-vm_softdirty-on-hugetlb-vmas.patch
hugetlbfs-fix-integer-overflow-when-punching-holes.patch
hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch
hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit.patch
hugetlbfs-dont-skip-private-vmas-when-unmapping-on-truncation.patch
mm-hugetlb-serialize-private-faults-with-truncation.patch
mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch
hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch
mm-rmap-dont-fail-unmapping-hugetlb-folios-from-private-vmas.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

