Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065589;
	b=QajD82fBkl4MVhkdXytarET3qQLyqV6zRLBuyPItMmdU6JkhG5bI07CibVqk8f8+bUHe
	 2ab+EIOHHSL6PnmzuHv983PIk9iuye70eivty//54BcMrWf4K/ju3LukY6SxIq2f9znLS
	 EhYFRucDmv8UjCpgXZq3yRsL0Ex431yjLf7i9+ZtUh2c/cFuThRsV+A8IEc72vJ4/SBHu
	 UkwAaCeFrNHudCuSnemMjh8yLM34Sqtgiz5xGBCdcjaInKv9PqL8kxhvdB0HeHeGi4b/M
	 UkQ/NsJVUTyNcvrCH1bgbE8a3Q0GZ4H92RcWAHj9bTyH5nmHC7F1C+n8BMHfORnYFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065589;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BRAWTSSM0yRf4YsZbyHMJSrHDeO0e8cPNz+DCKHXR2U=;
	b=rlzuWUymKQt3fF47jQBYbuTjpFCcufkAfAtSR9CEJ5A91INj3bDlqNKa12swgPhIcNUv
	 m+CBw+D4QLCRP275GjTy0/LWMtK680Cvwnh4KFzGqSC9Gn/8bvkRE4pTrUtsw4aSv/trz
	 q0tdtXr6zHArHzYyls8XS3NrJ+8LgqVnS3y9X5H2eXAiixsTr09uiQq4W0NAM9O7PCeTF
	 6l4w7LQLVeGStDsn6bQ15+qa5l0Jg5LixYEKgie3cUq6eIoMkeMo8MCwEamKI3eHEkvmk
	 nHc7Q9WRhgCuDVHC8GQ7O3mbvg+NYiXwL4WJCGr603sv4uMAJU18n42ov4tFNcp+FHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tk0Cq8K+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81023606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tk0Cq8K+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451711F01562;
	Sat, 12 Dec 2026 08:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065589;
	bh=BRAWTSSM0yRf4YsZbyHMJSrHDeO0e8cPNz+DCKHXR2U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=tk0Cq8K+yX0BmOfMKEvW1ZdZJuBPe4R+VuZC9jDthHPwTrS/BqnLdi5ud+CLFNEsD
	 ujzXMQjYQp5vQ89Fz/bs65lY6rAkvcrcsxdhQUF0leFRA0FguZgmGUeVctzxK+RERA
	 c5N3c0+FEGgmyf6Rfbb5CvFB9muPzlf9hzZWijic=
Date: Sat, 12 Dec 2026 00:53:08 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,peterx@redhat.com,
	david@kernel.org,azpijr@gmail.com,rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
Subject: [merged mm-stable] userfaultfd-mark-zero-pages-moved-by-uffdio_move-soft-dirty.patch removed from -mm tree
Message-Id: <20261212085309.451711F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: userfaultfd: mark zero pages moved by UFFDIO_MOVE soft-dirty
has been removed from the -mm tree.  Its filename was
     userfaultfd-mark-zero-pages-moved-by-uffdio_move-soft-dirty.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: userfaultfd: mark zero pages moved by UFFDIO_MOVE soft-dirty
Date: Thu, 03 Dec 2026 19:15:22 +0200

Commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for both
present and swap pte") made UFFDIO_MOVE set the soft-dirty bit on moved
PTEs, like mremap() does, so that soft-dirty trackers such as CRIU notice
the move.

It missed move_zeropage_pte(), so a zero page moved by UFFDIO_MOVE is not
marked soft-dirty.

Mark the moved zero page PTE soft-dirty as well.

Link: https://patch.msgid.link/20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org
Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-0c1c66e4-231d-4567-a40c-42243a875a5d
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>

 mm/userfaultfd.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/userfaultfd.c~userfaultfd-mark-zero-pages-moved-by-uffdio_move-soft-dirty
+++ a/mm/userfaultfd.c
@@ -1426,6 +1426,8 @@ static int move_zeropage_pte(struct mm_s
 
 	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
 					 dst_vma->vm_page_prot));
+	if (pgtable_supports_soft_dirty())
+		zero_pte = pte_mksoft_dirty(zero_pte);
 
 	/* Re-arm RWP on the moved PTE if dst_vma is RWP-registered. */
 	if (userfaultfd_rwp(dst_vma)) {
_

Patches currently in -mm which might be from rppt@kernel.org are


