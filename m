Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795922838;
	b=0HcICUljUtNxjpYOH8IIz47txKDjTWdRF4NxazWthGu/61TbHYC8XDYuB6Au7FvYt4tB
	 HCPdgmW4p3PhhUn0sid6TVfHNVxonrz2N8Xh554YcGk8cI99nV/cQ5e7lPMNghAhk2ujy
	 6tDKSHQJtLrskUJHFVlIMuHJB7EhBrwa9sZGxkps13O1Z1rzZ7OACie7S6DqI3gzw386r
	 2wC0uM+zKGq9L33HmdJDeWN9cQS6L0OcxgPOM7Xe0lvU3swJ49c9Gf2JvPqiHRErDBCSl
	 Hx2p2ggUmdmLusaXCRVrUkZUkC/fRI39g9vbOiKdXZYKnlWHIael515Iqq89Dpfd/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922838;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=HRgax806YRKeQO6FHbR9BA8KeizMrHsq5UwJM7oFa1M=;
	b=Hwuq/Imy8XTFJbZxlaudyK3Bz6WEpFhNuP8YddK6NCflE7yhl7fI8RmwK30SMti69htg
	 yTKEI/d0p2bKo0RgSwYtsGD08lDdgyrJ6E2ktE2MS2T7o7GoPpyXJN74+F2ecQGEsNTJr
	 pQI8t9fy65li0i1xqdMUxLUVzHKY1RC0+ScqH37B8UoAMl8ZcMDczgs1KBeBWrAmZkIv6
	 wy+ujTWYD0I6FsVcAs8tFYjWSiTh/qW4O8ghKY9/M4BL5ADuxh0TVBGzSsB375/053bsL
	 0ZMLjiYJG9d03YgRBMEnTG9U5Jx3RbyiU4lmJil0gPCr+4GLD7pPEtAweJNXbhNP0Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iAGnm+UC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0582D606A31C
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 03:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iAGnm+UC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89DF21F000C1;
	Sun, 29 Nov 2026 03:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795922837;
	bh=HRgax806YRKeQO6FHbR9BA8KeizMrHsq5UwJM7oFa1M=;
	h=Date:To:From:Subject;
	b=iAGnm+UCRt6rsO/9Nl00BSdSVbgZOGXfVodlcLkA2Sj+Kk/HvFrXzNwDQf9UmKolx
	 U/1r+saDKHcWEjQXywZE2rXmFcpwO6L7Ao41AS9kpqSb5tL91PkscDLq5HyBZIp5er
	 jglpzqidcvIezrvmE9uAqMMDnc8mN2Htw2FR2vJo=
Date: Sat, 28 Nov 2026 19:27:17 -0800
To: mm-commits@vger.kernel.org,ynorov@nvidia.com,vkoskiv@gmail.com,
	mfo@igalia.com,edumazet@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [to-be-updated] scripts-bloat-o-meter-describe-output-fields-in-help-text-fix.patch removed from -mm tree
Message-Id: <20261129032717.89DF21F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: scripts/bloat-o-meter: clarify Before and After help text
has been removed from the -mm tree.  Its filename was
     scripts-bloat-o-meter-describe-output-fields-in-help-text-fix.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: scripts/bloat-o-meter: clarify Before and After help text
Date: Thu, 26 Nov 2026 17:15:17 -0800

bloat-o-meter selects symbol types according to its options and filters
some names. Mauricio Faria de Oliveira's new help text describes Before
and After as the sizes of all symbols in each file, which includes
symbols that the script does not count. Say "selected symbols" instead.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mauricio Faria de Oliveira <mfo@igalia.com>
Cc: Yury Norov <ynorov@nvidia.com>
Cc: Valtteri Koskivuori <vkoskiv@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>

 scripts/bloat-o-meter |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/scripts/bloat-o-meter~scripts-bloat-o-meter-describe-output-fields-in-help-text-fix
+++ a/scripts/bloat-o-meter
@@ -27,8 +27,8 @@ fields:
                 '-' means symbol added/removed;
                 '0' delta symbols not included.
 
-  Before:       size of all symbols in old file.
-  After:        size of all symbols in new file.
+  Before:       size of selected symbols in old file.
+  After:        size of selected symbols in new file.
   chg:          percent change.
 
   Symbols in both files with the same size are only counted in Before/After/chg.
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mm-vma-drop-mm-asynchronously-in-vma_start_read-fix.patch
mm-vma-drop-mm-asynchronously-in-vma_start_read-fix-2.patch
kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test-fix.patch
selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests-fix.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix-2.patch
mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats-fix.patch
mm-prevent-pre-content-bypass-through-mremap-and-remap_file_pages.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-0.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-1.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-2.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-3.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-4.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-5.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-6.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-7.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
ocfs2-unregister-the-jbd2-shrinker-before-journal-shutdown.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

