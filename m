Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794928;
	b=0nqn1nVp1HhC2y1QBQ13eO72ZEZbSE3IHKPzz9BjCZutrWAQXJfDZlQI9o9pG+kQ8EMZ
	 fC+6fMN5t+1v/Fzs3I8GF5srhszm3oNMkw6TSym639Y/9M7JLUY4B1aL3iICS+AvFf3zU
	 Lf5aWlA+kBDNsIsb0AYyW9053ea+4njAG8DCwImUFlLG0jqb4zEtZse7XFnjSdWwlaRzO
	 jm/8qxrm6u9FsqwhxOuM9um5oSyZuf4MsT9U0NAOkcoozqh6rE5CtwPYHAONg8p/Ysi//
	 MPVt28y27qYeXMBJ6rvdIPMtRwX9dncRn9NM34Zk9fPN1H5hiz98pexuHz0DfOsiz9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794928;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=YmkepPl8ywO0snMZ5MpLiDaknaZKbms94ysuNongUGM=;
	b=zrBPtnmb7KJMckun3sl7JZmItSvlcnvouUiiYMxt7Rv6Ah4KnVBzlGC/V2lCdIepZGQc
	 b1Xmn4636ZlMbHRYzy3WE1JptlhP+k1ggN+hyvxIU8C9vepfwoH1fl3OPho4oq/hm7KBo
	 GUE73efbYLAtctR7ivDz+ApUM83R+VFe9hUNDALTq1JzBS9QkQAYDJkMz0VWnBGlcPZg7
	 umUSThzhrzIfcG/sDI3p6/3lNzjKK/SbpUqLFruzW5j30rUOjSwFqjTcUqc+cEBUh+tlt
	 0bMHV6I8Bb9bH/oW9Z6DaDoMhOUSv+ajVTKQVLCmLmxIcwF/8OaAvJXea0m9Bc06SNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mxfWfj1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4A7606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mxfWfj1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E26911F00936;
	Wed,  9 Dec 2026 05:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794928;
	bh=YmkepPl8ywO0snMZ5MpLiDaknaZKbms94ysuNongUGM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mxfWfj1iiI3PeX67sIydlW+OGeIcPV/2yk26KVUoLJBMPwJ2ch6hmCX5HYwfbXLSA
	 JOEfOiVMA5FrzV/eNBYrTUpOpisf+3v1GnbBlJphjAORNP97zzQpVXx1vZgcC6g3SH
	 Y63MVcE8kzNIlKB5cUTRbNHveBzl9VhhmoBlLZmI=
Date: Tue, 08 Dec 2026 21:42:07 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	sshegde@linux.ibm.com,skhan@linuxfoundation.org,rppt@kernel.org,
	ritesh.list@gmail.com,rdunlap@infradead.org,qi.zheng@linux.dev,
	pavrampu@linux.ibm.com,osalvador@suse.de,npiggin@gmail.com,
	mpe@ellerman.id.au,mhocko@suse.com,maddy@linux.ibm.com,ljs@kernel.org,
	liam@infradead.org,lance.yang@linux.dev,david@kernel.org,corbet@lwn.net,
	chleroy@kernel.org,muchun.song@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261019090830.1917657-5-songmuchun@bytedance.com>
References: <20261019090830.1917657-5-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-remove-hugetlb_vmemmap_optimize_bootmem_folios.patch removed from -mm tree
Message-Id: <20261209054207.E26911F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: remove hugetlb_vmemmap_optimize_bootmem_folios()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-remove-hugetlb_vmemmap_optimize_bootmem_folios.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm/hugetlb_vmemmap: remove hugetlb_vmemmap_optimize_bootmem_folios()
Date: Mon, 19 Oct 2026 17:08:30 +0800

With vmemmap_wrprotect_hvo() removed, the bootmem wrapper no longer
performs any bootmem-specific work.

Call hugetlb_vmemmap_optimize_folios() directly for bootmem folios and
remove the redundant wrapper.

Link: https://patch.msgid.link/20261019090830.1917657-5-songmuchun@bytedance.com
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Qi Zheng <qi.zheng@linux.dev>

 mm/hugetlb.c         |    2 +-
 mm/hugetlb_vmemmap.c |   29 ++++-------------------------
 mm/hugetlb_vmemmap.h |    6 ------
 3 files changed, 5 insertions(+), 32 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb_vmemmap-remove-hugetlb_vmemmap_optimize_bootmem_folios
