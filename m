Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942387;
	b=ceVvhG0rggxqgYF6G0MwQL77Yi0LDnniSiXKIxgWzXxuadOqWR4E/78N5ipbQNzI6WcQ
	 RtWeNheySEjNnKODUylLTjlfLfI+MD1Uk0Yogq1mx3aSsCH+jZDz4NKv3eQYaL9T7ZT+9
	 JA1oGbqSlK7tUU8s3bbJqd/+jC2cGk+5jhYIw3WOlY3clAT6LDiqt08IDLc9dLy/ahCqj
	 DyJh10/sveqHK6mt0+8jMJ5FGmNM+KeVzfGg/Ur94brmiuyh03c/m84kEvUl295nrlXt4
	 mQ+PKBD0MCJ1qw6ZkkETtAi1joXhZwGGjbMtBXdlc3DRIziSFb305h8uZ1v1N3Vq5/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942387;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gSPxFTou9NU71Rms7k0E7TqWg5HI59pOtYQetPcM0Uw=;
	b=QJrmCA/0HAf4GFn7VvWG9rqOM/OoD+TndRDTfhQXLmFCKcFaZDzaxTBkglgeFBjkZ89U
	 cGhQBaUZUk40SscrA9gTNFD0R4WykH29gQ52p40FOCvT7V+j3I5tBEaBgltrMA35oeq0e
	 H95WbGG98s56IPTzb6RcdZd49W5j3yKOMUGgtRRZKOqBC4FJfLkMEf0OJysFHnIfjIuVT
	 nMKX3un3RRprwMb7mPhdcOmW2NvZikYdEx3pwXI5fic56ptt45WxLiWUq7c54vGpfe3Hc
	 nijdZwymjP2AQ4tiXQM9GxpKBswDKlkNorit6COMoBWm1tgI15oE4PLLRVBgTWh6dpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HeZiJUPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E97606A33C;
	Thu, 10 Dec 2026 22:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HeZiJUPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97EA71F00936;
	Thu, 10 Dec 2026 22:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942387;
	bh=gSPxFTou9NU71Rms7k0E7TqWg5HI59pOtYQetPcM0Uw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HeZiJUPuqSpNVThr+jjt/muMsybpVlf+rzTHqoYDAS10MEWm5NkiUV7Wbd+maNj3l
	 /EXR/4BAxz87b7oNKMf6CK5CfpxvP1aotnP8zC1GFfLueZbmvqnJpm3vaqcU3dFYMz
	 TqbNeKsmNqPA4ybfA+lP4SpTKKv8hgGjzm/pHtpQ=
Date: Thu, 10 Dec 2026 14:39:47 -0800
To: mm-commits@vger.kernel.org,will@kernel.org,vivek.kasireddy@intel.com,
	vbabka@kernel.org,svens@linux.ibm.com,surenb@google.com,
	stable@vger.kernel.org,skhan@linuxfoundation.org,rppt@kernel.org,
	riel@surriel.com,rdunlap@infradead.org,peterz@infradead.org,
	peterx@redhat.com,osalvador@suse.de,osalvador@kernel.org,npiggin@gmail.com,
	nao.horiguchi@gmail.com,muchun.song@linux.dev,mhocko@suse.com,
	mgorman@suse.de,mason@kernel.org,luojiajun3@huawei.com,ljs@kernel.org,
	linmiaohe@huawei.com,liam@infradead.org,leitao@debian.org,kraxel@redhat.com,
	jgg@ziepe.ca,hughd@google.com,hca@linux.ibm.com,gourry@gourry.net,
	gor@linux.ibm.com,david@kernel.org,corbet@lwn.net,borntraeger@linux.ibm.com,
	baolin.wang@linux.alibaba.com,arnd@arndb.de,apw@canonical.com,
	aneesh.kumar@kernel.org,airlied@redhat.com,agordeev@linux.ibm.com,
	ackerleytng@google.com,4ncienth@gmail.com,josef@toxicpanda.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116-fixes_hugetlb-v2-5-4dd9e94ea9ac@kernel.org>
