Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381598;
	b=hhGjYkYG2u+RdyjJWEnpurylIvcfNHnHdfvvjDNRs2nnYzQWOHWmLMwBSPjxvBWr4Jwo
	 T0/zJfgnvay6zdiAnCZmzBJdLMN3LgXCdGpG/oYzHafAIuLlH8XVkw4Hrkkjph64S/qn+
	 CJPTESx8UkT1QUxuvyPWKCADO6k4Dc3cPwM6NlBXuoogu7173r6jmaNIcYbQkiBvi9d5u
	 bikzM4FLzVbjahrim77bRk/94lfew1nHayNc3j7A0D2bzc+aCb/IDjSlTDNVgj8r9JnOp
	 1xN+1h1MKavsMFulDulON5aiZkecCmMf5EZXHTY8Bl6OPEapA3UU05QFhq8FRiNDrlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381598;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gF1vH1OVrV90G0/SsnVqbu3+MAQwURnIrz2j7rla4CE=;
	b=BmRrPDdEqniSLbvKwAA2rLIJPtW0eBhBzS5uliJTp1GKmNHWnbCzFaWpU/nRqA8FMeyY
	 BwYR2NLIAmie6GOO5XtsyVs1lQtOH29aAORAxWjbs3dKJMN1niup/ZcS6QmtjXip6aY74
	 4L5MxEVMAUsV4GBHOA+putiRQd90V19qwfab6jqpkkwE/CMoOZDju6v1v3xtN0mqdZCr1
	 2crk8AW+r/mO5zACBwaPQpM9pKVxvPFUA74KNfwkFxZmlgW0QvKKgfkatE5W6XjLU4nnG
	 UJnJOK4m7yfgnLuTwpIbu1p5GsI2CAoj0xkC7TZaOW3y1YxKNNoY5pKCFqCAkdbHGxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=swgK94gc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7788E606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=swgK94gc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D111F00936;
	Wed, 16 Dec 2026 00:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381598;
	bh=gF1vH1OVrV90G0/SsnVqbu3+MAQwURnIrz2j7rla4CE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=swgK94gcbfNn06YeBXbnOkoZOdfyJ6lh0968TpzINvKJtPz3G+p266krQCPQCdZJT
	 t2LgsgvlSfQWnUjatQzrJ9K2UNSqDl5FMnESiC4M7Jpk4M1GLS1Xy6W0Nf7ZbSB0Ly
	 eJWPYVTk56RNbCmh4g9UKoxJzpSvXiRumoOh4QTM=
Date: Tue, 15 Dec 2026 16:39:57 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-4-songmuchun@bytedance.com>
References: <20261211094320.1731184-4-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch removed from -mm tree
Message-Id: <20261216003958.40D111F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
Date: Fri, 11 Dec 2026 17:43:16 +0800

The write lock helpers operate on vmemmap_remap_rwsem, but their names
still carry a hugetlb-specific prefix.  Rename them to match the semaphore
and the vmemmap_remap lock guard.

No functional change.

Link: https://patch.msgid.link/20261211094320.1731184-4-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>

 mm/hugetlb_vmemmap.h |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/mm/hugetlb_vmemmap.h~mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers
+++ a/mm/hugetlb_vmemmap.h
@@ -22,12 +22,12 @@ void hugetlb_vmemmap_optimize_folio(stru
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list);
 void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order);
 
-static inline void hugetlb_vmemmap_write_lock(void)
+static inline void vmemmap_remap_write_lock(void)
 {
 	down_write(&vmemmap_remap_rwsem);
 }
 
-static inline void hugetlb_vmemmap_write_unlock(void)
+static inline void vmemmap_remap_write_unlock(void)
 {
 	up_write(&vmemmap_remap_rwsem);
 }
@@ -53,11 +53,11 @@ static inline void hugetlb_vmemmap_optim
 {
 }
 
-static inline void hugetlb_vmemmap_write_lock(void)
+static inline void vmemmap_remap_write_lock(void)
 {
 }
 
-static inline void hugetlb_vmemmap_write_unlock(void)
+static inline void vmemmap_remap_write_unlock(void)
 {
 }
 
@@ -67,7 +67,7 @@ static inline void hugetlb_vmemmap_optim
 #endif /* CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP */
 
 DEFINE_LOCK_GUARD_0(vmemmap_remap,
-		    hugetlb_vmemmap_write_lock(), hugetlb_vmemmap_write_unlock())
+		    vmemmap_remap_write_lock(), vmemmap_remap_write_unlock())
 
 static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 {
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

