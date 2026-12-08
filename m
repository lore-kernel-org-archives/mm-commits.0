Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757770;
	b=txI1KTMTSHBdEgyppht0ng504SqMJ1haDbn1+tia6cuF8FA4yNJB2F1HHceLl1XG5CfE
	 Er/KtWQgspR6PSBkVWOqzkawufAxTzfSliyFQ71mpKO0SjdHE6Eb7MG9v48qudQlHfKYP
	 P6lbsBUkx9MewRpZe5YjBKtRRl+GKCwyPNTjp33mH5d9gN+XF+jw79OP/YdzdQTVANBjy
	 qxxZtKQZtZA3shTsgOyyqNuSGsp803yAR23u0ArBnFgJiAqQwd8UoU6jUHrCGnLdsGiFn
	 EmQ50oeJxgMJP+gGyUvw1561mqcVUomSOSe1NNabA021+h0NL0FHSKXypgBrCIwCoSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757770;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=l3b7qFEha3A4w6GI74M5cQImCzEIM+tpogG+/xApx6Y=;
	b=MGDrF+rv1eiOTwJph3ZCG46Shcg0ra+ae/xG0mjYEaEqInSS+QmxrTBlRcHoOqeikG7L
	 hYgUruC5WiXivl0ivpyVJaUhiOzvhGNmUlT1ds8h1vlaoFU79UuJV6RelelOTAW4435BE
	 RZVSc+ShdPd5pazH47iWOBfMn6swhsZqfBlKdflPHHMfImBgsbMudVILEJLoel+ykzJIj
	 qNAWiPDhWFnktNoIvzSJ+mGECXx3hZ5+0JPRHLYow0AfdfQaVjdX+FXZHuC/i9bIktSC8
	 3Mtg0p670nRcYe2OsvHnhgtsXbMTR6LiS6hl2aDN9jhlu+XkLuKLtFpOYDPXOHUgUHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZiElhEwp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5991606A31D;
	Tue,  8 Dec 2026 19:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZiElhEwp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 189D31F0092B;
	Tue,  8 Dec 2026 19:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796757770;
	bh=l3b7qFEha3A4w6GI74M5cQImCzEIM+tpogG+/xApx6Y=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZiElhEwphKVJvvw4beV2GpvpnpRWf1kgtanEgqiogrTH03nPuggm5zcCkjavGmEor
	 u3NU24vAUJM+BpYr2BuNhmx0g/yc+0PlUxo1en6sDdEN7yak5UP81cxhHI3rHOGdau
	 z4f9ObDNUGBTAGZs6GiQrCYqkRckEXIooMhIY3uo=
Date: Tue, 08 Dec 2026 11:22:49 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,osalvador@suse.de,
	muchun.song@linux.dev,david@kernel.org,limy83@chinatelecom.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208113446.10842-1-simplemessager@163.com>
References: <20261208113446.10842-1-simplemessager@163.com>
Subject: + mm-hugetlb-restore-enomem-on-uffdio_copy-allocation-failure.patch added to mm-unstable branch
Message-Id: <20261208192250.189D31F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: restore -ENOMEM on UFFDIO_COPY allocation failure
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-restore-enomem-on-uffdio_copy-allocation-failure.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-restore-enomem-on-uffdio_copy-allocation-failure.patch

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
@@ -6657,11 +6657,6 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_
 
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

mm-hugetlb-restore-enomem-on-uffdio_copy-allocation-failure.patch

