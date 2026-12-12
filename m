Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065592;
	b=sIeTRZop5Lyd8k7BIpbqMYwgq7L+kSbFCnpOfiMFI9OZqrHXH+7M7XBp7k2aFKXy7ZCI
	 0w+iNF8J/HQmISEY8TYu3ybztlfQb2Liv2ofG+CB8dNo02u9oymFhYaLvlpt+lO9flL4D
	 HW3qITesVJi6gZxVS//iZ4wzj5oaU/dkiKSQwKvgK//mE7sSXnQWX3Fuq6tdDeIi/rJDE
	 ySXEHWCY5hBwY/49k2Hf/HOjhfa/rp0bnx5fX6y4AdDosOX7PjoY3JcoB0toYLNoFZhD5
	 +Ci/Z+CReztUWM9lq85KxzuV8ZT6MzMVw3sJLric3ZSiyuMXJDm5RclprPX+KZE6X0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065592;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=kYuvfxI+NmRX6fT+sKIx08pGBmpTQCcPd0kSLbvJtzk=;
	b=4CPeSK+7TXDcQTAOduUa4OPxSQttib3PJoXPl/18VgwEfB+5pmsjyrgKnVgAh38WhWid
	 N+izuSZhOWWs0zPzexstySrCQM48D3Vd1B8hQ0y22tsv2xYSbbhkbs7tdys9l1GofDFr6
	 FBTfjqQIqlGjmmDMg2h9rsGG22E8LVpSBjCPTU4piczoftnwojjz2BR5P6n/47AC2Bqfr
	 UyUUG4lEP9T+5eQjIHd7C9oOnqIHP0Pn+eD2dIbpUw7pIcXYQDXNdHzjOel99e/B7HJUm
	 qLXmf+Y9ZwHHP9tEtaUQ1ayikvotu9oS6JIfyyPSsGAzCS7eytA+4xv5kCyXNZVluqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mQwB0jS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B952606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mQwB0jS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8CC1F00936;
	Sat, 12 Dec 2026 08:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065591;
	bh=kYuvfxI+NmRX6fT+sKIx08pGBmpTQCcPd0kSLbvJtzk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mQwB0jS8/vuuggjAZQxnUh7bVA81jKdrNAJDSiS3Y/jAw9rggL/GDl2+oAR5MXPIQ
	 d4P3xf337m9cLv0BG1W5KBOiBWGoRqAogQ/cYTmLF991qw/Pw0lpl2+vdmueZ7LC4C
	 9K55sXh0KUoDcT3rRhbR7hstYkKVHzOxjwWsdwh8=
Date: Sat, 12 Dec 2026 00:53:11 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,peterx@redhat.com,
	david@kernel.org,azpijr@gmail.com,rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
Subject: [merged mm-stable] selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails.patch removed from -mm tree
Message-Id: <20261212085311.CF8CC1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: free the test context when uffd_test_ctx_init() fails
has been removed from the -mm tree.  Its filename was
     selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: selftests/mm: free the test context when uffd_test_ctx_init() fails
Date: Thu, 03 Dec 2026 19:15:24 +0200

uffd_test_ctx_init() returns on errors without unmapping the test areas
it has already allocated, and userfaultfd_open() leaves the userfaultfd
open when UFFDIO_API fails. uffd-unit-tests then skips the test and goes
on to the next one in the same process, so everything allocated for the
failed test stays around until the end of the run.

For hugetlb, the leaked areas keep their huge pages reserved, and the
following hugetlb tests can fail to allocate their areas and get skipped
with a misleading "memory allocation failed".

Unmap the areas allocated so far when uffd_test_ctx_init() fails and
close the userfaultfd when userfaultfd_open() fails.

[rppt@kernel.org: fix leak after mmap failure]
  Link: https://patch.msgid.link/w70kCZ1GO7HQGFn@kernel.org
Link: https://patch.msgid.link/20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org
Fixes: 1c8d39fa7b63 ("selftests/mm: call uffd_test_ctx_clear at the end of the test")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-3a91f55a-ede8-4950-bbda-cd0b03f9076a
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>

 tools/testing/selftests/mm/uffd-common.c |   47 ++++++++++++++++-----
 1 file changed, 38 insertions(+), 9 deletions(-)

--- a/tools/testing/selftests/mm/uffd-common.c~selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails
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
@@ -269,12 +279,17 @@ int userfaultfd_open(uffd_global_test_op
 	uffdio_api.features = *features;
 	if (ioctl(gopts->uffd, UFFDIO_API, &uffdio_api))
 		/* Probably lack of CAP_PTRACE? */
-		return -1;
+		goto err_close;
 	if (uffdio_api.api != UFFD_API)
 		err("UFFDIO_API error: %" PRIu64, (uint64_t)uffdio_api.api);
 
 	*features = uffdio_api.features;
 	return 0;
+
+err_close:
+	close(gopts->uffd);
+	gopts->uffd = -1;
+	return -1;
 }
 
 static inline void munmap_area(uffd_global_test_opts_t *gopts, void **area)
@@ -333,24 +348,30 @@ int uffd_test_ctx_init(uffd_global_test_
 	}
 
 	ret = uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_src, true);
-	ret |= uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_dst, false);
 	if (ret) {
 		if (errmsg)
 			*errmsg = "memory allocation failed";
-		return ret;
+		goto err_unmap_src;
+	}
+
+	ret = uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_dst, false);
+	if (ret) {
+		if (errmsg)
+			*errmsg = "memory allocation failed";
+		goto err_unmap_src;
 	}
 
 	if (uffd_test_case_ops && uffd_test_case_ops->post_alloc) {
 		ret = uffd_test_case_ops->post_alloc(gopts, errmsg);
 		if (ret)
-			return ret;
+			goto err_unmap_dst;
 	}
 
 	ret = userfaultfd_open(gopts, &features);
 	if (ret) {
 		if (errmsg)
 			*errmsg = "possible lack of privilege";
-		return ret;
+		goto err_unmap_dst;
 	}
 
 	gopts->count_verify = malloc(gopts->nr_pages * sizeof(unsigned long long));
@@ -399,6 +420,14 @@ int uffd_test_ctx_init(uffd_global_test_
 			err("pipe");
 
 	return 0;
+
+err_unmap_dst:
+	munmap_area(gopts, (void **)&gopts->area_dst);
+	munmap_area(gopts, (void **)&gopts->area_dst_alias);
+err_unmap_src:
+	munmap_area(gopts, (void **)&gopts->area_src);
+	munmap_area(gopts, (void **)&gopts->area_src_alias);
+	return ret;
 }
 
 void wp_range(int ufd, __u64 start, __u64 len, bool wp)
_

Patches currently in -mm which might be from rppt@kernel.org are


