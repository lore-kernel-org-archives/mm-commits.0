Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755887;
	b=QYmWeS2B3hlvyS8WDXazfL1VgnOQZte30BLNW5KxSAbRRnJzqL0AQJ/qbSUqaDtFBoHd
	 z64pGytT0sPq1dR81YMdiyjHfc5CkmTvv74I1ETmJ4MLvik3H9fDlZ11TUNBHXuzPCv0M
	 fryYemkQdhFEs/oi13xamngva3nGXBMlMyfNkl28QyVFOz5jb+zrnAiUxRd9ndAuDGDlC
	 qQW7WwpbrrfJz42ezluPmBtQv+Nlquj5yon/vQcA8sgEHooyvcicUZC3GLvTo94rNXw9t
	 yZPxf0DCEVGQEUlZNH6PtRXjBZyqH7muLQQMGcismmj406iG7y8vmxqabfQfp3tKqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755887;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mFfnHwEeh7BU0u1TCKYJ8DeW0bK/VZkABd+XxpRdVe8=;
	b=t+dlrrDHjbSq4h0a/6UTNOWdZfOAs0bgHDlwDxYoHBi+S4KSXnqGCj+Djx4z0MAtsQJf
	 cwJij20jYIJqIE3CpHG+AlB2HPC7GGqt1cKgwvEgHTapin02oYn3RQS8nM8K/INnQVWWT
	 GCSZwYRi9LkeiO91jF41vTEw9SZ6uyXNr6CFZHvnbWpbvi9asjlEyFt/u8xkkP0UmpO89
	 gmm12CwdgITfPnMrnqnluzyTTdtSg71exsSeY/LZlfq1T3edGK6VPNw1yiG7196BORllK
	 SoIxeV0ItorNt6oZN+1MBgSlNoGGWooNwx1ZepDUDBdrEBalo5opqffUJ5oHwc6OTSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=d2kwsYsC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFBF606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=d2kwsYsC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C8A1F00936;
	Tue,  8 Dec 2026 18:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796755887;
	bh=mFfnHwEeh7BU0u1TCKYJ8DeW0bK/VZkABd+XxpRdVe8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=d2kwsYsCiv223jbz5rxkNAWfoZYrWiLGKEFg1Sh+nEGkC7bVO5L41pXz4ml9aNMuR
	 5xwSXy7aGWCrc8TK+6XlHHdyT61igeb8ZBJeykfN1C7UxDjjvDF4kUB1qXMRV/BcXL
	 9GjByeuFYf0Knh87g5u42PocT9B7944U7/CT1pDg=
Date: Tue, 08 Dec 2026 10:51:26 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,peterx@redhat.com,
	david@kernel.org,rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <w70kCZ1GO7HQGFn@kernel.org>
References: <w70kCZ1GO7HQGFn@kernel.org>
Subject: + selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2.patch added to mm-unstable branch
Message-Id: <20261208185127.36C8A1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2
has been added to the -mm mm-unstable branch.  Its filename is
     selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2.patch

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
From: Mike Rapoport <rppt@kernel.org>
Subject: selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2
Date: Tue, 8 Dec 2026 19:46:14 +0200

fix leak after mmap failure

Link: https://patch.msgid.link/w70kCZ1GO7HQGFn@kernel.org
Signed-off-by: Mike Rapoport <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>

 tools/testing/selftests/mm/uffd-common.c |   20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

--- a/tools/testing/selftests/mm/uffd-common.c~selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2
+++ a/tools/testing/selftests/mm/uffd-common.c
@@ -90,21 +90,24 @@ static int hugetlb_allocate_area(uffd_gl
 	void *area_alias = NULL;
 	char **alloc_area_alias;
 	int mem_fd = uffd_mem_fd_create(size * 2, true);
+	int ret;
 
 	*alloc_area = mmap(NULL, size, PROT_READ | PROT_WRITE,
 			   (gopts->map_shared ? MAP_SHARED : MAP_PRIVATE) |
 			   (is_src ? 0 : MAP_NORESERVE),
 			   mem_fd, offset);
 	if (*alloc_area == MAP_FAILED) {
-		*alloc_area = NULL;
-		return -errno;
+		ret = -errno;
+		goto err_close;
 	}
 
 	if (gopts->map_shared) {
 		area_alias = mmap(NULL, size, PROT_READ | PROT_WRITE,
 				  MAP_SHARED, mem_fd, offset);
-		if (area_alias == MAP_FAILED)
-			return -errno;
+		if (area_alias == MAP_FAILED) {
+			ret = -errno;
+			goto err_unmap;
+		}
 	}
 
 	if (is_src) {
@@ -117,6 +120,13 @@ static int hugetlb_allocate_area(uffd_gl
 
 	close(mem_fd);
 	return 0;
+
+err_unmap:
+	munmap(*alloc_area, size);
+err_close:
+	*alloc_area = NULL;
+	close(mem_fd);
+	return ret;
 }
 
 static void hugetlb_alias_mapping(uffd_global_test_opts_t *gopts, __u64 *start,
@@ -341,7 +351,7 @@ int uffd_test_ctx_init(uffd_global_test_
 	if (ret) {
 		if (errmsg)
 			*errmsg = "memory allocation failed";
-		return ret;
+		goto err_unmap_src;
 	}
 
 	ret = uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_dst, false);
_

Patches currently in -mm which might be from rppt@kernel.org are

mm-cma-simplify-cma_declare_contiguous_multi.patch
mm-secretmem-disable-memfd_secret-if-secretmem_init-fails.patch
mm-cma-fix-handling-of-free-ranges-that-cross-4g-for-multi-range-areas.patch
userfaultfd-write-lock-the-vma-before-clearing-its-uffd-state.patch
userfaultfd-mark-zero-pages-moved-by-uffdio_move-soft-dirty.patch
userfaultfd-mark-thps-moved-by-uffdio_move-soft-dirty.patch
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails.patch
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2.patch
hibernation-make-swsusp_page-helpers-static.patch
hibernation-ensure-secretmem-pages-dont-reach-a-snapshot.patch
hibernate-handle-potential-errors-in-hibernate_mapunmap_page.patch
hibernation-kfence-explicitly-map-unmap-kfence-pages.patch
hibernation-make-hibernation-unavailable-when-debug_pagealloc-is-on.patch

