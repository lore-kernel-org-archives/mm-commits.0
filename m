Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007125;
	b=CaXcEiacFM7r7uJMEESPkHvTEKRYgizQhYptxsaq0PPEje3V51lK7kd73KBirMOnh4mg
	 sxmXp5YnKRsv/VK7nzYdYkSqhH6dbPdkNQcf2RVz0nst7VO/3JPleDN817qS+NPew1JbE
	 J+44SWQpImI+wDO8Tqm0VRg229knn4/mxpJm7OjhE+/XTyjagO3u+Y4u8wUKPLswN8l2r
	 2mMkU2z/hc2bkMTkV75dSR6LrlMjBYs8Et1Awn3CRya2DoquwUcPM6tMhV58bQonKtWsC
	 iraSAGlT6y1+ZkVipbqnPblpWiTsFzEJSdHN4xvf9rJXCWqyLFwbfabVFvKg9egu2PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007125;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=a8uYOq7P5lOZzb4ifB6HVuAewqearR2b3msl3s3wIDE=;
	b=nB1KEsWBkDeOKfvvf8NwxFY5wOXY+NlzCbd7ja5CXKJWwmWFe+ygpehufkXwolVxT9Mq
	 HaH2XdIKpu4hmWW4p5zzC+Cye1Q9g+g1KqoAoMP6tEPuwyuD9UU2grI2fFN6f2ohzNE6b
	 qNwE5KwpT7MK3R5RHajU58Tdxf/NF0y20jvMpH2JTTQTXQ2/cJME0RMXUvmFa6OKLru5N
	 oKGe26y3tc9+X8lM0872yd0+K6UnF8ycEvFd+fL2GqJWuyfNExDNHwtcYncAY+DjPNIAQ
	 XH5eMUebKYGPMx02vc767OKfhHgRCWt540QCQj718O6Off1neL0i5wiqVW7+xLmO82Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EU1c4zuS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C537606A31C
	for <mm-commits@vger.kernel.org>; Mon, 30 Nov 2026 02:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EU1c4zuS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4054C1F000C1;
	Mon, 30 Nov 2026 02:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796007124;
	bh=a8uYOq7P5lOZzb4ifB6HVuAewqearR2b3msl3s3wIDE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EU1c4zuSd1hLzjZbICdrQSb/COhtZTaJhMdx9cYEICZ0oLOjt1k4CdKXEl8aRK6uL
	 S/IQPezzqc8qPwAbCdA22CK8bB8YQjfnM58ayv8F3zYhzOlh7XiMcA4CkzD8x9EEVT
	 HJT+eL2cgqxa6grAz8izFadgHKOPc5StktW5rkr8=
Date: Sun, 29 Nov 2026 18:52:03 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125-hugetlb_fixes_2-v1-7-db27fd2f71a8@kernel.org>
References: <20261125-hugetlb_fixes_2-v1-7-db27fd2f71a8@kernel.org>
Subject: + hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch added to mm-new branch
Message-Id: <20261130025204.4054C1F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: hugetlbfs: don't zero poisoned pages in a hole punch
has been added to the -mm mm-new branch.  Its filename is
     hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch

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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: hugetlbfs: don't zero poisoned pages in a hole punch
Date: Wed, 25 Nov 2026 23:33:05 +0100

Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
pagecache"), a poisoned hugetlb folio stays in the page cache, and we
must not access its poisoned pages.

However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
unaligned hole punch without checking for poison, which can cause
issues like machine-checks.

Let's fix it by simply not zeroing poisoned folios. We don't really care
about their content: the folio can no longer be mapped, and read() only
returns data up to the first poisoned page.

Only zeroing the pages that are not poisoned would need more thought, as
we cannot reliably identify the poisoned pages; that is future work.

Note that a folio that gets poisoned concurrently, after we checked it,
can still be zeroed, and sync'ing with memory failure handling is also
left as future work.

This has low urgency, as it requires a hole punch on a poisoned folio.

Link: https://patch.msgid.link/20261125-hugetlb_fixes_2-v1-7-db27fd2f71a8@kernel.org
Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Jinmeng Zhou <jinmengzhou22@gmail.com>
Cc: Hongfu Li <lihongfu@kylinos.cn>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Mike Kravetz <mike.kravetz@oracle.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Mel Gorman <mel@csn.ul.ie>
Cc: Dave McCracken <dave.mccracken@oracle.com>
Cc: Andy Whitcroft <apw@shadowen.org>
Cc: Adam Litke <agl@us.ibm.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: James Houghton <jthoughton@google.com>
Cc: Yang Shi <shy828301@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Gregory Price <gourry@gourry.net>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Wanpeng Li <liwanp@linux.vnet.ibm.com>
Cc: Andi Kleen <ak@linux.intel.com>
Cc: Kenneth W Chen <kenneth.w.chen@intel.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Joern Engel <joern@logfs.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.vnet.ibm.com>
Cc: KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Sasha Levin <sasha.levin@oracle.com>
Cc: Guillaume Morin <guillaume@morinfr.org>
Cc: Wanpeng Li <liwp.linux@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: luojiajun <luojiajun3@huawei.com>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: Daehyeon Ko <4ncienth@gmail.com>
Cc: Ackerley Tng <ackerleytng@google.com>
Cc: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
Cc: <stable@vger.kernel.org>

 fs/hugetlbfs/inode.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch
+++ a/fs/hugetlbfs/inode.c
@@ -656,7 +656,8 @@ static void hugetlbfs_zero_partial_page(
 	if (!end)
 		end = huge_page_size(h);
 
-	folio_zero_segment(folio, (size_t)start, (size_t)end);
+	if (!folio_test_hwpoison(folio))
+		folio_zero_segment(folio, (size_t)start, (size_t)end);
 
 	folio_unlock(folio);
 	folio_put(folio);
_

Patches currently in -mm which might be from david@kernel.org are

mm-hugetlb-charge-the-copy-made-at-fork-to-the-parent.patch
mm-mprotect-dont-skip-uffd-marker-install-when-racing-with-pte-table-reclaim.patch
mm-userfaultfd-prevent-poison-marker-loss.patch
mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch
mm-hugetlb-preserve-reservations-when-shrinking-on-highmem.patch
mm-hugetlb-account-temporary-folios-separately.patch
mm-hugetlb-account-temporary-folios-separately-fix.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation-fix.patch
mm-memfd-recheck-the-page-cache-before-allocating-a-hugetlb-folio.patch
mm-hugetlb-count-again-if-the-reserve-map-shrank.patch
mm-hugetlb-account-restored-reservations-before-freeing-folios.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush.patch
mm-userfaultfd-reject-dax-mappings.patch
uprobes-skip-mappings-not-managed-by-core-mm.patch
mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset.patch
mm-hugetlb-always-mark-new-page-cache-folios-migratable.patch
mm-memfd-mark-new-hugetlb-folios-migratable.patch
mm-hugetlb-free-surplus-folios-of-other-nodes-on-free.patch
hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
fs-proc-task_mmu-dont-clear-vm_softdirty-on-hugetlb-vmas.patch
mm-hugetlb-use-the-vma-lock-to-stabilize-flags-for-pmd-sharing.patch
rfc-mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

