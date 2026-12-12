Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065588;
	b=j9qcP60u+lAx12hU1QlfriXo2P8AUAZdy6tiR3Tn+RweCxz26/4cUJsYT7d59b7Z2hZw
	 l1IG4iNNeaQZl7DDffHNdNQonC/MnuoSjLpdrtQSNP99tBfsMnluhjCgT1j4wYvKMW1YG
	 p0EN2Y9e98xa7ojKMyo+Pxv86hzKtR4wwaV4LbI/TSGnTWoEx7CKtalFGf/itG66tzmwz
	 iYA4pxZQSXmE1uscjNB6aIblBs7bQhTPEj+TWhIdzSVGEH3i6Fw6j76cFJuRztNkqVdl/
	 xQqx0Lr5Xpa0zT0aFsPjDBoX46+4eEWBU22tMsL7+e4wFMVCBct7QATT/fAnKY1HYyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065588;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=b6LHlnNqnJQrovGpCRZv3Ml56ZsJBJN0CM6GwchMwas=;
	b=nRsRPQroxPWznxz2urZCaSGnBu5lTveS1NCjWIbNXGtU0hggLJWVXvx+mIOevPLnGv+G
	 /sDXA3XD/HAM2Bfm7syTjJv7DA5uRFk9RDW5CEE7OzABYZ8u/d063DN5o+wqNGi5AbpG/
	 0WQt4ovaVoWtqWUeWwrh+0XJHbT6a9m8SQc2P3gOgdzpTTeLS4Dz8H2NAUrfVtGKz4Yn0
	 FAGYc8lk7NRcfl0tj9sESHZqjs7QdRokFw5S4J44sLlfUjjK6j1uXVDGJRV90XeRpNfv0
	 U416gdOYPCqbP7KfciR4Mfb3dap5ka3Ziz8l9cz5omsVxML6VbGoZCBV3fwU6OUHpig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dW0Sx9hz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D2F606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dW0Sx9hz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10641F00936;
	Sat, 12 Dec 2026 08:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065588;
	bh=b6LHlnNqnJQrovGpCRZv3Ml56ZsJBJN0CM6GwchMwas=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dW0Sx9hzVNQxzsxN4TEPYUZIP5Tb8NT8MfssoMn7aYdH1Z7EIF3yFkoQPI4sAxt9F
	 k1UY2x+MK3/k51p4x1MXRMR6oIc2L/WJkDYmrW63jz6KiY3i0txYzZ5WQ3hHBsxyQv
	 cPtZyt9PSJ4lgRoxIbC2mas96uK/RRWuqzbkuHaU=
Date: Sat, 12 Dec 2026 00:53:07 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,peterx@redhat.com,
	david@kernel.org,azpijr@gmail.com,rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-1-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-1-308ce557a7b6@kernel.org>
Subject: [merged mm-stable] userfaultfd-write-lock-the-vma-before-clearing-its-uffd-state.patch removed from -mm tree
Message-Id: <20261212085307.F10641F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: userfaultfd: write-lock the VMA before clearing its uffd state
has been removed from the -mm tree.  Its filename was
     userfaultfd-write-lock-the-vma-before-clearing-its-uffd-state.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: userfaultfd: write-lock the VMA before clearing its uffd state
Date: Thu, 03 Dec 2026 19:15:21 +0200

Patch series "userfaultfd: fixes for sashiko reports", v2.

These are fixes for userfaultfd bugs reported by sashiko, plus a THP
variant of one of them found while looking at the reports.

The first patch closes a race between closing a userfaultfd and uffd
operations of another userfaultfd of the same mm that can leave a
writable PTE with the uffd marker bit set.

The next two make UFFDIO_MOVE mark moved zero pages and THPs soft-dirty,
like it does for other PTEs and for the huge zero page.

The last one makes uffd-unit-tests free the test context when its setup
fails.


This patch (of 4):

UFFDIO_COPY and other uffd operations run under the per-VMA lock. They
check that the VMA is registered with a userfaultfd, but not that it is
registered with the userfaultfd that issued the operation.

When a userfaultfd is closed, userfaultfd_release_all() clears the uffd
state of its VMAs without write-locking them. Another userfaultfd of the
same mm can then install a write-protected PTE in a part of the VMA that
userfaultfd_clear_ptes() has already walked. The PTE keeps its uffd bit
after the VMA is unregistered, and a later write fault makes it writable
with the uffd bit still set.

  close(uffd1)                        UFFDIO_COPY(uffd2, MODE_WP)

  userfaultfd_release_all()
    mmap_write_lock()
    userfaultfd_clear_vma()
      userfaultfd_clear_ptes()
        change_protection()
          // walks past addr
                                      lock_vma_under_rcu()
                                      validate_dst_vma()
                                      // installs PTE with the uffd bit
                                      // at addr
                                      vma_end_read()
      userfaultfd_reset_ctx()
        vma_start_write()
    mmap_write_unlock()

  write fault at addr
    do_wp_page()
      // the PTE becomes writable with the uffd bit set

UFFDIO_UNREGISTER is not affected since commit 35f7ecd55ce7
("mm/userfaultfd: write-lock the VMA before waking waiters when
unregistering").

Write-lock the VMA in userfaultfd_clear_ptes() before walking it.

Link: https://lore.kernel.org/20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org
Link: https://patch.msgid.link/20261203-fixes-uffd-sashiko-v2-1-308ce557a7b6@kernel.org
Fixes: c88033efe9a3 ("mm/userfaultfd: reset ptes when close() for wr-protected ones")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-5cddfd13-146a-47fc-97f8-feca4b2339b4
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>

 mm/userfaultfd.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/userfaultfd.c~userfaultfd-write-lock-the-vma-before-clearing-its-uffd-state
+++ a/mm/userfaultfd.c
@@ -2221,6 +2221,9 @@ static void userfaultfd_clear_ptes(struc
 	if (!userfaultfd_protected(vma))
 		return;
 
+	/* keep uffd operations under the per-VMA lock away from the walk */
+	vma_start_write(vma);
+
 	if (userfaultfd_wp(vma))
 		mm_cp_flags |= MM_CP_UFFD_WP_RESOLVE;
 	if (userfaultfd_rwp(vma))
_

Patches currently in -mm which might be from rppt@kernel.org are


