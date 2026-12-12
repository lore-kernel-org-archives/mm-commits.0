Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065627;
	b=rNo/U5I6cxaezLLtOmRGoCmktRBgitS2lgtEhsrQf7y2lq/Aj4tgEcgdLA50CktNHWrG
	 t/NCcDVmZlKQe7fIWlOP1tT1dz1gLOe6efxLVEwMxX2wXsrwO+KCcldN4VBZ8y/u+KNvx
	 9x0LL7tFIvAoMmyShD6uf38SN68UaHPz6QRKKbPtBZKoJI9Br3Tj3msbEnqzFHBWCWSm0
	 dcsoMYc7m7AX8tvoIY8jRWOtiZCoxYGpMkhRyXRGeRhiNG1llI/xmj+yZiS1ryb5CoHU1
	 0E2Lv4dDbiSR3nIiomEeVvOgHtffcz52brdr1+KbM+rwABdfOBfCN/L/smGSleeSZsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065627;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/5dVDJ6zMYra53Wt2eHWQm0102HS9D8/p12lp2wMyQI=;
	b=UcCgTgiRXoHzUQeqqvAbdT/LBgwHH8NkQxvrapgZXg6+ReckCrCmXJOAu+fxV4J0ldaA
	 VCwGBq//9nUuXP0XNQpqQd3/QUOiCP/dtDgvRZgRCUUHyXx/tWH9UqDBhYswv0PZlBEU0
	 lhibul97exgi+X0GwHw+osGYeNKj+5jNpTERahemG55DEOjerV/JohDbUksgksAF2euI6
	 7f14yzy3TuNT8CLJGiH8bAbDAg2rLnSgHIaLjAA5FNpcfLIkqqUT1jFDoMqh410Ld45QB
	 DKqbnMEs1zuMXHiXa2ExUq+oBALFBXzht/ud+08XVJgsFvPV/7YIotoMZQPrPVBKGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=v2CF+FMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20919606A68D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=v2CF+FMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6C01F00936;
	Sat, 12 Dec 2026 08:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065627;
	bh=/5dVDJ6zMYra53Wt2eHWQm0102HS9D8/p12lp2wMyQI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=v2CF+FMXy9HPYhp3ENxl5ezkg3PFC5hcCQScda+KBKEJ3cc23YE/DMlxKxSpPMu5n
	 CJc3f2Z3FkaTCPrNzPsAH52cM2tO8dAdhNBzlikrwzf5FWDGS72vobOw6wziF0FENP
	 f/NVwSDuS6Tntr1jSrqgUcd207lfdo69DmYER/c4=
Date: Sat, 12 Dec 2026 00:53:46 -0800
To: mm-commits@vger.kernel.org,shy828301@gmail.com,osalvador@suse.de,
	nao.horiguchi@gmail.com,muchun.song@linux.dev,jthoughton@google.com,
	david@kernel.org,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn>
References: <20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn>
Subject: [merged mm-stable] hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch removed from -mm tree
Message-Id: <20261212085346.DF6C01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: report MF_DELAYED from hugetlbfs_error_remove_folio()
has been removed from the -mm tree.  Its filename was
     hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: hugetlbfs: report MF_DELAYED from hugetlbfs_error_remove_folio()
Date: Tue, 08 Dec 2026 16:53:54 +0800

hugetlbfs_error_remove_folio() unconditionally returns 0 while the
truncation of a hugetlbfs folio is actually deferred: me_huge_page() keeps
the folio in the page cache and sets extra_pins unconditionally.

Returning 0 makes truncate_error_folio() believe the folio was removed. 
It then calls filemap_release_folio(), which for hugetlb has nothing to
release and returns success, so it reports MF_RECOVERED.  The memory
failure is therefore accounted, in the per-node statistics and the kernel
log, as immediately and completely recovered even though the corrupted
huge page is still around.

The "return 0" is a leftover from commit 8625147cafaa ("hugetlbfs: don't
delete error page from pagecache"), which stopped removing the poisoned
folio from the page cache: keeping it there is what makes a later read()
fail with -EIO and a later fault deliver SIGBUS, rather than silently
allocating a fresh folio and hiding the corruption.

hugetlbfs_error_remove_folio() should therefore return MF_DELAYED. 
truncate_error_folio() already has a code path handling this value: since
commit 9d442b019b0f ("mm: memory_failure: Allow truncate_error_folio to
return MF_DELAYED"), it checks the callback's return value for MF_DELAYED
and passes it up unchanged instead of treating it as an error. 
me_huge_page() is written for exactly this situation, keeping the folio in
the page cache and accounting for its extra pin.

shmem and guest_memfd already report MF_DELAYED from their
error_remove_folio handlers; hugetlbfs is the remaining one that keeps the
folio but reports success.

Link: https://patch.msgid.link/20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: James Houghton <jthoughton@google.com>
Cc: Yang Shi <shy828301@gmail.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>

 fs/hugetlbfs/inode.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio
+++ a/fs/hugetlbfs/inode.c
@@ -1076,7 +1076,11 @@ static int hugetlbfs_migrate_folio(struc
 static int hugetlbfs_error_remove_folio(struct address_space *mapping,
 				struct folio *folio)
 {
-	return 0;
+	/*
+	 * The huge page is kept in the page cache and cannot be released
+	 * here; the cleanup is deferred, so report MF_DELAYED.
+	 */
+	return MF_DELAYED;
 }
 
 /*
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

