Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763537;
	b=BfoI2R9DKPaIcDDWdFBXNiRMRfJ8bcBC9lDDjnVjANsz9A/zYejTAPYIDsIgGUOMOBiI
	 JkSEWPnCmwyKw5Ab4aCzWQU6Mfi27n7iMuB6qzlRdvXgoUzri20iXAW0O+xv3QbRHaz3c
	 7eeA9ZZec9KCtw8HfTdHr5iQQZ4zOQwkF4KPul1E9ws++8L/Gr0JCjFWJBA5femvMbT4a
	 b27bFeOEhGIQRXoFVRIdORZIBlox/oc56NM0uOR6cWNaBDNGIRQiqaPEuXPIM8WyL/Cnq
	 S0T90kwlN7sDhdcP7fDbFcB8XQSz2WFXnpL5iShfBrJQ9v1xQcmhmLNxCDxDAaJTQ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763537;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TvJhB0sempBPQ1vVcK/ppJEPdBADdbBJ5OPbuQA5Mfk=;
	b=H1Fs0VUsa+ErD9rUWNJj8viERP5k3CcZVtU5TaF1mLWL+inO7yUrL8hSiNycLahOmh2L
	 ZQsbVDXhhogsccXlx/Yj5SdmqfvaTp80dIw7T+qITuw4WkumzjnFFEaydFS0GbgtrnngQ
	 wi2FOF9v58lxDhEZG2fLNh2IDDUR5IcTEkIbpamTSagyWSOrLtH/3IpgGrTNkNw/NwoFn
	 ZumbW/6mkGDhJrSSocOzD3qgjuI4xLLSIoD5uWqSJh15p3C4kvJupnkkUU/UVNaFghFK0
	 W4aW2Cu4PDnRtA3O9GGIWnMVRh+pbPYqxepIdsdv6+WF8USEoPfaR72YtTE8s+4C4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OjG+IfUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E95606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OjG+IfUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548D71F0092B;
	Tue,  8 Dec 2026 20:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796763537;
	bh=TvJhB0sempBPQ1vVcK/ppJEPdBADdbBJ5OPbuQA5Mfk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OjG+IfUF8NvVzcKEygAYLe+MySXsIfLYEDY9P1XcBMOz1+ZLSFq93JnvRVcjYT82U
	 ixbsc4pCW6MgwiC7MCDgo5DYSP87UOukuco/WVhJWNZBZrKmCSrR3spHb2izryTNV5
	 dTYKBYjCYDIIIZBdFxj97TLnlnmBzZmu5WPAzUpY=
Date: Tue, 08 Dec 2026 12:58:56 -0800
To: mm-commits@vger.kernel.org,kasong@tencent.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209-mglru-fg-v9-13-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-13-9a20fce0c70d@tencent.com>
Subject: + mm-khugepaged-convert-to-lru-refs-based-operations-for-mglru.patch added to mm-unstable branch
Message-Id: <20261208205857.548D71F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/khugepaged: convert to LRU refs based operations for MGLRU
has been added to the -mm mm-unstable branch.  Its filename is
     mm-khugepaged-convert-to-lru-refs-based-operations-for-mglru.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-khugepaged-convert-to-lru-refs-based-operations-for-mglru.patch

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
From: Kairui Song <kasong@tencent.com>
Subject: mm/khugepaged: convert to LRU refs based operations for MGLRU
Date: Wed, 09 Dec 2026 04:24:43 +0800

For MGLRU, PG_referenced is only the lowest bit of the folio LRU refs
count, so folios with nonzero even refs no longer have the bit set.
folio_pte_referenced() testing the raw bit misses hot folios at
refs 2, 4 or 6, under-counting the referenced folios of a candidate range
and aborting otherwise good collapses with SCAN_LACK_REFERENCED_PAGE.

Test the refs count directly when MGLRU is enabled, mirroring the
smaps conversion with folio_test_lru_refs(), which also covers PG_young.
The classical LRU keeps the plain bit test.

Link: https://patch.msgid.link/20261209-mglru-fg-v9-13-9a20fce0c70d@tencent.com
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Barry Song <baohua@kernel.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Hugh Dickins <hughd@google.com>
Cc: SJ Park <sj@kernel.org>
Cc: David Rientjes <rientjes@google.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Vernon Yang <vernon2gm@gmail.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Tal Zussman <tz2294@columbia.edu>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Ehab Ababneh <ehab.ababneh@intel.com>
Cc: wang lian <lianux.mm@gmail.com>
Cc: Joanne Koong <joannelkoong@gmail.com>
Cc: Hui Zhu <hui.zhu@linux.dev>
Cc: Maxim Muzafarov <maxmuzaf@gmail.com>
Cc: Tianyi Chen <hi@tychen.cc>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Ridong Chen <ridong.chen@linux.dev>

 mm/khugepaged.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/khugepaged.c~mm-khugepaged-convert-to-lru-refs-based-operations-for-mglru
+++ a/mm/khugepaged.c
@@ -579,7 +579,7 @@ static bool folio_pte_referenced(struct
 		struct vm_area_struct *vma, unsigned long addr, pte_t pteval)
 {
 	/* The folio was referenced previously ... */
-	if (folio_test_young(folio) || folio_test_referenced(folio))
+	if (folio_test_lru_refs(folio))
 		return true;
 	/* ... or the PTE mapping was recently used */
 	return pte_young(pteval) || mmu_notifier_test_young(vma->vm_mm, addr);
_

Patches currently in -mm which might be from kasong@tencent.com are

mm-mglru-report-evictable-sizes-per-type.patch
mm-mglru-extract-lruvec_populated_min_seq-helper.patch
mm-mglru-reclaim-from-the-oldest-populated-gen.patch
mm-mglru-lift-the-forced-protection-of-reclaimer.patch
mm-mglru-skip-zones-above-reclaim_idx-instead-of-rotating-them.patch
mm-mglru-return-for-unavailable-anon-reclaim-earlier.patch
mm-mglru-balance-anon-and-file-scan-budget-by-refault-rate.patch
mm-mglru-lift-youngest-gen-protection-for-higher-priority.patch
mm-memcontrol-allow-update-of-lru-statistic-without-holding-lru-lock.patch
mm-memcontrol-avoid-potential-counter-leak-when-reparenting-local-stats.patch
mm-memcg-add-folio-based-lruvec-live-helper.patch
mm-mglru-make-generation-page-counters-atomic.patch
mm-mglru-frequency-guided-workingset-promotion-mglru-fg.patch
mm-mglru-make-folio-lru-referenced-times-count-a-generic-api.patch
mm-mglru-move-add-del-lru-size-accounting-out-of-lru_gen_update_size.patch
mm-mglru-gup-mark-folios-referenced-via-a-fast-helper.patch
mm-mglru-smaps-convert-to-lru-refs-based-operations-for-mglru.patch
mm-damon-convert-to-lru-refs-based-operations-for-mglru.patch
mm-khugepaged-convert-to-lru-refs-based-operations-for-mglru.patch
mm-madvise-adapt-for-lru-refs-based-operations-for-mglru.patch
mm-factor-out-folio_mark_accessed_vma.patch
mm-huge_memory-mark-folio-as-accessed-more-accurately-on-split.patch
mm-mglru-make-pg_workingset-helpers-work-based-on-folio-lru-refs.patch
mm-mglru-folio-lru-refs-based-active-inactive-number-accounting.patch
mm-mglru-make-folio_inc_lru_refs-lruvec-lockless.patch

