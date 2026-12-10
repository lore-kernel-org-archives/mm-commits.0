Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926546;
	b=JD+nYadIXvG3lZSDjg6GLxjt/trM9beCFUsogTmB0jBT+CJP6RSYaGqi/3g+al7foZ2t
	 hQP8XJ/aXpYY1i0oqMhGZtWTP/2rDGkiwZD6glUcUdHpPeBeEHqiDRSIupoWhjhs/hkQU
	 7SJYWAoCuLnAeFBXxuIGLiRO89nQL3tmeiWERagkOyUJoxadoyXDlhBDOkqLma/vKteYm
	 jAJGA84TkqUZX7Oi0a88DZRnsM2+91ii+b1Hd9UP+VQLcM49ibvguR3Hx041iJIhLqGTS
	 qQuo22zVipSDOn8tpQqfowdicgUsQYruxTj9pRC6gJwVPizPXpI1owtIAB9cit8qZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926546;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=vLu/md+G1+LESro6oVeAHZd//yaxDdTREGAg7L4N0g0=;
	b=qvfh5DdF/9+ml1kBM2SLYD822iiGVkuSq6A23kLKRwECfCVD0Z6nw7EJaN3um6jO0JP5
	 G4hC8VE2qZfLO9paXcKVOCJkwlhIiWj+Imb976YGD9mA8OJ3/7qDxKVQlp+KyLTv9SpTg
	 hh6IHw6c9ZVrNa51gTicXA32qc/tknADrX6R0gyUin1W3ZlbkWN8iE5DAnsBMDvItIaGO
	 t1b3ska05KkIn4LkAAW+dcW5HRdPbtGGvKAVoMn4lmtsYm7ymCaRScO2S8vn88eHuGItK
	 fWAcmj5kP7qq+MFyQCQkBDt8aKnvKAlbhEr/41EUXrp66hcs309nCawuo/xPLIiSuNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xVDJRjyg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03B9606A335
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 18:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xVDJRjyg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EA311F0092B;
	Thu, 10 Dec 2026 18:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796926546;
	bh=vLu/md+G1+LESro6oVeAHZd//yaxDdTREGAg7L4N0g0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xVDJRjygpP37J6aU0Csq55gpsMyJ1kYPmNGOsZj2mW+n2Logw9pfxllI/GuQf8CRh
	 gpahQvXES+8OnvYhw28sN3gV8+xlfHcxn/SwhblUi2jwMasvIutLW6Kq+204ZdZWi+
	 bnWx/T4zWfhc1qHdN2Woh0CC3BEZlgsGBMI/ShYE=
Date: Thu, 10 Dec 2026 10:15:45 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,muchun.song@linux.dev,
	david@kernel.org,wujianyue000@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210001916.129189-1-wujianyue000@gmail.com>
References: <20261210001916.129189-1-wujianyue000@gmail.com>
Subject: [folded-merged] mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix-2.patch removed from -mm tree
Message-Id: <20261210181546.1EA311F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix-2.patch

This patch was dropped because it was folded into mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch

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

