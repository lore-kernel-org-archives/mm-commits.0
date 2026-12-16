Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381461;
	b=HyOtGcc4VkZT47enTXv/GyJqgIIjLpsjeDd0KUXpQLPrNQu62LiP5UoCD6WPohAt2Yay
	 xlbvwNYSH2lSk3jmzeRQFBRr59DbMUwJsH8v+FbEVY275rnXjXnz+HGQH2DL1R5/n3BDy
	 VXBLY/g+bdd9Mo1URHyR62qt11r2ebCJJf/myr7hAXwzW97c0LhwVnEWVeRUQgC63Aqof
	 KtxZ3ZgMbbw5hOSTveP7W+FQFrJAt4ULy2HWVG7lPFJEv4bIFyJ+QTXIfZ42xqxhrOk/D
	 zQgloAJ/IaXsrP5XZgXzPtAEwlnzUbTTYmkeOa/D8gh6m+xBmPCiQz0J4qTpstkZSyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381461;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4ssFT87qSiTdgH7KDy5YY10SO2YYNJiu+G07+9LFe24=;
	b=gHFgzY/xBHCmlv6/G3zweRUlFy474fxT2bs1yLMVx3zOzALceZ9FK3/2XeSBApj4EDst
	 1Ew1eEDRk8kHgzg2SGVkagERKCJXo4cCOA6w4rIrFClewfsIcVpyKocBH42PmyO13oW9j
	 AR9RD8pr6seIvdppHa5QY/EcvVltZ/gED4RwwUErDlnxdAM/i2gyY6TM4zxS1+e6kpvJD
	 HdoWAG4gYzZgTbPPA7l9k0bi3ZQ6K39zawKNidUSVOE0Mjko2wRjO/zu9zEmlGDfcwlZF
	 DADfH/fL9e0kwfYnmQ7qxcbm+qKx9AnHObcEQ0Qyjbjcir7mewt5O+ExtIqphbWPEog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1kutjnyl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0025F606A31D;
	Wed, 16 Dec 2026 00:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1kutjnyl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686551F00936;
	Wed, 16 Dec 2026 00:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381460;
	bh=4ssFT87qSiTdgH7KDy5YY10SO2YYNJiu+G07+9LFe24=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1kutjnylq2IeZT/4eUD/R3NeF7vda7DOlm5E3zP1+ogA7l7YsRYBi32LRYHXnt5D3
	 iSgyqn3JQOanndXQEwyr4SLsAcMod1R+/BsZQ6KnXCRMF6oN8TERm5e3wMBpS8Gj+L
	 llTsIbitsH1x/APBYPd+7Wi0tICpGD1xx+AAnBHQ=
Date: Tue, 15 Dec 2026 16:37:40 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vivek.kasireddy@intel.com,vbabka@kernel.org,surenb@google.com,
	stable@vger.kernel.org,skhan@linuxfoundation.org,shy828301@gmail.com,
	shakeel.butt@linux.dev,sashal@kernel.org,rppt@kernel.org,rostedt@goodmis.org,
	roman.gushchin@linux.dev,ritesh.list@gmail.com,rientjes@google.com,
	riel@surriel.com,rdunlap@infradead.org,rakie.kim@sk.com,pfalcato@suse.de,
	peterx@redhat.com,osalvador@kernel.org,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,mhocko@suse.com,mgorman@suse.de,
	matthew.brost@intel.com,mason@kernel.org,ljs@kernel.org,lihongfu@kylinos.cn,
	lihongbo22@huawei.com,liam@infradead.org,lance.yang@linux.dev,
	kraxel@redhat.com,kas@kernel.org,jthoughton@google.com,
	joshua.hahnjy@gmail.com,joern@lazybastard.org,jinmengzhou22@gmail.com,
	jiaqiyan@google.com,jgg@ziepe.ca,jannh@google.com,hughd@google.com,
	harry@kernel.org,hannes@cmpxchg.org,guillaume@morinfr.org,gourry@gourry.net,
	dave@stgolabs.net,corbet@lwn.net,byungchul@sk.com,brauner@kernel.org,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,azpijr@gmail.com,
	axelrasmussen@google.com,apw@canonical.com,apopple@nvidia.com,
	aneesh.kumar@kernel.org,almasrymina@google.com,ak@linux.intel.com,
	airlied@redhat.com,aarcange@redhat.com,david@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-9-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-9-c58829b0625c@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-free-surplus-folios-of-other-nodes-on-free.patch removed from -mm tree
Message-Id: <20261216003740.686551F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: free surplus folios of other nodes on free
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-free-surplus-folios-of-other-nodes-on-free.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: free surplus folios of other nodes on free
Date: Tue, 08 Dec 2026 15:50:01 +0100

Surplus hugetlb folios are accounted per node, but reservations are
global. When free_huge_folio() frees a hugetlb folio whose node doesn't
have any surplus folios, we currently keep it as a free hugetlb folio.

However, we might then have surplus folios on other nodes that are no
longer required for the global reservations.

