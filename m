Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795085;
	b=ROWLkNeJcPnzpkCuJI0pPBNqgFrHQlEWpojS7erSRD2lh61dauOuxR8jbGlIC26gdFly
	 UMPzjibniu2n8GivfP8GGUEWLZmQ/T+eiAZtp8fW4Mh/f8W02LFYQxoZIYzJF38gNWFqD
	 fdXfMaznW004zEo/bjqblQUpRXlU5aenWpnnAvlnFzNCM5GOb3H+pja/3ZtVb02j5cy5k
	 kiuv3CKKtIBzTrLcOrBTZ9NDQOoytmYyfxLpb0nCyM5BIkjO7ovxM8uD7kSlD3DsvENuT
	 dtn5HOiebCPFTO5HfMD1h4g1AQtThP6ArTtoePXxROcy8I9PWfDcXVqBC2omfLnhx1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795085;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/O/kXADO9l3eDN/9ux4TVTXOnZY2HtYITxJnRrN98U4=;
	b=OOiYuBnbs0nrV2+fptZ145B5MpT+vybOxNXJ81+ZCYGsJzx1ZHvXHd2qJHhq3etqvDs0
	 xd6f95kl6q0cUpcyRBo9qqVCfXS8K0lByCenMoGyVfed7RCgmKtcEFisguJeoT8Tb6lRq
	 qyrmid9RGMFmHiTb2eyXS+lcijhC+yg8+4rrCe6i8a4CZrjUxA9RJYIg9oDmEYWVcRBsu
	 4DhnGBkNo7e0dY61fXOhPihI4n6dYy6hwNVzonqwUN1Vlae1MXTMtOQ+1oEOM2tUoB8K9
	 uDW8dl3JI3hVHKKUEV0XIeWBeAdAY9DUfJWql/dAlwL1jSXolrGBZX5LxwQpj5hAZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OckgQBUi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48779606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OckgQBUi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 138701F0092B;
	Wed,  9 Dec 2026 05:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795085;
	bh=/O/kXADO9l3eDN/9ux4TVTXOnZY2HtYITxJnRrN98U4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OckgQBUirejIHxivGPvjJku1vDCo+0Yx5puSJBNEYrelYNWCj2t6OTbG4cqApeyuj
	 SgFmTkU6wdSpjrucYfItRxuEZUVQ6InKldx1O2HvcBVUDySfHcE9xYRSPxQ/qfgPc3
	 DdSFafxpcY383tRBSAB+80/u3Nf6hy1Gcpu/3HFs=
Date: Tue, 08 Dec 2026 21:44:44 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sarthak.sharma@arm.com,
	pfalcato@suse.de,osalvador@suse.de,muchun.song@linux.dev,ljs@kernel.org,
	liam@infradead.org,jannh@google.com,david@kernel.org,azpijr@gmail.com,
	akpm@linux-foundation.org,josef@toxicpanda.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105-b4-mremap-pre-split-v3-3-f8789de76849@toxicpanda.com>
References: <20261105-b4-mremap-pre-split-v3-3-f8789de76849@toxicpanda.com>
Subject: [merged mm-stable] mm-mremap-reaccount-on-unmap-failure-only-if-accounted.patch removed from -mm tree
Message-Id: <20261209054445.138701F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mremap: reaccount on unmap failure only if accounted
has been removed from the -mm tree.  Its filename was
     mm-mremap-reaccount-on-unmap-failure-only-if-accounted.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Josef Bacik <josef@toxicpanda.com>
Subject: mm/mremap: reaccount on unmap failure only if accounted
Date: Thu, 05 Nov 2026 14:02:05 +0000

When the unmap of the source range fails at the end of an mremap() move,
the length of the range is charged to vm_committed_as even if the VMA was
never accounted, for example a MAP_SHARED or MAP_NORESERVE mapping. 
Nothing ever uncharges these pages, so each such failure permanently
inflates the committed memory count.

This was reproduced with fault injection: each failure on a shmem mapping
left Committed_AS higher by the size of the moved range after everything
was unmapped.

Fix by charging the range again only when accountable_move is set.

Link: https://patch.msgid.link/20261105-b4-mremap-pre-split-v3-3-f8789de76849@toxicpanda.com
Fixes: b714ccb02a76 ("mm/mremap: complete refactor of move_vma()")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  https://lore.kernel.org/20261105185943.3d6f4b34fbdbba8599bc7360@linux-foundation.org
Cc: Liam R. Howlett <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Sarthak Sharma <sarthak.sharma@arm.com>

 mm/mremap.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/mremap.c~mm-mremap-reaccount-on-unmap-failure-only-if-accounted
+++ a/mm/mremap.c
@@ -1231,7 +1231,8 @@ static void unmap_source_vma(struct vma_
 	vrm->vmi_needs_invalidate = true;
 	if (err) {
 		/* OOM: unable to split vma, just get accounts right */
-		vm_acct_memory(len >> PAGE_SHIFT);
+		if (accountable_move)
+			vm_acct_memory(len >> PAGE_SHIFT);
 		return;
 	}
 
_

Patches currently in -mm which might be from josef@toxicpanda.com are

mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks.patch

