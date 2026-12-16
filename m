Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381522;
	b=LgoEI861NSecXxWlMmbtE7MmX1w0+eXYIzXNg49y4xW5RI1Y8J+ouWxZS45TVudoMGFE
	 OPS+qP4raerPE9mswPUMCoZmw/9MHrmbiZ39i0J2ATeptaZH2CZ4M0UaN4Y46XNHzmuTF
	 HD5vVGDGU149nxMQtBN9jJFTSnsxN8eZ2lGoKyxlxDxAfZu8r0oWKEfSM64u1iIRzLQCW
	 52QMfZ2YjqXhsJHGWAvKzGpDxn4JD10shAZW/dnxLTFALpMvoOT7voysrbN9KLJAvo6Dz
	 ygrNIAmutTzIeHaDn36M/3EH9V68BoAUoEB+38iEhDmEmAnLOjuXZJv0hOecMfxkgbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381522;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=N/N9wYXM/Nb9RZhbnCYuyQFwBU/taEHSKKGjEdmplEs=;
	b=amfknxZsqBp0f1/NpYD4orqTUgYship6h2yS9sSFTnlF47upKAWrV5LuRARnqyoIPiMC
	 DgAB9d5XZxZ2vPCLUIpY4yY133mVuw81vQFZ2efxFSP+RSJrpDbeJi6trvA5iMskoX172
	 yUpZfSRzvEKBvNqrrcJD/03xgdF2C1vNpqR5qhIvX41+5Z2hd+RCSWMmKeyAkQDfvM2sH
	 cGANvPg3HNoL+2jLYlHCzomEHHLJl4O8QyAqyADTAexlES2FKsHWYZRH3UZWEmM7z8UgW
	 CbTufkzuqzJox6l2Kwdp7gAzp88EFum1Fvg2vISLs8WCN37awpw+GQ1dZBEWFA930yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="D/Y2HycM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E13F606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D/Y2HycM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3601F00936;
	Wed, 16 Dec 2026 00:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381522;
	bh=N/N9wYXM/Nb9RZhbnCYuyQFwBU/taEHSKKGjEdmplEs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=D/Y2HycMdRRAbNCXjvwucZqgpgxT1NRMvgxxUKPjqeFqRNtPrub7TpWExtpRLh+aY
	 /hxJaummXvDas87hDJ+iwsod7gFAJ7/t9ugdjoC+qzgZtLRRcxkDiUOePyP+7VDa7x
	 PNsQx7/03usX9c7K8hG3iFwb/QOwGFkyGqv3SekA=
Date: Tue, 15 Dec 2026 16:38:41 -0800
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
In-Reply-To: <20261209-mglru-fg-v9-12-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-12-9a20fce0c70d@tencent.com>
Subject: [merged mm-stable] mm-damon-convert-to-lru-refs-based-operations-for-mglru.patch removed from -mm tree
Message-Id: <20261216003842.3D3601F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon: convert to LRU refs based operations for MGLRU
has been removed from the -mm tree.  Its filename was
     mm-damon-convert-to-lru-refs-based-operations-for-mglru.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kairui Song <kasong@tencent.com>
Subject: mm/damon: convert to LRU refs based operations for MGLRU
Date: Wed, 09 Dec 2026 04:24:42 +0800

damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
corrupts the folio's refs count. That flag is now
bit 0 of the count (LRU_REFS_FLAGS).

Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
also clears PG_young.

Link: https://patch.msgid.link/20261209-mglru-fg-v9-12-9a20fce0c70d@tencent.com
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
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
Cc: Tianyi Chen <hi@tychen.cc>
Cc: Ridong Chen <ridong.chen@linux.dev>

 mm/damon/paddr.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/damon/paddr.c~mm-damon-convert-to-lru-refs-based-operations-for-mglru
+++ a/mm/damon/paddr.c
@@ -293,8 +293,8 @@ static unsigned long damon_pa_pageout(st
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		folio_clear_referenced(folio);
-		folio_test_clear_young(folio);
+		/* The region is cold, better drop the hotness info. */
+		folio_clear_lru_refs(folio);
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
 		if (folio_test_unevictable(folio))
_

Patches currently in -mm which might be from kasong@tencent.com are


