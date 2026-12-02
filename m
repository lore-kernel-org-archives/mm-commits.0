Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176293;
	b=DJPp0yilFmlMYEDW2D2eFJIfqWWcezWyN1PxIMXk3anIf+r3O4NnAuPdFT+p/iKCAoN4
	 0+gusb0q+ldc1Ax3SzAlnLZPuTrA2uOkiv9zWQa8zQLT0d2672L9prVZtAdPlEjFnxLFz
	 YCD2atXh1LGPs/Zd+jBxnjYsFerNz4zTWmNONj1PxSxDgmT3zD/XClR3lnKlxBR1bPUzp
	 rLUJS2hlgA1YzQ3s4uRu2B6GCS0us0w1H0zqm+LJwy1RAfZ+YzxB9iOElkftiZUixpNNJ
	 HZltQYb4sgii1uybxSesGCtWU82juLW9gig3qIoB8by8PmyryZmvR0rm9UwZbBUUg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176293;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WkZefglrrmQHPJGY2k10GnYJc+juODdY574CPthsCoE=;
	b=iXbSNOJDfSrhsZr3eWGVQopnhGVGI7FFkw7O3gxhrikNPqSM6bxLhd5hNG81pc+g91ul
	 P/ky/wEuLWxG2eXm9E2JFN+YLgg8/jq1/EOc+ydusp+vX4EDRmGmumPzGn8EI8Anol+EK
	 93LJ4X5a4q2FmIj5QS9aG6MCUKIoMDgj4rZzYQ26u/oo4mo0/SaudirZAzOhZh6C0OEJg
	 82Oxjk4/8kEIAi9EVHsyo7LhetiK1RuEJj1liv715qsVs2zRpCO3cnvTN4nlKtE/8eqXN
	 px4MHxeXarCZw8aAcfduyYwYz9NfIpMtnEtrYpkorF4Y83bgBOJ6oGdmTUiXi+E4cuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i3ALur3+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7305606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 01:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i3ALur3+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4E41F000C1;
	Wed,  2 Dec 2026 01:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796176293;
	bh=WkZefglrrmQHPJGY2k10GnYJc+juODdY574CPthsCoE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=i3ALur3+wmXVpiZ54mKYMROB0NYd2Mkv/cWciUVzvdjYntrxgXEfdLg2KNFfrLlys
	 dO9rrJT/Y25vIbJxRJBjJT549VLvyxigyby9Da4QCNQDFbwsBkeebpKkzMR/z2d8Xf
	 3Fd07SIF2YT0wlMt5ZKe1TwgC/oVk2oeg4VUt2ag=
Date: Tue, 01 Dec 2026 17:51:33 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,zhaozhengzhuo@uniontech.com,
	yuzhao@google.com,yuanchu@google.com,youngjun.park@lge.com,
	ying.huang@linux.alibaba.com,willy@infradead.org,weixugc@google.com,
	wangzicheng@honor.com,vernon2gm@gmail.com,vbabka@kernel.org,
	usama.arif@linux.dev,tz2294@columbia.edu,surenb@google.com,sj@kernel.org,
	shakeel.butt@linux.dev,ryncsn@gmail.com,ryan.roberts@arm.com,
	roman.gushchin@linux.dev,rientjes@google.com,qi.zheng@linux.dev,
	nphamcs@gmail.com,nico.pache@linux.dev,muchun.song@linux.dev,
	mhocko@kernel.org,maxmuzaf@gmail.com,ljs@kernel.org,
	liuxiang.277@bytedance.com,lianux.mm@gmail.com,liam@infradead.org,
	lance.yang@linux.dev,kunwu.chan@gmail.com,kasong@tencent.com,
	joannelkoong@gmail.com,hui.zhu@linux.dev,hughd@google.com,hi@tychen.cc,
	hannes@cmpxchg.org,gourry@gourry.net,ehab.ababneh@intel.com,dev.jain@arm.com,
	david@kernel.org,chrisl@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	akpm@linux-foundation.org,chenridong@xiaomi.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202-mglru-fg-v7-6-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-6-5965a96d86d0@tencent.com>
Subject: + mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes.patch added to mm-new branch
Message-Id: <20261202015133.5E4E41F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mglru: skip the flags cmpxchg when nothing changes
has been added to the -mm mm-new branch.  Its filename is
     mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes.patch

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
From: Ridong Chen <chenridong@xiaomi.com>
Subject: mm/mglru: skip the flags cmpxchg when nothing changes
Date: Wed, 02 Dec 2026 04:18:46 +0800