This can be reproduced with two NUMA nodes, nr_hugepages=1 on node 0 and
nr_overcommit_hugepages=1:

 (1) Allocate the single hugetlb folio on node 0 from the pool.
 (2) With MPOL_BIND to node 1, mmap(MAP_SHARED) a hugetlb memfd that
     needs a single folio. This will reserve + allocate a surplus folio
     on node 1.
 (3) Free the folio from (1).
 (4) With MPOL_BIND to node 0, fault in the folio of the memfd, which
     consumes the reservation and allocates node 0's free folio, and
     immediately punch a hole, freeing the folio without restoring the
     reservation. Node 0 has no surplus folios, so the folio is kept.

The pool ends up with a free surplus folio on node 1 that nobody
reserved:

  HugePages_Total:       2
  HugePages_Free:        2
  HugePages_Rsvd:        0
  HugePages_Surp:        1

Let's fix it by freeing a surplus folio of another node when
free_huge_folio() keeps a folio whose node has no surplus folios, using
the same rule as for the folio's own node: the free folios cover all
reservations without it.

With this fix, the surplus folio is already freed in (3), as the two
free folios then exceed the single reservation, and we correctly end up
with a single free folio on node 0 and no surplus folios.

Note that the freed surplus folio might have been required by a task
that was bound to that node. But we don't care about that: reservations
are inherently not NUMA aware, and anybody who needs guarantees on
specific nodes has to preallocate, like QEMU does, for example.

We don't free a surplus folio of another node if nobody can allocate the
folio we keep, because it is hwpoisoned or in an isolated pageblock: we
would replace a usable free folio by an unusable one. Memory failure
handling and memory offlining could then no longer dissolve it.

This has low urgency.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-9-c58829b0625c@kernel.org
Fixes: 7893d1d505d5 ("hugetlb: Try to grow hugetlb pool for MAP_PRIVATE mappings")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Tested-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@kernel.org>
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
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   36 ++++++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-free-surplus-folios-of-other-nodes-on-free
+++ a/mm/hugetlb.c
@@ -142,6 +142,8 @@ static void hugetlb_unmap_range(struct m
 				unsigned long end, struct folio *folio,
 				zap_flags_t zap_flags);
 static struct resv_map *vma_resv_map(struct vm_area_struct *vma);
+static struct folio *remove_pool_hugetlb_folio(struct hstate *h,
+		nodemask_t *nodes_allowed, bool acct_surplus);
 
 static inline bool subpool_is_free(struct hugepage_subpool *spool)
 {
@@ -1766,6 +1768,7 @@ void free_huge_folio(struct folio *folio
 	struct hstate *h = folio_hstate(folio);
 	int nid = folio_nid(folio);
 	struct hugepage_subpool *spool = hugetlb_folio_subpool(folio);
+	struct folio *surplus_folio = NULL;
 	bool restore_reserve;
 	unsigned long flags;
 
@@ -1814,19 +1817,40 @@ void free_huge_folio(struct folio *folio
 		folio_clear_hugetlb_temporary(folio);
 		spin_unlock_irqrestore(&hugetlb_lock, flags);
 		update_and_free_hugetlb_folio(h, folio, true);
+		return;
 	} else if (h->surplus_huge_pages_node[nid] &&
 		   h->free_huge_pages >= h->resv_huge_pages) {
 		/* Free this surplus folio that is not required globally. */
 		remove_hugetlb_folio(h, folio, true);
 		spin_unlock_irqrestore(&hugetlb_lock, flags);
 		update_and_free_hugetlb_folio(h, folio, true);
-	} else {
-		mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
-				    -(long)pages_per_huge_page(h));
-		arch_clear_hugetlb_flags(folio);
-		enqueue_hugetlb_folio(h, folio);
-		spin_unlock_irqrestore(&hugetlb_lock, flags);
+		return;
 	}
+
+	mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
+			    -(long)pages_per_huge_page(h));
+	arch_clear_hugetlb_flags(folio);
+	enqueue_hugetlb_folio(h, folio);
+
+	/*
+	 * This is not a surplus folio on this node, but we might have surplus
+	 * folios on other nodes that are no longer required, as reservations
+	 * are global and surplus folios are per node. So free another folio
+	 * instead.
+	 *
+	 * Don't do that if this folio cannot be allocated, because it is
+	 * hwpoisoned or in an isolated pageblock: we would replace a usable
+	 * free folio by an unusable one.
+	 */
+	if (h->surplus_huge_pages && !folio_test_hwpoison(folio) &&
+	    !is_migrate_isolate_page(&folio->page) &&
+	    h->free_huge_pages > h->resv_huge_pages)
+		surplus_folio = remove_pool_hugetlb_folio(h, &node_states[N_MEMORY],
+							  /* acct_surplus= */ true);
+	spin_unlock_irqrestore(&hugetlb_lock, flags);
+	/* We might be in atomic context, but freeing might need vmemmap pages. */
+	if (surplus_folio)
+		update_and_free_hugetlb_folio(h, surplus_folio, true);
 }
 
 /*
_

Patches currently in -mm which might be from david@kernel.org are


