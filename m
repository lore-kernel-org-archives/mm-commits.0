Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755558;
	b=A+pJA5qZJ19CJqMBDRn4yghwxtytoUxZip3h9IfXiZPvkP76IZI2PF3eZcxff+RexOR5
	 wywIsqU3au1od8phLQVc56bySz9RUoBS8pPzeP6nybEZ1yKyWrmY8yyXjeUieFbA2HX12
	 ujdLTRCZXTbEmJ3quWTWUUxxS4VJUsw/dDZHJt/gMX2mmVdHmtWxvs54YuWA4rQ/SQbKX
	 vPh/neNSmN5rVFTtdErcuJii67D+cJFMj+vkt/YCQKNYRVp02j9Es8Srq1B2WlP4fD3V6
	 2aqUfnzHo/9m9JSxeOUJuDXVuXSu8X1gRq6K4KBZSkfEeq6bWANnqahGA3MH0CZ6AgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755558;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EuFeKuD0mhDExP3rgjltaDjmNG0Zk5gVe43+g2C7HRs=;
	b=ejYCBTA6AvOViJj0Sp4S+e0ny5vFqd/lJ92cDDIIiO7DUPQbqwwGhK4LGTMcN2xz7cvo
	 1zftISNlWhLzi86pKlLOWxhaEhf1p/cg7KQhcsXEI29axmXuwamc2xViXYp5aBV1UleFL
	 0ZCPXvONPckFz3YAnXm+Yh0zT6MIU/Ova9sofwQSXzKMegNyK7Vin1a5DG140G5sCZt+f
	 T+OIsyDIDFI/Vtl217Cf/VPegW2ufaFdFYGqAzL/ph12BSFeeSFQDb3e32K1fFBDQPkMd
	 rnYKeZ516kNYbZ0CTguuDjIylEOPzIvtTNBhR2A4k9YnidqUjtRaTnpB6YNDknGj4Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LB8q+G77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E1C606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LB8q+G77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E5E1F0092B;
	Tue,  8 Dec 2026 18:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796755557;
	bh=EuFeKuD0mhDExP3rgjltaDjmNG0Zk5gVe43+g2C7HRs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=LB8q+G77mLJYob3vJylltj2OLXBMWj8bVYWPHddRt1JUhcJgfvz5/kcXDJoaxklWu
	 u1rfLE92fFMv60y07lbLMKOdyRI7x6Ftb534Qcc+1HHbCo30p53/3rYlWYOABYXv8h
	 UHn+Fad4//x2tcDLX1xD1nJJv3gaztKmnU14lnMk=
Date: Tue, 08 Dec 2026 10:45:57 -0800
To: mm-commits@vger.kernel.org,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-19-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-19-c58829b0625c@kernel.org>
Subject: + mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch added to mm-unstable branch
Message-Id: <20261208184557.87E5E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: don't zap non-present entries when unmapping a folio
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
From: Chris Mason <mason@kernel.org>
Subject: mm/hugetlb: don't zap non-present entries when unmapping a folio
Date: Tue, 08 Dec 2026 15:50:11 +0100

When the owner of a private hugetlb mapping fails to allocate a folio
for COW, unmap_ref_private() unmaps the old folio from the forked
children, and marks them with HPAGE_RESV_UNMAPPED, so they get a SIGBUS
on their next access.

hugetlb_unmap_range() is supposed to only unmap that folio, but it
clears non-present page table entries unconditionally.

A child can silently lose its COWed folio while it is getting migrated,
or a hwpoison entry or uffd poison marker, without HPAGE_RESV_UNMAPPED
getting set. Consequently, it would not SIGBUS on the next access.

Let's fix it by ignoring non-present entries when unmapping a folio. As
the folio is locked, migration entries of that folio do not apply.

This has low urgency, as it requires a failing COW allocation in the
owner racing with migration or memory failure in the child. Let's not CC
stable.

[david@kernel.org: adjust comment and description]
Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-19-c58829b0625c@kernel.org
Fixes: 8c4894c6bc79 ("hwpoison, hugetlbfs: fix "bad pmd" warning in unmapping hwpoisoned hugepage")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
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
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>

 mm/hugetlb.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/mm/hugetlb.c~mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio
+++ a/mm/hugetlb.c
@@ -5457,6 +5457,14 @@ static void hugetlb_unmap_range(struct m
 		 */
 		if (unlikely(!pte_present(pte))) {
 			/*
+			 * If we have a folio provided, we only care about
+			 * present page table entries (folio is locked).
+			 */
+			if (folio_provided) {
+				spin_unlock(ptl);
+				continue;
+			}
+			/*
 			 * If the pte was wr-protected by uffd-wp in any of the
 			 * swap forms, meanwhile the caller does not want to
 			 * drop the uffd-wp bit in this zap, then replace the
_

Patches currently in -mm which might be from mason@kernel.org are

mm-swap-fix-large-swap-in-across-swap-file-extents.patch
hugetlbfs-do-not-grow-a-sealed-file-in-mmap.patch
mm-hugetlb-keep-surplus-folios-that-are-reserved.patch
mm-hugetlb-fix-reservation-leak-on-min_size=-mounts.patch
mm-vma-fix-uncharge-after-failed-stack-relocation.patch
mm-mremap-apply-the-mmap-offset-limits-on-expansion.patch
mm-mremap-respect-guard-gaps-on-in-place-expansion.patch
mm-vma-make-brk-mappings-non-executable-under-mdwe.patch
kfence-use-a-nofault-store-to-zero-the-guard-page.patch
mm-filemap-update-the-folio-order-range-atomically.patch
mm-userfaultfd-account-memory-allocated-for-unmap-events.patch
mm-userfaultfd-drop-fork-context-reference-outside-event_wqhlock.patch
mm-madvise-dont-declare-oom-for-madv_willneed-swapin.patch
mm-mprotect-fix-unpaired-notifier-start-at-address-0.patch
mm-cachestat-count-each-page-only-once.patch
mm-cachestat-restart-the-walk-after-each-entry.patch
percpu-queue-the-balance-work-on-an-unbound-workqueue.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch
mm-mglru-count-all-generations-as-evictable.patch
mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch
mm-mglru-report-root-reclaim-to-memorypressure_level.patch
mm-hugetlb-fix-truncated-copy-result-in-uffdio_copy.patch
hugetlbfs-fix-deadlock-between-hole-punching-and-memory-failure.patch
hugetlbfs-recheck-the-vma-range-after-the-lock-wait.patch
mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch
hugetlbfs-seal-shm_hugetlb-files-against-growth.patch
mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch
mm-hugetlb_cgroup-track-in-use-folios-per-cgroup.patch
mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch
mm-list_lru-fix-xarray-node-leak-at-destroy.patch
mm-list_lru-charge-per-memcg-lists-and-xarray-nodes.patch

