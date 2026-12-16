Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381531;
	b=5Ejt0Gxs00PkHX3cQ+2ycY0ia2cP5SSgvt/mtcswf1HgaKQ/CHC8t3ySGHQ3MwMqmxZZ
	 g7uVUPRz6BwWePGIzpDjjMacUj+P1K5t+dLM+9jjiq4nnyF9dTj+VEOEGoFl1GQp8albA
	 98z+xHP445g+i3Xyc6mrr3c6VjeW3Pb65BohSC5lg+7jv7PFNgI6/gyW+VrhlwjvRGW7u
	 PedZBaG9y3LZVAWQ0reURFloekoVLcCX83Ia2+kY6ap6o5SVgdepLaO7KkBQV5dJ2j8MG
	 t7zGji/O28Z7J3AalkJj5qLTrj2aT6QzzES1TBpfK9QJqsPobupVofpChevztIeP0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381531;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=8fjd+rVzaMEDqqiCEceLGSvTGCypM6TMJ9HuQyWC3Sw=;
	b=AL9+Jts2SNk9ujOWUSwodbU2fQko3gc92XCBNlQNPxxa3KSVGcsY571jaHk2ABngZfpj
	 ETrEKRWIVrQPkUVTkHkl9AO1Kf4nXsXPCTU4yap0zddA4TE8Bdop2wibrJ7gLO4QhJvTi
	 COWC3IdafXDXcqRNkWAyTlwo8Zu5XUgq+j0HnLN36a9XW28C1kqWBmSxghG8RnKQ2eXXp
	 1vWhtdKUbgjoI26DobWXxSUoRHg8Ys3h4ckZ7Tgr6vlFrLVbYvNtTGkxAbGB2tnniomdm
	 ue59ANKZgN3IG5ODC87XZGAQsOro04ewQ6jtaUK8stp8a6Bio6jNcJ5kvQajZv99qZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gjQ02UHo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F669606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gjQ02UHo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9871F00936;
	Wed, 16 Dec 2026 00:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381530;
	bh=8fjd+rVzaMEDqqiCEceLGSvTGCypM6TMJ9HuQyWC3Sw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gjQ02UHovsFJfkdS/gm1oZ0SFibOrT1ofP2GzpK3OUKXIyJVqcHzUv91O3lrT4vXo
	 bKL1M9+SHgOfR+vGqW/BB1Y8ugOlKsIhHmUbPgKqG/UR9DQCAL0X1FnK/gVn4VSRxt
	 EFhJzmI3blMns3pdSOrNr6io8T/e83zhWQaFbcOg=
Date: Tue, 15 Dec 2026 16:38:50 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,zhaozhengzhuo@uniontech.com,
	yuzhao@google.com,yuanchu@google.com,youngjun.park@lge.com,
	ying.huang@linux.alibaba.com,willy@infradead.org,weixugc@google.com,
	wangzicheng@honor.com,vernon2gm@gmail.com,vbabka@kernel.org,
	usama.arif@linux.dev,tz2294@columbia.edu,surenb@google.com,sj@kernel.org,
	shakeel.butt@linux.dev,ryncsn@gmail.com,ryan.roberts@arm.com,
	roman.gushchin@linux.dev,rientjes@google.com,ridong.chen@linux.dev,
	qi.zheng@linux.dev,nphamcs@gmail.com,nico.pache@linux.dev,
	muchun.song@linux.dev,mhocko@kernel.org,maxmuzaf@gmail.com,ljs@kernel.org,
	liuxiang.277@bytedance.com,lianux.mm@gmail.com,liam@infradead.org,
	lance.yang@linux.dev,kunwu.chan@gmail.com,joannelkoong@gmail.com,
	jm5905938@gmail.com,hui.zhu@linux.dev,hughd@google.com,hi@tychen.cc,
	hannes@cmpxchg.org,gourry@gourry.net,ehab.ababneh@intel.com,dev.jain@arm.com,
	david@kernel.org,chrisl@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	akpm@linux-foundation.org,kasong@tencent.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209-mglru-fg-v9-16-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-16-9a20fce0c70d@tencent.com>
Subject: [merged mm-stable] mm-huge_memory-mark-folio-as-accessed-more-accurately-on-split.patch removed from -mm tree
Message-Id: <20261216003850.9A9871F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/huge_memory: mark folio as accessed more accurately on split
has been removed from the -mm tree.  Its filename was
     mm-huge_memory-mark-folio-as-accessed-more-accurately-on-split.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kairui Song <kasong@tencent.com>
Subject: mm/huge_memory: mark folio as accessed more accurately on split
Date: Wed, 09 Dec 2026 04:24:46 +0800

The behavior of updating the folio's access info isn't consistent for
huge mapping splitting or ordinary unmapping. The page table's young
flag has to be translated into folio's access info.

Right now it only checks and sets the folio's referenced flag, which isn't
enough since folio flag updates on access have their own rules. Ordinary
unmapping (zapping) calls folio_mark_accessed(), but only for a VMA with
recency: vma_has_recency() is false for VM_SEQ_READ, VM_RAND_READ and
FMODE_NOREUSE areas, where an access carries no recency info by
definition, so a split must not promote such a folio either.

So use folio_mark_accessed_vma() here too, like the zapping paths. Keep
accounting the young PTE as a cache access, sticking to the current
behavior.

Link: https://patch.msgid.link/20261209-mglru-fg-v9-16-9a20fce0c70d@tencent.com
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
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
Cc: Joanne Koong <joannelkoong@gmail.com>
Cc: Hui Zhu <hui.zhu@linux.dev>
Cc: Maxim Muzafarov <maxmuzaf@gmail.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Ridong Chen <ridong.chen@linux.dev>

 mm/huge_memory.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/mm/huge_memory.c~mm-huge_memory-mark-folio-as-accessed-more-accurately-on-split
+++ a/mm/huge_memory.c
@@ -3110,8 +3110,8 @@ static void __split_huge_pud_locked(stru
 
 	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
 		folio_mark_dirty(folio);
-	if (!folio_test_referenced(folio) && pud_young(old_pud))
-		folio_set_referenced(folio);
+	if (pud_young(old_pud))
+		folio_mark_accessed_vma(folio, vma);
 	folio_remove_rmap_pud(folio, page, vma);
 	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
 		-HPAGE_PUD_NR);
@@ -3233,8 +3233,8 @@ static void __split_huge_pmd_locked(stru
 			folio = page_folio(page);
 			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
 				folio_mark_dirty(folio);
-			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
-				folio_set_referenced(folio);
+			if (pmd_young(old_pmd))
+				folio_mark_accessed_vma(folio, vma);
 			folio_remove_rmap_pmd(folio, page, vma);
 			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
 			folio_put(folio);
_

Patches currently in -mm which might be from kasong@tencent.com are