References: <20261116-fixes_hugetlb-v2-5-4dd9e94ea9ac@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks.patch removed from -mm tree
Message-Id: <20261210223947.97EA71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: keep surplus folios when the pool shrinks
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Josef Bacik <josef@toxicpanda.com>
Subject: mm/hugetlb: keep surplus folios when the pool shrinks
Date: Mon, 16 Nov 2026 19:29:26 +0100

Surplus folios are accounted per node. When shrinking the pool,
set_max_huge_pages() removes free folios through
remove_pool_hugetlb_folio() and accounts them as persistent folios.

It can select a node whose folios are all surplus and leave its surplus
count larger than its total count. Free surplus folios can back
reservations created by gather_surplus_pages().

For example, with nr_overcommit_hugepages = 8 on two nodes:

  (node columns show total/free/surplus)

                                      total free surp   node0   node1
  mmap() of one page, bound to node 0     1    1    1   1 1 1   0 0 0
  node1/nr_hugepages = 7                  8    8    1   1 1 1   7 7 0
  nr_hugepages = 6                        7    7    1   0 0 1   7 7 0
  munmap()                                7    7    1   0 0 1   7 7 0
  nr_hugepages = 0                        1    1    1   0 0 1   1 1 0

After shrinking to six persistent folios, node 0 has no folios but its
surplus count is still one. Releasing the reservation cannot clear that
count, and shrinking the pool to zero leaves one free page on node 1.

A later write to node0/nr_hugepages underflows the unsigned per-node
persistent count: 0 - 1, resulting in allocation of many folios.

Use persistent_huge_pages_node() to skip nodes with no persistent folios,
as adjust_pool_surplus() does. This also excludes temporary folios.

[david@kernel.org: cleanup code and description]
Link: https://patch.msgid.link/20261116-fixes_hugetlb-v2-5-4dd9e94ea9ac@kernel.org
Fixes: e4e574b767ba ("hugetlb: Try to grow hugetlb pool for MAP_SHARED mappings")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song <muchun.song@linux.dev>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
  Link: https://lore.kernel.org/20261116-fixes_hugetlb-v2-5-4dd9e94ea9ac@kernel.org
  Link: https://lore.kernel.org/179460643069.482102.17806419339613384754.b4-reply@b4
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Breno Leitao <leitao@debian.org>
Cc: Will Deacon <will@kernel.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Chris Mason <mason@kernel.org>
Cc: Daehyeon Ko <4ncienth@gmail.com>
Cc: luojiajun <luojiajun3@huawei.com>
Cc: Ackerley Tng <ackerleytng@google.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks
+++ a/mm/hugetlb.c
@@ -1996,17 +1996,25 @@ static struct folio *remove_pool_hugetlb
 
 	lockdep_assert_held(&hugetlb_lock);
 	for_each_node_mask_to_free(h, nr_nodes, node, nodes_allowed) {
+		if (list_empty(&h->hugepage_freelists[node]))
+			continue;
+
 		/*
 		 * If we're returning unused surplus pages, only examine
-		 * nodes with surplus pages.
+		 * nodes with surplus pages. If we're shrinking the pool, only
+		 * examine nodes with persistent folios.
 		 */
-		if ((!acct_surplus || h->surplus_huge_pages_node[node]) &&
-		    !list_empty(&h->hugepage_freelists[node])) {
-			folio = list_entry(h->hugepage_freelists[node].next,
-					  struct folio, lru);
-			remove_hugetlb_folio(h, folio, acct_surplus);
-			break;
+		if (acct_surplus) {
+			if (!h->surplus_huge_pages_node[node])
+				continue;
+		} else if (!persistent_huge_pages_node(h, node)) {
+			continue;
 		}
+
+		folio = list_first_entry(&h->hugepage_freelists[node],
+					 struct folio, lru);
+		remove_hugetlb_folio(h, folio, acct_surplus);
+		break;
 	}
 
 	return folio;
_

Patches currently in -mm which might be from josef@toxicpanda.com are


