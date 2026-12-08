Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759162;
	b=zj+1ol0Gj3anqZf/AqJ6km200uIOodecVfoNm6mYqYEmFib9WH9U9Uj+xiLQqdu/LVqy
	 JfIYFJTysjMms4asrTAeMjIhjbs5YckjyRJRlhqSEuDndXK2vI8r/aIs8pOnR9DKKa4f/
	 QCJwj9TdpiTh2TTptorb9KYGdqE0m/jfPF/crcv+uTi5hF16DAE9NgT4ZfBybP5mMw5ma
	 cGfuKpK49YW507YGXpam6jYLP32lBf5uWC0AXe+m/lwyp5aPuLKTgKTKHgwM6AK2QG8Hl
	 SwcemlaVNoAOsguH+1IVg4DFF0mnhMhKcO/qdDB9TukYdUiDgiPApL3kS9Rvnr+9JXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759162;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Xficq3RQpKo4/M8cY9YGnxQmRcTzWIkKx6OicfhSxLA=;
	b=gcy3+GZrEppFovDtSooXVYw/BkA/KJZbXcNOn0zvNBJXcOcqEYCvSk54pmsGlIZDBTt0
	 xzBrgFS3Jw2HxYnQ6elKmbgkfbRzHGbC8AyzyhzNThqJtysplz+/GKlGCnUh6Bdl3QN5f
	 Q23abd2MVTF6sInpQg7OXTYCRW1E7M4POpXIk3j88Khq6+ViNF7F+GJozq9bylPA0a74z
	 CCOSCcIp/b7q3TmYYaFRfJWXSg/iVVfpf90JVtTlraJBdHv7lRXL8cGcFBLjbkpdyj9BG
	 G6lmorkeqjONq7gnr7/B4sIVavzKI/G2iPynt41U6e9q4Gx00x4+y7rct8CoeFYy8gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bf4AZPWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47370606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 19:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bf4AZPWT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D80B1F0092B;
	Tue,  8 Dec 2026 19:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796759161;
	bh=Xficq3RQpKo4/M8cY9YGnxQmRcTzWIkKx6OicfhSxLA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bf4AZPWT7ZVnFzlXqF62HCFG3LKaNHdVWvwdvqEbDun45wqbZFTuuWwI1ooSrUxx0
	 Lnt55mzT3KPbIdvmWUKCOoc0chNpeP1tpAPjqON1uRgL+vScdt7smigKywHvE/wBNc
	 /OBZiVqaUsbDNm2jVsVHa5qMdZTQYnClh+5UxEcw=
Date: Tue, 08 Dec 2026 11:46:01 -0800
To: mm-commits@vger.kernel.org,shy828301@gmail.com,osalvador@suse.de,
	nao.horiguchi@gmail.com,muchun.song@linux.dev,jthoughton@google.com,
	david@kernel.org,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn>
References: <20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn>
Subject: + hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch added to mm-new branch
Message-Id: <20261208194601.9D80B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: hugetlbfs: report MF_DELAYED from hugetlbfs_error_remove_folio()
has been added to the -mm mm-new branch.  Its filename is
     hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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

mm-hugetlb-charge-hugetlb-cgroup-and-memcg-in-alloc_hugetlb_folio_reserve.patch
selftests-mm-mlock2-tests-fix-fclosenull-in-is_vmflag_set.patch
selftests-mm-protection_keys-use-_exit-in-aarch64-ptrace-tracee.patch
mm-hugetlb-fix-nr_hugetlb-accounting-for-kept-surplus-folios.patch
hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch
hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch

