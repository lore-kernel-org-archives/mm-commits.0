Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794945;
	b=WC1zLzuEkG2BQ/Dq3P3ZdgDBbyCMLAbhKpp/f7pCeT0cbu/mTMz8ZR4UJTJbBbQvgnwK
	 ybyqpZXsRnyjaKfQSkvsPo/0Vz2s6bY5hmTdu1mc+Olggs6OyiMO683+K97AFlQfUZvBC
	 umA5ddHC90rtOTOe86GFcqcG0BnqpwawlHfP1EGRfeorirQyVrivpthgMxXrcKsz6oZ3q
	 Gf3AxUQHKBW2/wLeIjunVVxpmxN4mMOYkBdlYhhp3mVAOtip1k58d8acAcTPvZEvRR8Sa
	 9M9Q6ye+HtjL3M4GwpRbIclwpXH08MuLrd9Wng08jN8zXhijFSpPr2JRVPP5ShQ21iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794945;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=f96SukIseO8jSQQKvp1nKwTTUvdKwey2AD/lad9xTv4=;
	b=qWty4woid2MPyv8F9OoxLir9lk8/EeweHO0u4nYPKHnQu86EFp1NAIVl07wQJiSp7gGf
	 FFXrwtLhMW4zbvxCUcbMJ4Ws01NeXdvcw7P7pWApZnFNMM4Sm8Pry4HNQYhYb/uNqz+BE
	 4Fz2pWAbIAJ1saY7O6wuJtbBn7W7L+gWmpumeWe0Qxr3htoA6mmMlIvYowt+c9C0Jdtf/
	 kPTpzxEzJrRsctAq1yeZF7CLeKrCdgvJtgyGgIB+E01Nc4HQG/i6uBpApDk0arb1bLLwh
	 pEvVCghPD4cdXFKc461ijMBcf4oA/BYPdr4tkATnl5h3ZJnPGzN5DIXLOylmEMX51CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zKq8NzFo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A5A606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zKq8NzFo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9231F0092B;
	Wed,  9 Dec 2026 05:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794944;
	bh=f96SukIseO8jSQQKvp1nKwTTUvdKwey2AD/lad9xTv4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zKq8NzFo21ssK1cHMsju8+zU+QrlQWLD7saytUNUOxitndWhdGyw4/A4kA4uDpoTS
	 cjlriQFxLPaNEYaOh0Do8rSuOgdJMn4p95B1iJNWZ3PHrjDRvx0nS2B7FvyVsBiYLk
	 X7aqeiOSal/4ScYZFE5YZfDR66HoxloXgcWqC+1s=
Date: Tue, 08 Dec 2026 21:42:24 -0800
To: mm-commits@vger.kernel.org,vishal.moola@gmail.com,osalvador@suse.de,
	muchun.song@linux.dev,gourry@gourry.net,david@kernel.org,lienze@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261021061901.376104-1-lienze@kylinos.cn>
References: <20261021061901.376104-1-lienze@kylinos.cn>
Subject: [merged mm-stable] mm-hugetlb-drop-unused-mm-parameter-from-unmap_ref_private.patch removed from -mm tree
Message-Id: <20261209054224.BB9231F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: drop unused mm parameter from unmap_ref_private()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-drop-unused-mm-parameter-from-unmap_ref_private.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Enze Li <lienze@kylinos.cn>
Subject: mm/hugetlb: drop unused mm parameter from unmap_ref_private()
Date: Wed, 21 Oct 2026 14:19:01 +0800

The mm parameter has never been used since the helper was introduced in
commit 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process
that called mmap(MAP_PRIVATE) on hugetlbfs will succeed").  Remove it and
drop it at the sole call site.

Link: https://patch.msgid.link/20261021061901.376104-1-lienze@kylinos.cn
Signed-off-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: Vishal Moola (Fractile) <vishal.moola@gmail.com>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/hugetlb.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-drop-unused-mm-parameter-from-unmap_ref_private
+++ a/mm/hugetlb.c
@@ -5555,8 +5555,8 @@ void unmap_hugepage_range(struct vm_area
  * from other VMAs and let the children be SIGKILLed if they are faulting the
  * same region.
  */
-static void unmap_ref_private(struct mm_struct *mm, struct vm_area_struct *vma,
-			      struct folio *folio, unsigned long address)
+static void unmap_ref_private(struct vm_area_struct *vma, struct folio *folio,
+			      unsigned long address)
 {
 	struct hstate *h = hstate_vma(vma);
 	struct vm_area_struct *iter_vma;
@@ -5732,7 +5732,7 @@ retry_avoidcopy:
 			hugetlb_vma_unlock_read(vma);
 			mutex_unlock(&hugetlb_fault_mutex_table[hash]);
 
-			unmap_ref_private(mm, vma, old_folio, vmf->address);
+			unmap_ref_private(vma, old_folio, vmf->address);
 
 			mutex_lock(&hugetlb_fault_mutex_table[hash]);
 			hugetlb_vma_lock_read(vma);
_

Patches currently in -mm which might be from lienze@kylinos.cn are

docs-mm-damon-design-replace-same-to-with-same-as.patch
selftests-damon-sysfs_memcg_path_leak-use-common-check_dependencies.patch
mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch

