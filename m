Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381615;
	b=MlzADsFuvZuxPLrjaEzlv+2of8T0r4HgB1fEY5QIgSXOGPrSsZOR9VGMRChPaYcc/h9f
	 ZiM/pCmHRGlJCeIpxCRhG0PnOXHBzYoTuJtLOcgmeyXa1LZW/xJfeEJFsJw8NJG+g3haO
	 qNFQzMdeuxTbaJRHJA6dU550BduyfbAMyFuoXhwC9N4MK7M35MIJIXxGT7NdbFg7zPCv3
	 BkwM34l7YO7IOTY8D5StU/MtKO3nhAdFMdBlkbWo5HsdrXQmh8kwbrPqAUQXbEm9yYy/g
	 UvNUdUSQ85VWmOG5lseGSPgX1A824WfUX+2OwHdzoCS9UyPsVE2466fBk7xcL9QW8vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381615;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=UYE2MFa/oQ7HnQJlZLMskJRG13ktvvp3RJn6elk6uYw=;
	b=VfrEZlmh/+6Cj8uSuBwMUBkr45HNInT+RC2nYaXC7OdNY6JWofQZBQYDwcgj6qkOW+sE
	 5qxRZsk9YJo6oFh8+8Yw6Jr8PsLG+dgHbKNYknff54i8xQRF1L0TZ+vDJVJqHirLw3Qn8
	 vv/Dixur2w/9brLzQQaDajC6DnL3c4OD7WZnFlIcVwiBJGNLWWxXo5BIV9bdof/VqU6/u
	 bRdUFkgnlgnGlTfbnUj8T82mbNcfEt0boT8ZCawUBzufMLy9gmNzsargnPCEzMRSVPA7z
	 KCBaxv+aRY/Gbk2hLYzWnlbxyoZNXMjS3pP2QMjqSvUjAr/6TRxJih3UB9anVWqcenw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TKsqyEyW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A74606A322
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TKsqyEyW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD401F00936;
	Wed, 16 Dec 2026 00:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381615;
	bh=UYE2MFa/oQ7HnQJlZLMskJRG13ktvvp3RJn6elk6uYw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TKsqyEyWGakTOlmC+bxjX9W2QbX/KXBvsj72NDHnpJFXCwYy9D7Ng5fGW36JZc4/O
	 6mXwF2njZ+VQOg8Z3yuHZhGWQHPZa6/8lMdOrt4Vx8tju4iC4YRf5s9FxLC3bTug9o
	 97pcolLfQKIdld6lejhqAjOQ/DwVliYL2lPQZa2Q=
Date: Tue, 15 Dec 2026 16:40:15 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,peterx@redhat.com,
	david@kernel.org,chris@chrisdown.name,azpijr@gmail.com,rppt@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213-fixes-uffd-move-v1-1-41bf8de56e45@kernel.org>
References: <20261213-fixes-uffd-move-v1-1-41bf8de56e45@kernel.org>
Subject: [merged mm-stable] userfaultfd-keep-clean-thps-clean-in-uffdio_move.patch removed from -mm tree
Message-Id: <20261216004015.9BD401F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: userfaultfd: keep clean THPs clean in UFFDIO_MOVE
has been removed from the -mm tree.  Its filename was
     userfaultfd-keep-clean-thps-clean-in-uffdio_move.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: userfaultfd: keep clean THPs clean in UFFDIO_MOVE
Date: Sun, 13 Dec 2026 11:39:48 +0200

Patch series "userfaultfd: UFFDIO_MOVE fixes".

These are fixes for two UFFDIO_MOVE bugs reported by sashiko.

The first patch stops marking moved THPs dirty, so a THP freed with
MADV_FREE stays lazyfree after the move.

The second makes UFFDIO_MOVE treat uffd-wp markers in empty PTEs as
holes, so moving a write-protected range with holes doesn't fail with
-EFAULT.

Both fall into the category of

- Doctor, it hurts when I do this
- Then don't do that

but since they fix something userspace could trigger and the fixes are
simple, I think it's worth taking them.


This patch (of 2):

Since commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for
both present and swap pte") UFFDIO_MOVE keeps the dirty bit of moved PTEs,
but move_pages_huge_pmd() still marks every moved THP dirty. It follows a
comment about mremap() that is not true: move_huge_pmd() keeps the PMD as
is.

A THP is clean after MADV_FREE. If it is moved before anybody writes to it,
the destination PMD becomes dirty and the THP is no longer lazyfree.

Reclaim then swaps the THP out or keeps it instead of discarding it, and
smaps shows it as Private_Dirty rather than LazyFree.

Keep the dirty bit of the source PMD, like move_present_ptes() does for
PTEs.

Link: https://lore.kernel.org/20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org
Link: https://patch.msgid.link/20261213-fixes-uffd-move-v1-1-41bf8de56e45@kernel.org
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-de372846-99e0-49f6-856e-afb1e25d81df
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
  Link: https://lore.kernel.org/ax-p5Wfgkc-1DqrG@chrisdown.name
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>

 mm/huge_memory.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/mm/huge_memory.c~userfaultfd-keep-clean-thps-clean-in-uffdio_move
+++ a/mm/huge_memory.c
@@ -2983,8 +2983,9 @@ int move_pages_huge_pmd(struct mm_struct
 		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
 
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
-		/* Follow mremap() behavior and treat the entry dirty after the move */
-		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
+		if (pmd_dirty(src_pmdval))
+			_dst_pmd = pmd_mkdirty(_dst_pmd);
+		_dst_pmd = pmd_mkwrite(_dst_pmd, dst_vma);
 		_dst_pmd = move_soft_dirty_pmd(_dst_pmd);
 	} else {
 		pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
_

Patches currently in -mm which might be from rppt@kernel.org are


