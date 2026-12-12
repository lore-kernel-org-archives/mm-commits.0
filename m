Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065172;
	b=CvdShZMd070eMkvv5htu7R0xjrK07HgmvZDX+mYmL7zCZJSmebORym8vupkYfLxAFY8q
	 WCuZ8lSsmalyf/mqhiyhj4kM3DpZXc+5hSgjCbEiUbHpW+IwlSOIloM/nGEnawDVblLPl
	 8Ood6eX0ffjcyxt1OsI6dAdEA+rGL+q3roewRH4hlKsWP/PRtlH7Ll3kGyLFICTX0FXmU
	 46sHOfXUBY3X8wzQACtnWwKd1TBbY+0/ia31OAkAMQVtSKU08Z1zdR9scjevkGy9GGoUb
	 3AbNjM+ToKkjy5Sk5AQHqdcrWawStS+6Ykra153b3aS5Yf2eOmotFCM5cPi84DW+09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065172;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ehSm+Iev+0fo+PfFldM0GI2hEdjCUiJ4PmysnQ8eZMo=;
	b=NuEKjgP/Sz7UHtKxW8JYPD0Oj1fFtQiD/Zi7/KUuGlDkDDYt6ptHjU+xOT+JeusjaMCn
	 Wh5S+PG0NyamQIda0wupvEu/hypIhRbOvEIeHvUxuJ3mpY+Zw0YFKJMlF437Q8FL+mMEz
	 n19HY5jucsfOnZ4fOTb/WRwHdkuOcCSGOlCQWKknIE2jvBcq4Jk9FAcK86N+o4fI+OUVt
	 CIHIN0OVK64mblSNBc2MTRxTRRBn6p2ZaQoW6e5/HIEwaNt5Jo/K/LVTAIeS4cxDWXHYY
	 NwqvkI9Rt1CrYCjvvSZ810vb9bRY9GDt15MD/aONgL4ct01XvSQA/9OfiV1aWyx1knQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u+M6K4dB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E0E606A32E
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u+M6K4dB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30DA71F00936;
	Sat, 12 Dec 2026 08:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065172;
	bh=ehSm+Iev+0fo+PfFldM0GI2hEdjCUiJ4PmysnQ8eZMo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=u+M6K4dBiQgNLwQe7mK0i9pvVG8jdpqQRgW8hxHRiwJTp3+2tXYqRA25rCRsXG7Xj
	 y874j9bYKgxic6a7k+NsaiDUZ/fFmQodgcQytaixxkWynULWO2gyKu5SQFNY46iOnN
	 hev9gOJjb84RW1+po64bOtEkfV1OHJEwxnSnGHJE=
Date: Sat, 12 Dec 2026 00:46:11 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,peterx@redhat.com,
	david@kernel.org,rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <w70kCZ1GO7HQGFn@kernel.org>
References: <w70kCZ1GO7HQGFn@kernel.org>
Subject: [folded-merged] selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2.patch removed from -mm tree
Message-Id: <20261212084612.30DA71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2
has been removed from the -mm tree.  Its filename was
     selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2.patch

This patch was dropped because it was folded into selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails.patch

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

mm-secretmem-disable-memfd_secret-if-secretmem_init-fails.patch
mm-cma-fix-handling-of-free-ranges-that-cross-4g-for-multi-range-areas.patch
userfaultfd-write-lock-the-vma-before-clearing-its-uffd-state.patch
userfaultfd-mark-zero-pages-moved-by-uffdio_move-soft-dirty.patch
userfaultfd-mark-thps-moved-by-uffdio_move-soft-dirty.patch
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails.patch

