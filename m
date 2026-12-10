Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942541;
	b=LEFAPYPv9dAsVF9yTDPs2woWSprKy5oQwyAfJfphU6hodGUt6FOlGUdwO+SOJCoqYjRc
	 0KFxbonr9zUPDKQneZza6Qwjcj/ikRvKS/gVutY6t7A0HS0HgyELW2sX8sRTyNn7bhze4
	 4WTh1Z8OXQcYa7OU4Xa/dygPHdUS0snXvYUAqQSboPCDxEImMM6dpinDovCGWzGtqkC9i
	 1hGvfzAGY3zGWQHb8yHFpUwg5B9XCLKd5y0C1bWYP7+8mjUqES28T9Q/sD+sTihVovmry
	 nbgnZTM7hMdJfjq21lHGhVJTKMXKvBKtKbU1gdQG7npYrtTppO7NsYSqWpTKWbNawxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942541;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0Z0Z3fGycKYBm8ZrVJ5QlbcvW/V460ZNLTToFhjZVXc=;
	b=N+ZLvN85Y2eXvG/vdhZRkfquLr0n4zepewM3h0VxUZfedg7PFfZKWuJPOXpNdVnsfNPA
	 vIs8k4rwbhrbQmCVK0WZGs6narmGI2mDeIM3ssKvuqmf989UslHn2WZRalof0Qu6eTlAz
	 b/vR8zXA82vwNWsnlY83Dff9UCVeIQfQyhaBrON8aGEnA/6A0BHOq2AirEzQW/rmSKbRo
	 uSMSF8WKZh/kyfT0fQL1TEiuGPwJiPOcI9XutXez4NE0etPwGnTO6DduzYeso+Iq0HeL8
	 0y29ayfdjzCss0rWmGHaX6yi0WkYbHw6bTfhQBwiSSWWaYPd6+sHVwjB188aXMyJXjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LG4RvADI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408D8606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LG4RvADI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 096921F00936;
	Thu, 10 Dec 2026 22:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942541;
	bh=0Z0Z3fGycKYBm8ZrVJ5QlbcvW/V460ZNLTToFhjZVXc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=LG4RvADIhh902B5Sax9nA2SU9I21xOZpxAUDIud7J9KAqPg02HLIc6j9CE3x3ZX/t
	 3hdBaEE83Z7FIyixz3Dt8XtjDg4LiQeOt8jgwE46IPa9eGSI3Hf7ZSkTdCvXeKxbx9
	 CUQbh83ZQPPaUtXl/AWfY4BgB0wRhvvFDYpPZ3lg=
Date: Thu, 10 Dec 2026 14:42:20 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shuah@kernel.org,ryan.roberts@arm.com,rppt@kernel.org,peterx@redhat.com,
	mhocko@suse.com,lokeshgidra@google.com,ljs@kernel.org,liam@infradead.org,
	david@kernel.org,kaleshsingh@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261122082020.1255434-2-kaleshsingh@google.com>
References: <20261122082020.1255434-2-kaleshsingh@google.com>
Subject: [merged mm-stable] selftests-mm-uffd-wp-mremap-skip-unsupported-shmem-and-hugetlb-cases.patch removed from -mm tree
Message-Id: <20261210224221.096921F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: uffd-wp-mremap: skip unsupported shmem and hugetlb cases
has been removed from the -mm tree.  Its filename was
     selftests-mm-uffd-wp-mremap-skip-unsupported-shmem-and-hugetlb-cases.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kalesh Singh <kaleshsingh@google.com>
Subject: selftests/mm: uffd-wp-mremap: skip unsupported shmem and hugetlb cases
Date: Sun, 22 Nov 2026 08:20:17 +0000

Patch series "selftests/mm: fix userfaultfd tests with
CONFIG_PTE_MARKER_UFFD_WP=n".

With CONFIG_PTE_MARKER_UFFD_WP=n, userfaultfd write protection only works
on anonymous memory.  uffd-wp-mremap then fails its shmem and hugetlb
cases, and uffd-unit-tests skips anonymous runs that would pass.  Patch 1
skips the unsupported uffd-wp-mremap cases and patch 2 filters
uffd-unit-tests' required features per memory type.

Tested on arm64 device: with CONFIG_PTE_MARKER_UFFD_WP=n,
uffd-wp-mremap goes from 26 failures to none and uffd-unit-tests
passes 78 tests instead of 70; with =y, the results are unchanged.


This patch (of 2):

uffd-wp-mremap checks only for UFFD_FEATURE_PAGEFAULT_FLAG_WP before it
runs. With CONFIG_PTE_MARKER_UFFD_WP=n the kernel keeps that feature
but supports write protection on anonymous memory only, so the shmem
and hugetlb cases fail with EINVAL from UFFDIO_REGISTER instead of
skipping. Skip them when UFFD_FEATURE_WP_HUGETLBFS_SHMEM is missing.

Link: https://lore.kernel.org/20261122082020.1255434-1-kaleshsingh@google.com
Link: https://patch.msgid.link/20261122082020.1255434-2-kaleshsingh@google.com
Fixes: b2466bb3b495 ("selftests/mm: introduce uffd-wp-mremap regression test")
Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Cc: Lokesh Gidra <lokeshgidra@google.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>

 tools/testing/selftests/mm/uffd-wp-mremap.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/tools/testing/selftests/mm/uffd-wp-mremap.c~selftests-mm-uffd-wp-mremap-skip-unsupported-shmem-and-hugetlb-cases
+++ a/tools/testing/selftests/mm/uffd-wp-mremap.c
@@ -18,15 +18,14 @@ static int nr_thpsizes;
 static unsigned long thpsizes[20];
 static int nr_hugetlbsizes;
 static unsigned long hugetlbsizes[10];
+static uint64_t uffd_features;
 
 static void check_uffd_wp_feature_supported(void)
 {
-	uint64_t features = 0;
-
-	if (uffd_get_features(&features))
+	if (uffd_get_features(&uffd_features))
 		ksft_exit_skip("failed to get available features (%d)\n", errno);
 
-	if (!(features & UFFD_FEATURE_PAGEFAULT_FLAG_WP))
+	if (!(uffd_features & UFFD_FEATURE_PAGEFAULT_FLAG_WP))
 		ksft_exit_skip("uffd-wp feature not supported\n");
 }
 
@@ -180,6 +179,12 @@ static void test_one_folio(uffd_global_t
 				swapout ? "true" : "false",
 				hugetlb ? "true" : "false");
 
+	if ((!private || hugetlb) &&
+	    !(uffd_features & UFFD_FEATURE_WP_HUGETLBFS_SHMEM)) {
+		ksft_test_result_skip("uffd-wp on shmem and hugetlbfs is not supported\n");
+		return;
+	}
+
 	/* Allocate a folio of required size and type. */
 	mem = alloc_one_folio(size, private, hugetlb);
 	if (!mem) {
_

Patches currently in -mm which might be from kaleshsingh@google.com are


