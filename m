Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794950;
	b=kSiFBjZahnxwmgyrV3No6yOlRYq9KzzRLsn940LYN0zn0kbayTZ+1HfSe1gh6mD+P+T5
	 k0IYtXZTgAoF3GFLKGkAugmyRIcKKKLCvWwDVTE9yNn7a0FFGBz3QTPoBan21MU8gUaLa
	 pQFEpJhYpdSXdk+3gyDzDt9QVyPePoipuhZ1IoL/eBfR6QtC0vBOh7wahFZd1W3TWAUcE
	 DLv5SvOL9DJnd7hiVNNfdIN4yuJlTdj5cllY3I/Fa1dAXTiHbhiag5XgMCUkB9Qr4TTYg
	 jZsr0cWWaRUZd1ZZmskvKKOLHLsBwlJgfwiBxWyHBWZtR66l/iqonX7IUSD2g8gJHpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794950;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/TeB3wS1Vs4lD2KI7+2wKA0sf75EY7a80IDCHKzLuzo=;
	b=aiW5RzG2fjqgxYblFCSee6KvZp2sCs4gJ3D0Geba9LlhIIP70Hx/S22BVwDq1rzvAp+L
	 nzd7zVe7/7D9dZK7O6yuBXbRTH2EPzrue8s8F36oafzDmWgMzt8KgK10pbO/C+RMibfwA
	 djCxlndnAhF0B/EuLRchqXBDsM7yBpEyrubB69G2kphHFGAC2G3OMsnzQ4C1JG79xcmrl
	 lRwX0vcZRynu7TTIgrUNsr1KjPs8xylLSM1UbckIzCZrgeoEumMR3TxLDMhA4LGKCmlO4
	 g6ZoC0mKrQRO95Gb0grAOKo34/5BFH8dDMtkOEdPws/yZ/3dmJxW6I9G8EWky0MXtog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BGJp9FBt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251FE606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BGJp9FBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E0F1F0092B;
	Wed,  9 Dec 2026 05:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794950;
	bh=/TeB3wS1Vs4lD2KI7+2wKA0sf75EY7a80IDCHKzLuzo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BGJp9FBthnBRO7MkrMP0oreqjirrpz9PHlEuRzE/OaSmOFqcWhR0dR2EjIhC8eOuw
	 RBfnG+A/zwJEGBgwhJpG+h/sVuxDhncgo7EPEbOS0jFDi6G8Gi42reFMRsUos/KNW5
	 5vpT8UqG0FaAVMf6SgNgH0O2wtv2CsGmoODqkmE4=
Date: Tue, 08 Dec 2026 21:42:29 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	harry@kernel.org,hannes@cmpxchg.org,tz2294@columbia.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261014-memcg-unused-page-helpers-v1-2-240b37c53831@columbia.edu>
References: <20261014-memcg-unused-page-helpers-v1-2-240b37c53831@columbia.edu>
Subject: [merged mm-stable] mm-memcontrol-remove-page_memcg_check.patch removed from -mm tree
Message-Id: <20261209054229.E2E0F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: memcontrol: remove page_memcg_check()
has been removed from the -mm tree.  Its filename was
     mm-memcontrol-remove-page_memcg_check.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Tal Zussman <tz2294@columbia.edu>
Subject: mm: memcontrol: remove page_memcg_check()
Date: Wed, 14 Oct 2026 13:08:21 -0400

The last caller was removed in commit 90f095b816e2 ("mm/page_owner: use
memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()").
Remove it.

Link: https://patch.msgid.link/20261014-memcg-unused-page-helpers-v1-2-240b37c53831@columbia.edu
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: SJ Park <sj@kernel.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>

 include/linux/memcontrol.h |   12 ------------
 1 file changed, 12 deletions(-)

--- a/include/linux/memcontrol.h~mm-memcontrol-remove-page_memcg_check
+++ a/include/linux/memcontrol.h
@@ -506,13 +506,6 @@ static inline struct mem_cgroup *folio_m
 	return obj_cgroup_memcg(objcg);
 }
 
-static inline struct mem_cgroup *page_memcg_check(const struct page *page)
-{
-	if (PageTail(page))
-		return NULL;
-	return folio_memcg_check((const struct folio *)page);
-}
-
 static inline struct mem_cgroup *get_mem_cgroup_from_objcg(const struct obj_cgroup *objcg)
 {
 	struct mem_cgroup *memcg;
@@ -1095,11 +1088,6 @@ static inline struct mem_cgroup *folio_m
 {
 	return NULL;
 }
-
-static inline struct mem_cgroup *page_memcg_check(const struct page *page)
-{
-	return NULL;
-}
 
 static inline struct mem_cgroup *get_mem_cgroup_from_objcg(const struct obj_cgroup *objcg)
 {
_

Patches currently in -mm which might be from tz2294@columbia.edu are

userfaultfd-use-anonymous-memory-for-uffdio_zeropage-on-private-file-mappings.patch
userfaultfd-refuse-uffdio_move-into-a-non-present-huge-destination-pmd.patch
fs-proc-task_mmu-downgrade-writable-migration-entries-in-pagemap_scan-write-protect.patch
fs-proc-task_mmu-write-protect-device-private-thps-in-pagemap_scan.patch
mm-huge_memory-build-the-moved-huge-zero-pmd-from-the-destination-vma.patch
mm-mremap-resolve-uffd-state-when-the-context-is-dropped-not-during-the-move.patch
mm-userfaultfd-check-the-hugetlb-alignment-of-every-vma-in-the-pre-scan.patch