+++ a/mm/hugetlb.c
@@ -3315,7 +3315,7 @@ static void __init prep_and_add_bootmem_
 	struct folio *folio, *tmp_f;
 
 	/* Send list for bulk vmemmap optimization processing */
-	hugetlb_vmemmap_optimize_bootmem_folios(h, folio_list);
+	hugetlb_vmemmap_optimize_folios(h, folio_list);
 
 	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
 		if (!folio_test_hugetlb_vmemmap_optimized(folio)) {
--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-remove-hugetlb_vmemmap_optimize_bootmem_folios
+++ a/mm/hugetlb_vmemmap.c
@@ -590,19 +590,16 @@ static int hugetlb_vmemmap_split_folio(c
 	return vmemmap_remap_split(vmemmap_start, vmemmap_end);
 }
 
-static void __hugetlb_vmemmap_optimize_folios(struct hstate *h,
-					      struct list_head *folio_list,
-					      bool boot)
+void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
 {
 	struct folio *folio;
-	int nr_to_optimize;
+	unsigned long nr_to_optimize = 0;
 	LIST_HEAD(vmemmap_pages);
 	unsigned long flags = VMEMMAP_REMAP_NO_TLB_FLUSH;
 
 	if (list_empty(folio_list))
 		return;
 
-	nr_to_optimize = 0;
 	list_for_each_entry(folio, folio_list, lru) {
 		int ret;
 
@@ -610,7 +607,7 @@ static void __hugetlb_vmemmap_optimize_f
 		 * Bootmem gigantic folios may already be marked optimized when
 		 * their vmemmap layout was prepared earlier, so skip them here.
 		 */
-		if (boot && folio_test_hugetlb_vmemmap_optimized(folio))
+		if (folio_test_hugetlb_vmemmap_optimized(folio))
 			continue;
 
 		nr_to_optimize++;
@@ -628,14 +625,7 @@ static void __hugetlb_vmemmap_optimize_f
 	}
 
 	if (!nr_to_optimize)
-		/*
-		 * All pre-HVO folios, nothing left to do. It's ok if
-		 * there is a mix of pre-HVO and not yet HVO-ed folios
-		 * here, as __hugetlb_vmemmap_optimize_folio() will
-		 * skip any folios that already have the optimized flag
-		 * set, see vmemmap_should_optimize_folio().
-		 */
-		goto out;
+		return;
 
 	flush_tlb_all();
 
@@ -660,21 +650,10 @@ static void __hugetlb_vmemmap_optimize_f
 		}
 	}
 
-out:
 	flush_tlb_all();
 	free_vmemmap_page_list(&vmemmap_pages);
 }
 
-void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
-{
-	__hugetlb_vmemmap_optimize_folios(h, folio_list, false);
-}
-
-void hugetlb_vmemmap_optimize_bootmem_folios(struct hstate *h, struct list_head *folio_list)
-{
-	__hugetlb_vmemmap_optimize_folios(h, folio_list, true);
-}
-
 void __init hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order)
 {
 	if (!READ_ONCE(vmemmap_optimize_enabled))
--- a/mm/hugetlb_vmemmap.h~mm-hugetlb_vmemmap-remove-hugetlb_vmemmap_optimize_bootmem_folios
+++ a/mm/hugetlb_vmemmap.h
@@ -24,7 +24,6 @@ long hugetlb_vmemmap_restore_folios(cons
 					struct list_head *non_hvo_folios);
 void hugetlb_vmemmap_optimize_folio(const struct hstate *h, struct folio *folio);
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list);
-void hugetlb_vmemmap_optimize_bootmem_folios(struct hstate *h, struct list_head *folio_list);
 void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order);
 
 static inline unsigned int hugetlb_vmemmap_size(const struct hstate *h)
@@ -66,11 +65,6 @@ static inline void hugetlb_vmemmap_optim
 {
 }
 
-static inline void hugetlb_vmemmap_optimize_bootmem_folios(struct hstate *h,
-						struct list_head *folio_list)
-{
-}
-
 static inline unsigned int hugetlb_vmemmap_optimizable_size(const struct hstate *h)
 {
 	return 0;
_

Patches currently in -mm which might be from muchun.song@linux.dev are


