Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381570;
	b=1rwP1t9SnfGAc0ajwcoLYcUeGWhJr3VTU+UmBgpjVN0GEucnIf0br1NBmSE/5nfrx5WB
	 ZKmrgKOL+nZ1beWqUm1LRlcUoYxyHD+70fKFsCyumiaTdKOKB2136kCAXw/nR2kvoVNXM
	 zNV97oepqwbX77/0JHx4zYOkbkzgHk625vNXCSNN6FeiPhO5mTj6oZYxdM3Gy5NxJ60SX
	 r9VIOq906QPywdBk6aCGltCu9/Fo7YQzSY1kUNr/+/pe26nNNxhkqz3+WhMnTYj5a2XEC
	 fspoFfW4lt5+9I5zaF1lxpszDDiwM1SskhemZRZtjEaGSBarRIlgGdN4fG8WxoClfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381570;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Mz+QR3iUqMZKg6jmMF+1m/g0f81FNzHIMjv5i+NvoSA=;
	b=R1p6mAlV9mEZXHnySeAm23SPczfKOP9BZI7sxZjvfAJTVazpONl5floaLmvbtJA4vZHl
	 6lchn53zFVed3VK76P55Q1sVuqPO4IXahn+/6vr4CSU07SZuG9BUtKq7rwLoqiwFQFsil
	 xTkRIJqEvIVnmTOUgytiwNU3VhnhpJVOSfQPkzh8ny4zhnEnV/VDNMYtyNUAnN00BXeiq
	 aJr2HjMxDziFb3HVSfXbMPKTbhnkWoTfoVxwMDL8D472T2xQTILbm5HLgyFDkAndOeCXf
	 6kyK8+OC4gNDo3Sr6HRPon+iOWDr74el7bKHPSLqkGHlcLCJHyJwqOCAPRsQaD33KuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mbZDvuTB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85416606A31D;
	Wed, 16 Dec 2026 00:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mbZDvuTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD601F00936;
	Wed, 16 Dec 2026 00:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381570;
	bh=Mz+QR3iUqMZKg6jmMF+1m/g0f81FNzHIMjv5i+NvoSA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mbZDvuTBNZNLlilyPS87HeQv91dKlEkBQO3yAAyD5dibibSw3+PspkmtC0KFgh5A4
	 U+To3HJU4bHGXF7KExY5eQbqC66v1dXDtCl8XTgeW/MnZwPmKf7OHeoq23f0nfcr6F
	 AD+esiFVItn64EClQ8fRDjhbOyXWv8/ZwUKtqMzs=
Date: Tue, 15 Dec 2026 16:39:29 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,osalvador@suse.de,
	muchun.song@linux.dev,david@kernel.org,limy83@chinatelecom.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208113446.10842-1-simplemessager@163.com>
References: <20261208113446.10842-1-simplemessager@163.com>
Subject: [merged mm-stable] mm-hugetlb-restore-enomem-on-uffdio_copy-allocation-failure.patch removed from -mm tree
Message-Id: <20261216003930.4FD601F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: restore -ENOMEM on UFFDIO_COPY allocation failure
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-restore-enomem-on-uffdio_copy-allocation-failure.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mingyu Li <limy83@chinatelecom.cn>
Subject: mm/hugetlb: restore -ENOMEM on UFFDIO_COPY allocation failure
Date: Tue, 08 Dec 2026 19:34:19 +0800

Commit 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on less
hugetlb memory") accidentally included a diagnostic hunk in
hugetlb_mfill_atomic_pte().  The hunk uses hugetlb_walk() to classify an
alloc_hugetlb_folio() failure as -EEXIST when it returns a non-NULL PTE
pointer.

mfill_atomic_hugetlb() calls huge_pte_alloc() before invoking
hugetlb_mfill_atomic_pte(), so the destination PMD slot already exists. 
On x86 and arm64, huge_pte_offset() returns a pointer for an empty PMD
slot as well.  Consequently, the diagnostic hunk reports -EEXIST for folio
allocation failures while the destination PTE remains empty, instead of
returning the allocation failure as -ENOMEM.  Userspace userfaultfd
handlers can then misinterpret an out-of-memory condition as an already
populated page.

Remove the accidentally merged hunk so that allocation failures return
-ENOMEM again.  Keep the uffd-stress hugepage reservation change intact;
it is the actual test-side fix for the racy allocations.

Reproduced on arm64 under QEMU with an empty hugepage pool: UFFDIO_COPY
returned -EEXIST with the destination PTE not present before this change,
and -ENOMEM with the PTE still empty after it.  uffd-stress
hugetlb-private 128 32 passes before and after the change.

The analysis, reproducer, patch, and testing in this commit were assisted
by an AI coding assistant.

Link: https://patch.msgid.link/20261208113446.10842-1-simplemessager@163.com
Fixes: 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on less hugetlb memory")
Signed-off-by: Mingyu Li <limy83@chinatelecom.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-7c419b15-b76f-4716-a7e2-14621e77e469
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |    5 -----
 1 file changed, 5 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-restore-enomem-on-uffdio_copy-allocation-failure
+++ a/mm/hugetlb.c
@@ -6654,11 +6654,6 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_
 
 		folio = alloc_hugetlb_folio(dst_vma, dst_addr, false);
 		if (IS_ERR(folio)) {
-			pte_t *actual_pte = hugetlb_walk(dst_vma, dst_addr, PMD_SIZE);
-			if (actual_pte) {
-				ret = -EEXIST;
-				goto out;
-			}
 			ret = -ENOMEM;
 			goto out;
 		}
_

Patches currently in -mm which might be from limy83@chinatelecom.cn are


