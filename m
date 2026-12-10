Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942466;
	b=gUKZpV0wUgHeRPzo700Yu1zt6VGJfO+57+VAdF/Pf80T/xn9o8dLOFYOhT8Am9uxD6Lf
	 /DdQ+Dvfcng8VqfzQHaHGTEsrz+nouwo4MTiP+q2VCD60B96O85kMJiNW3PmlTrdtpiTW
	 twSZBAesvqSkuEnlYR2xe5XCTvZT2clShfxiFQG+ZFB2JYQUHY88foKUb2wSsHYbIgv59
	 yVQouSclQNXIXa/OqGzPyeCIpC7HvEgo63Wg+jFmoINwPyk3P1fbFcb52ryqH9eH6xW05
	 yg9G/0cVhG46ggTu0iWBasuhNAT8REj2uw1V9h7T3BRmp/htYPL1bv97xM5+8Ee+7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942466;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hUXyZq2uAvFM1kQlMFnPRm4selFysJ+nsaiw4RRjbuM=;
	b=pVaOgLAC/I4VYmV/63ShccSjqVkp0E9w4sMqnE9W2n27vgXi4oUrmQF0ieanE1ioZBZi
	 pI57cR08nZ2flUc46mwIDuTw+VELb1oxHLOw6Yhq3EGiQOxuC49MCuQx4ADfLBaooEFFu
	 44lPzZFPKbdEJ+dviz5P3W4i2sKsPGNov33RebF+0qtFAM7SiZm4IpYkAiyp7AvP3SrYh
	 yZOExqR40dgZ+eGeD5yQn2fh3WV8eAo2ik1y5hGp3iy+DSGmo/d8eQgnjGwEQmbj73LEk
	 P0nf8uT5/0oFO0qn01D3RY5SADrwhRsLHCd1HbJqCUKHSb329nekPMXSTLh5/W7CSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=K7luNCMK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4F6606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=K7luNCMK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DD61F00936;
	Thu, 10 Dec 2026 22:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942466;
	bh=hUXyZq2uAvFM1kQlMFnPRm4selFysJ+nsaiw4RRjbuM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=K7luNCMK8ZyfpDaWF3W2nA57vXxG8bA+wp40SD9nydViyZbDKfijMcHkm/M9OUaVh
	 tOyP+5xx+5Mg3cN5yR68BFP6UOStSiCeX0W2r+e/tT04LBAOqR8ssh0Z0KgbB4s8z+
	 DsE7BaAjJFfY/2w9FFI/GmpWWBZODQu3x10sMGVI=
Date: Thu, 10 Dec 2026 14:41:05 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,osalvador@kernel.org,
	muchun.song@linux.dev,david@kernel.org,lihongfu@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124-for-gather-surplus-v1-1-231e5660f3d8@kylinos.cn>
References: <20261124-for-gather-surplus-v1-1-231e5660f3d8@kylinos.cn>
Subject: [merged mm-stable] mm-hugetlb-fix-nr_hugetlb-accounting-for-kept-surplus-folios.patch removed from -mm tree
Message-Id: <20261210224106.33DD61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: fix NR_HUGETLB accounting for kept surplus folios
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-fix-nr_hugetlb-accounting-for-kept-surplus-folios.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: mm/hugetlb: fix NR_HUGETLB accounting for kept surplus folios
Date: Tue, 24 Nov 2026 12:41:02 +0800

Commit a11a13ebbc5d ("mm/hugetlb: account restored reservations before
freeing folios") reworked the free path of gather_surplus_pages(): when
the pool was resized concurrently, folios that are no longer surplus are
kept and enqueued directly instead of being freed.

However, folios on the surplus list are accounted in NR_HUGETLB when
allocated in alloc_surplus_hugetlb_folio(), and every other path that
returns an already accounted folio to the free list decrements NR_HUGETLB
first, as folios on the free list must not be counted.  The new enqueue
branch skips that decrement, so the folio remains counted while on the
free list, leaving NR_HUGETLB permanently overcounted by
pages_per_huge_page for each kept folio.  Nothing corrects that later,
whichever path the folio takes next.

Fix this by decrementing NR_HUGETLB before enqueueing the folio, as done
in the other enqueue paths.

Link: https://patch.msgid.link/20261124-for-gather-surplus-v1-1-231e5660f3d8@kylinos.cn
Fixes: a11a13ebbc5d ("mm/hugetlb: account restored reservations before freeing folios")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/hugetlb.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/hugetlb.c~mm-hugetlb-fix-nr_hugetlb-accounting-for-kept-surplus-folios
+++ a/mm/hugetlb.c
@@ -2489,6 +2489,8 @@ free:
 		 * count as persistent and we must keep them.
 		 */
 		if (!h->surplus_huge_pages_node[folio_nid(folio)]) {
+			mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
+					    -(long)pages_per_huge_page(h));
 			enqueue_hugetlb_folio(h, folio);
 			continue;
 		}
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

