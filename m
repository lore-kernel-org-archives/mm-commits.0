Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883018;
	b=UuPK9YuvzOSUVV88RuBXnI+CPa29xgI66fPMyPPj2sPXov+5NoQ2MbXbBb4YgxcHBPTy
	 g4YpWlAVJglTa4RuD8eO9TJMI7YGNOJuj8yXhRBBeSbsE12TTN4Y+MeqH6fK7Uly/qr59
	 jtBmYqwM4eZnfqhTDstEoGQVb3kP16KZYYKRy+WaAM2WqGEEG311BKiGyYmO9fzEnGTnt
	 lio48qCdKSH05s/dbUd2s4iTycmes8JWH1pnvyfYbJ6QUoPZ3zUrw+lEiuOrBMZhPrZF6
	 mT0emh7e2Q0nCBrlzvJRtVQKl0hvBSFuOzDjcOXAa+vgoLYkSEMVtDox6URXl1N0Qtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883018;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=lWdTKOvB9+2sVVomLeS+R/xRCC3ILI4PcMVfOquV9is=;
	b=QAyDNNNryHFkidfZ3A4jhOf8bqDx1hCTzBVHsAFP0pSfQM5ESDek3UBGZqPX9uIdWQ5s
	 gWCRu+rI7G7slvi4Z9UhG8Fe7sCrM/ZV/N8xcQIICnjQBRw7BSAstoeGeIminsD24lW8q
	 UqtITW+ZQiYlIE57c06jIh9jcI0n0OY2EsZJ7yky/AEQYVa70UtLN4itDYTPxj6ckthqE
	 XxSJtymp/nHJChm2B3OTgcb1bEZ2QvgtLKDBD2Cs+R/OusnkvVbbGcytxLT+JjAbx2wpM
	 GByZuSNBOaFIy9apaxs8YeTZ8jE/ifHE7E+5D10RMKxuWo4aOvQzP7BqKKiIGhWjuxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Q1Om4R3U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF6E606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 06:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Q1Om4R3U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160211F0092B;
	Thu, 10 Dec 2026 06:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796883018;
	bh=lWdTKOvB9+2sVVomLeS+R/xRCC3ILI4PcMVfOquV9is=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Q1Om4R3Uy4FFnS0CA/pFyhjvpBi7kiql+e0C2eN/gtkfSTA0gCXMPlTaKAVQO71tl
	 14bInvjhuNlGli0Q65b34y6wkq/OgLrn/a+cKniBiuL6PaSf8SzEWHier3iDBrlQ0j
	 8s8oXAxzpFVHneXzbx+JimyQHoDoZdJWIOs0RT2w=
Date: Wed, 09 Dec 2026 22:10:17 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,muchun.song@linux.dev,
	david@kernel.org,wujianyue000@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210001916.129189-1-wujianyue000@gmail.com>
References: <20261210001916.129189-1-wujianyue000@gmail.com>
Subject: + mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix-2.patch added to mm-unstable branch
Message-Id: <20261210061018.160211F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix-2.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix-2.patch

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
From: Jianyue Wu <wujianyue000@gmail.com>
Subject: mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix
Date: Thu, 10 Dec 2026 08:19:14 +0800

make comments explain why-not-what, per Muchun

Link: https://patch.msgid.link/20261210001916.129189-1-wujianyue000@gmail.com
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/hugetlb.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix-2
+++ a/mm/hugetlb.c
@@ -4979,8 +4979,8 @@ void hugetlb_split(struct vm_area_struct
 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
 
 	/*
-	 * The reservation owner can unmap folios after vm_area_dup().
-	 * Copy the source VMA's flag while holding the file rmap lock.
+	 * The reservation owner can unmap a folio after vm_area_dup(),
+	 * leaving the new VMA without the flag that makes faults fail.
 	 */
 	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
@@ -5368,7 +5368,10 @@ unsigned long move_hugetlb_page_tables(s
 	/* Prevent race with file truncation */
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
-	/* Copy the source VMA's flag even if its PTEs are empty. */
+	/*
+	 * The reservation owner can unmap the source folio before the
+	 * move. Preserve SIGBUS on later faults in the destination VMA.
+	 */
 	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
 		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
_

Patches currently in -mm which might be from wujianyue000@gmail.com are

mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch
mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix-2.patch