folio_update_gen() and folio_set_lru_refs() always end with a
try_cmpxchg() on folio->flags, even when the new value equals the old
one. The locked instruction still takes the struct page cacheline in
exclusive state.

That is common in practice: a folio mapped by many processes is visited
once per mm during a page table walk, and after the first visit it is
already in the youngest generation with refs cleared and PG_workingset
set. isolate_folio() and the eviction paths also call
folio_set_lru_refs(folio, 0) on folios whose refs are already zero.

Break out of the loop when the flags would not change. The update is
complete at the point of that read: the flags already hold the target
value, and a concurrent change to them is ordered after it. When the
cmpxchg would have succeeded, the value written is the same, so no new
state becomes reachable.

What the patch drops is the retry. A retry re-reads the flags and
recomputes new_flags from the newer value, so it overwrites a concurrent
update with what this CPU wanted. For folio_update_gen(), a walker that
read an older max_seq can lose the cmpxchg against a promotion done by
another CPU, and then write its older generation back on the retry.
folio_set_lru_refs() can likewise clear a refs increment that raced with
it. Breaking out keeps the newer state.

No caller relies on the full barrier that the locked instruction
implied on the skipped path: the eviction and isolation callers run
under the LRU lock, and the others (page table walks,
folio_mark_accessed(), lru_gen_clear_refs()) only care about the
resulting flags value, which is already in place. Note that
lru_gen_inc_refs() already returns without any atomic when refs is at
LRU_REFS_MAX and the folio is in the workingset.

Tested on an i7-13700HX with turbo disabled and the performance
governor. N processes map the same 2GiB tmpfs file (huge=never) and
read every page, then one aging pass is triggered on their memcg
through /sys/kernel/debug/lru_gen ("+ <memcg_id> 0 <max_seq> 200 1").
Time per aging pass in ms, median of 5 runs of 10 passes each, averaged
over 2 boots of each kernel:

  processes    base   patched
          1    32.9      31.7   -3.5%
          8   195.1     160.2  -17.9%
         32   755.8     592.2  -21.7%
         64  1597.2    1260.6  -21.1%

With one process, every visit changes the generation, so there is
nothing to skip. Before the patch, perf annotate attributes 53-58% of
the walk_update_folio() samples to the lock cmpxchg in the inlined
folio_update_gen() in this test.

[kasong@tencent.com: adapted and rebased for the series]
Link: https://patch.msgid.link/20261202-mglru-fg-v7-6-5965a96d86d0@tencent.com
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Vernon Yang <vernon2gm@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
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
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Tal Zussman <tz2294@columbia.edu>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Ehab Ababneh <ehab.ababneh@intel.com>
Cc: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: Joanne Koong <joannelkoong@gmail.com>
Cc: Hui Zhu <hui.zhu@linux.dev>
Cc: Maxim Muzafarov <maxmuzaf@gmail.com>

 include/linux/mm_inline.h |    2 ++
 mm/vmscan.c               |    2 ++
 2 files changed, 4 insertions(+)

--- a/include/linux/mm_inline.h~mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes
+++ a/include/linux/mm_inline.h
@@ -255,6 +255,8 @@ static inline void folio_set_lru_refs(st
 	do {
 		new_flags = old_flags;
 		lru_set_refs_flags(&new_flags, refs);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
--- a/mm/vmscan.c~mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes
+++ a/mm/vmscan.c
@@ -3337,6 +3337,8 @@ static int folio_update_gen(struct folio
 		lru_set_gen_flags(&new_flags, new_gen);
 		lru_set_refs_flags(&new_flags, 0);
 		new_flags |= BIT(PG_workingset);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
 	*type = folio_flags_is_file_lru(&old_flags);
_

Patches currently in -mm which might be from chenridong@xiaomi.com are

mm-memcontrol-drop-unused-vmscan-tracepoint-include.patch
mm-vmscan-move-vmscan-tracepoints-to-a-local-header.patch
mm-vmscan-move-struct-scan_control-to-a-dedicated-header.patch
mm-vmscan-pass-scan_control-to-the-vmscan-tracepoints.patch
mm-mglru-add-tracepoint-for-scan_folios.patch
mm-mglru-add-lruvec_gen_size-helper.patch
mm-mglru-add-tracepoint-for-aging.patch
mm-mglru-pass-a-seq-range-to-lru_gen_add_folio.patch
mm-mglru-deactivate-anon-folios-into-the-oldest-generation.patch
mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch
mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes.patch

