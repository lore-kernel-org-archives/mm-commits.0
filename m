Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363781;
	b=LOtneyZdIbYT2l3u7kkLhpJ+gLTfSIqdS0SWiB4PeS1jkpcpyjlFQr/jmssy0mVe/n+5
	 lZ5aKMd1l4NU66vuwFqltUgh/ZYkMZnB0+IGvlAmtmccUTBNaaQN9+/qdqp6ccBCsFIrP
	 6PFHnzJ/Q6SEV+pUSW8U2ntDg24ToKTrEakPQ8b4S8QQUb6m5BEQuFkjYZ3sJ597fNN+3
	 tzH4KjFqmlkO6FGod8Qwrnrm8XKRcLNq7jplPd/YSoNCLe0OkRtBh/2DK/AdwfMdkUxVm
	 zCn9VLmwNtxSGA6A1TPYuSXYFIGs3zGOY7JAJR35BBM08atpSC2u7Hp6taF135A9H+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363781;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BdQkc+pAus8f6oWvA+U5hEhvwAa6TaYKdQpXlqf9mzk=;
	b=ezm8a/0pH5DSIgTq6SC7O6m886GxS7gPa1O0kVO2Ji47cs06jfuUy9YG/IhySsgt2BPE
	 kAFDkqr+oX6T6wWG3kERWRD5xD+4Yw5sJwRdS5vJnMEqxQWBDDOaN0ESB61MYUsjaih4s
	 bjz5Ly498aQVv45a4CuEEbCB/MJVYiuEBo29jwUIrLdiG1S7hXOg3Ezr+JURVuCwiuWJk
	 HIuUFIljMxGnecOZxGW5fqAGcxkKkdTI1vUyUugIuaAjHov259DBrKCemGD1PW2u6nuuW
	 bPgProkBNwR2aNjuscELFvFrYz0OcJbpxmbYpTjjI80GE66feZIfGwkt4JxvHSDWEow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hBcsFZyQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCB3606A322
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 19:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hBcsFZyQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116491F00936;
	Tue, 15 Dec 2026 19:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797363781;
	bh=BdQkc+pAus8f6oWvA+U5hEhvwAa6TaYKdQpXlqf9mzk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=hBcsFZyQtB1BYGyqIJqv9vZosdtfKublX2PLJmrZ+wJSb9Fy5884nni6mmsu2oV9g
	 NyL4Ky3HLiDUxKtAuTw/BtGRRERHFG0jcGo90qX5xz/3Vs8k9rP9qWEghG+79ALGgo
	 fa5yzE8Zu/bCZtAu8qKOJO5gZFcn/uZTgaA4t8IY=
Date: Tue, 15 Dec 2026 11:43:00 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,vbabka@kernel.org,
	surenb@google.com,skhan@linuxfoundation.org,sj@kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,rdunlap@infradead.org,
	pfalcato@suse.de,mhocko@suse.com,ljs@kernel.org,liam@infradead.org,
	josef@toxicpanda.com,jglisse@redhat.com,jannh@google.com,hughd@google.com,
	felix.kuehling@amd.com,david@kernel.org,corbet@lwn.net,apopple@nvidia.com,
	alex.sierra@amd.com,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
Subject: + mm-mlock-dont-mlock-zone_device-folios.patch added to mm-unstable branch
Message-Id: <20261215194301.116491F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mlock: don't mlock ZONE_DEVICE folios
has been added to the -mm mm-unstable branch.  Its filename is
     mm-mlock-dont-mlock-zone_device-folios.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mlock-dont-mlock-zone_device-folios.patch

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
Subject: mm/mlock: don't mlock ZONE_DEVICE folios
Date: Tue, 15 Dec 2026 15:47:36 +0000

mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
for both mlock() and munlock(), but mlock_vma_folio() only checks
VMA_LOCKED_BIT.

So when a folio in an mlocked VMA is migrated to device memory,
remove_migration_pte() mlocks the device folio via rmap and nothing ever
munlocks it, leaving NR_MLOCK too high.

Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.

[ljs@kernel.org: drop documentation change, trim commit message]
Link: https://patch.msgid.link/20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org
Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Hugh Dickins <hughd@google.com>
Cc: Jérôme Glisse <jglisse@redhat.com>
Cc: Felix Kuehling <felix.kuehling@amd.com>
Cc: Alex Sierra <alex.sierra@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: SJ Park <sj@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>

 mm/internal.h |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/internal.h~mm-mlock-dont-mlock-zone_device-folios
+++ a/mm/internal.h
@@ -1019,7 +1019,8 @@ void mlock_folio(struct folio *folio);
 static inline void mlock_vma_folio(struct folio *folio,
 				struct vm_area_struct *vma)
 {
-	if (vma_test(vma, VMA_LOCKED_BIT))
+	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
+	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
 		mlock_folio(folio);
 }
 
_

Patches currently in -mm which might be from mason@kernel.org are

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
mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch
mm-make-mm_count-an-atomic_long_t.patch
mm-mglru-reparent-without-aging-the-parent-memcg.patch
mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

