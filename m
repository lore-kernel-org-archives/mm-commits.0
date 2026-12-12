Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065590;
	b=NaJJ7icHNfzJ3pTQYbosAsiGzXdDZSj1CmEhfitAqI8HTE5OuuRuVfRq0NnTnXfycKcs
	 wnS3e0PM/hb5Br0c8ozL+aFf+aR5SudOVJgfs1e0OIu9Ug4W7dOc50BgFUJL9ABo12XUE
	 1VKN4HKzOWqMrKkka9P6iyqM/SM2qQGtMjnp8eF4d845JmVLeR4MHY9WPCyUutOwv1D5U
	 OWjeneAvtUT3AlPSkXm+u1kCsyDHhb5ERgwTcNRbwZDKYBdHRjFpHkXzC5WwKSbmhBRaD
	 JIvQSRa6IksVBo0a89Oy7y0fbw74B4+GgrqlIty3LWw2llSZw7ly1HYsP3HRYTxAZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065590;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=G8+0KBlAU45TdzJZoMmOsui/4ApA9zVZU+FMxmt7gD4=;
	b=wtn0eHjfrpEjt+LtgHwBN85aFF77R+x3CrOLPYmnmlMdwTRiOiDNbiKhFJ4V7vJPjmk9
	 3GnrP1pQURPFwz9yvlg+Tmy4cOzHboKV4mJn1A6lldAAKhcBY2KxFAeseeof4Ncnu/TkZ
	 V6pTCyqlSwIYZBwVS6eXPEupxk3d+CcQs6gBPMtE2MSZIgVmNp6i+uuFs+SD9t8pXhRF5
	 /fqA80mHmhvliDzf9i3Flos5ZeVCw7Ur9Vy3O43gaokgmwTRvBQEFSdvKu86GHsccsx0s
	 un47BYpBo+YQhWsl09WKY6kePC3TzPvh6e3AniC0ZraUdlmRXXcJfON1tTbdZY4tHdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i9rda+bo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A92606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i9rda+bo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A51A1F01562;
	Sat, 12 Dec 2026 08:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065590;
	bh=G8+0KBlAU45TdzJZoMmOsui/4ApA9zVZU+FMxmt7gD4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=i9rda+boGD2TtLwSLgIGtYYtA8eqb9txFm2UFa2S4R+qAiiXdCFN8ibRrEgjQjRd/
	 eT9wCMAdVzBDHptoquKZwiKMaQRca35MjVKpQjVOLV26kTGuM3tBT/CbrFtRduRnBV
	 cxrjJAdo4xeI1+aTZmrtgS/StkZZgg+ZpfQMLIc0=
Date: Sat, 12 Dec 2026 00:53:10 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,peterx@redhat.com,
	david@kernel.org,azpijr@gmail.com,rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
Subject: [merged mm-stable] userfaultfd-mark-thps-moved-by-uffdio_move-soft-dirty.patch removed from -mm tree
Message-Id: <20261212085310.8A51A1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: userfaultfd: mark THPs moved by UFFDIO_MOVE soft-dirty
has been removed from the -mm tree.  Its filename was
     userfaultfd-mark-thps-moved-by-uffdio_move-soft-dirty.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: userfaultfd: mark THPs moved by UFFDIO_MOVE soft-dirty
Date: Thu, 03 Dec 2026 19:15:23 +0200

UFFDIO_MOVE marks moved PTEs and a moved huge zero page soft-dirty, like
mremap() does.

A THP is the exception. move_pages_huge_pmd() creates the destination PMD
from scratch and does not mark it soft-dirty, so soft-dirty trackers such
as CRIU miss the move.

Mark the moved THP PMD soft-dirty with move_soft_dirty_pmd(), like
mremap() does for PMDs.

Link: https://patch.msgid.link/20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>

 mm/huge_memory.c |    1 +
 1 file changed, 1 insertion(+)

--- a/mm/huge_memory.c~userfaultfd-mark-thps-moved-by-uffdio_move-soft-dirty
+++ a/mm/huge_memory.c
@@ -2984,6 +2984,7 @@ int move_pages_huge_pmd(struct mm_struct
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
 		/* Follow mremap() behavior and treat the entry dirty after the move */
 		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
+		_dst_pmd = move_soft_dirty_pmd(_dst_pmd);
 	} else {
 		pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
 		_dst_pmd = folio_mk_pmd(huge_zero_folio, dst_vma->vm_page_prot);
_

Patches currently in -mm which might be from rppt@kernel.org are


