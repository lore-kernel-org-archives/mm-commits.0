Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942371;
	b=FhdoiNggbbzoW1EWfXg6laVLT55wUJcrddcewIJrMZARY4e1Hm+I/B11WZuCC+NobqoL
	 pFfZyUfik4MFF9kBcfuJmSaFupQ0G7mfM9g5APSZ95lyX45KCG7tQe+5/R6E14iNUu+3G
	 VOsncswD8YZP4FNv04uQLafZ2Os8ub0fR2/cI6harcJ+uE/05ygEwiv8+Mni9tdBfBOUE
	 cRRqVz20G2GG78DKCliaoui1gQVzTNwab0/jy7tg5d2aOTME8o0y/5/jPd5NZ4XDwlErZ
	 OmwptLXKUnLyR0BeCedMfVI7RJvUryyKMuDFDaJPKXeJ7V1Sm14JmdpAsMGqPQ6vp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942371;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=EO4rzbqMyrqER5ntFZN2K5pygYA4bbCvcBUfaj0cJ58=;
	b=5cwLjzfO+FTPwSVQOEPXk2FTNuQTu+gUIga+bJECmStULWWarR/4b968pCeQLZK9qBWN
	 BQ9Qci2z7TjP7nXkLOtbwYmzU5uDcL9WR9UVqdKC4zKBJ5e2eeUPajTYaaESle6Kx2L92
	 /apdL4HXh1ZsPQBd6LsuJFa6GbNWAoId6g/ocPcoLlVhNUfiwVqipbguuXBPcB+KmAFrU
	 /i3jUEu26K9UQhvwnF8PeNvLPcQAjOBYYiimP61tSvTwdclhuHBCuDWTJZV5InDJuV9NV
	 IdtWhtc+gfuPOCK3n8CdsuiWrQABinGm1JxB0P33H6beVQfR8qwi3OjSNSPqSSdaokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kF1UK4Lc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFB7606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kF1UK4Lc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142181F00936;
	Thu, 10 Dec 2026 22:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942371;
	bh=EO4rzbqMyrqER5ntFZN2K5pygYA4bbCvcBUfaj0cJ58=;
	h=Date:To:From:Subject;
	b=kF1UK4LcpIXPHFfyNg8KCnf8X2t38G7o8l/Zc4SSdaRT7pdhhpOCIvpBz/OwqrOzj
	 FdTJbqSr7oRbGJD0SkdvcVPo9ScBtxtdSCurBoBNYbNVittiKmbNvIXl23uQnzOrAN
	 yveWtpAaiP7Si78BGpjksQzVpXBvxIH1aBQmrd2k=
Date: Thu, 10 Dec 2026 14:39:30 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,rppt@kernel.org,
	peterx@redhat.com,lokeshgidra@google.com,kasong@tencent.com,david@kernel.org,
	azpijr@gmail.com,nakixii@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] mm-userfaultfd-check-exclusivity-of-the-page-being-moved.patch removed from -mm tree
Message-Id: <20261210223931.142181F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/userfaultfd: check exclusivity of the page being moved
has been removed from the -mm tree.  Its filename was
     mm-userfaultfd-check-exclusivity-of-the-page-being-moved.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Eric Li <nakixii@gmail.com>
Subject: mm/userfaultfd: check exclusivity of the page being moved
Date: Wed, 18 Nov 2026 05:24:00 +0800

move_pages_ptes() gets the folio of a present source PTE and then checks
PageAnonExclusive() on the first page of that folio.  PG_anon_exclusive is
per page, so for a PTE-mapped large folio this can give the wrong answer
for the page that is actually being moved.

This happens after fork().  fork() clears the flag on every page of the
folio.  Once the child exits, a write fault in the parent can reuse the
large folio, and do_wp_page() sets the flag again only on the faulting
page.  This case only exists since commit 1da190f4d0a6 ("mm: Copy-on-Write
(COW) reuse support for PTE-mapped THP").  Before that, the same state
could already come from fork() after MADV_DONTFORK on part of the folio,
or from reclaim when try_to_unmap() replaces the earlier pages with swap
entries and then fails on a later one.

Moving that page with UFFDIO_MOVE then fails with -EBUSY, even though the
folio could be split and the page moved.  Callers that fall back to
UFFDIO_COPY on -EBUSY end up copying instead.  It also goes wrong the
other way: if the first page is exclusive and the page being moved is not,
the folio is split for nothing before the retry sees the shared page and
returns -EBUSY.

Check the flag on the page mapped by the source PTE and get the folio from
that page.  Locking, refcounting and the split-and-retry path stay the
same.  The batched path only handles small folios and the PMD path already
checks the page the PMD maps, so they don't need this.

Tested in an x86_64 KVM guest on mm-unstable with only 64K anonymous mTHP
enabled: map a 64K-aligned region backed by one large folio, fork, let the
child exit, write to the sixth page and move it.  Without this patch all
20 moves failed with -EBUSY.  With it all 20 worked and the data was
correct.  Moving the first page right after fork() still fails with
-EBUSY, as it should.  Writing to the first page instead and moving the
sixth fails with -EBUSY either way, but without this patch the folio was
also split all 20 times.  The move tests in uffd-unit-tests pass with and
without the patch (the two swap tests were skipped, there is no swap in
the guest).  I didn't reproduce the MADV_DONTFORK or reclaim cases and
didn't test arm64.

I found this with Claude Code while debugging an out-of-tree swap backend,
and it wrote the first version of the fix.  This version, the changelog
and the reproducer were also done with AI help.  I've reviewed all of it.

Link: https://lore.kernel.org/20261117212400.1890820-1-nakixii@gmail.com
Link: https://lore.kernel.org/all/20261116110122.309748-1-nakixii@gmail.com/
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Eric Li <nakixii@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Lokesh Gidra <lokeshgidra@google.com>
Cc: Kairui Song <kasong@tencent.com>

 mm/userfaultfd.c |   12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

--- a/mm/userfaultfd.c~mm-userfaultfd-check-exclusivity-of-the-page-being-moved
+++ a/mm/userfaultfd.c
@@ -1564,6 +1564,7 @@ retry:
 		 */
 		if (!src_folio) {
 			struct folio *folio;
+			struct page *page;
 			bool locked;
 
 			/*
@@ -1577,13 +1578,20 @@ retry:
 				goto out;
 			}
 
-			folio = vm_normal_folio(src_vma, src_addr, orig_src_pte);
-			if (!folio || !PageAnonExclusive(&folio->page)) {
+			/*
+			 * PG_anon_exclusive is per page. The first page of a
+			 * large folio can be shared while the page mapped here
+			 * is still exclusive, so check the page being moved.
+			 */
+			page = vm_normal_page(src_vma, src_addr, orig_src_pte);
+			if (!page || !PageAnonExclusive(page)) {
 				spin_unlock(src_ptl);
 				ret = -EBUSY;
 				goto out;
 			}
 
+			folio = page_folio(page);
+
 			locked = folio_trylock(folio);
 			/*
 			 * We avoid waiting for folio lock with a raised
_

Patches currently in -mm which might be from nakixii@gmail.com are


