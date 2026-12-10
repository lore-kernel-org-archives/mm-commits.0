Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942542;
	b=z0ilplSbZ62Ny3RuqOr+UP1ZXExmyZMTNwP8mocsxfmdbR3PbsAhZIW4YkfsDBxIhKRc
	 mIrKj4BWKwZrcIfHSWrR6u2F0mOvFWiQRWdnC5on9es3zIAZDjBLKBCaZatcgWbvluFLE
	 q3HZQ3MMUTLyACa9FcBJxFU/XI6mijq8twWxPJ/WhA5errU+zgi3KkaiFKUUMxM76zgBO
	 zp8V+mv1OOjxRIwaPE0+NbIVAiQG+KIq1cF7ai5RIwNTUaZ9Q7aLLlFUdQICCZsj3fY24
	 huDmc1cdnLMzQnqgMFyO0LW2/MmS238boKX7S4BiinWdw8Qht7glh0r8698H6u7pOBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942542;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1EqjPkBa0pR5GKG0H8vgr295xNukUWbkVUbCPYSvGF0=;
	b=m7WCTKQst/qptEOWNsluVfXHZNXzYmAj3AvONqzbbhh4/Kw8nkV9gEzJIXExxvmtRCpT
	 PbJgkqvAReMmie6VrgNCp+tZpjSx3KbPEbqXGV/B3fmROOLDPqgCum9LZKDQTI/p+hvxG
	 HZcx3Vja2tGyg3ICJoZB1CG+OPysOV08keUVA7YkyxajY4oSJsAFY9svdxCbwi90GB9Tn
	 UcAPYNLnGc/XNc0+JbuKh+UWNZvxuKoTPSKRrJmVUyNp1Pbo/oQpfWRu/E2Y+AYqCEvgy
	 gq1i/cdOLHBP4hV3XZ1BRMCaGXULKQtii8aoN2B5Cxp/jsBMrArkAiAuEriYnu3C2Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=peOH7+8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B357A606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=peOH7+8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36BD01F0092B;
	Thu, 10 Dec 2026 22:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942542;
	bh=1EqjPkBa0pR5GKG0H8vgr295xNukUWbkVUbCPYSvGF0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=peOH7+8me9lUFgm11LNFz1cqRa6hGtlQqal0iWBzPeGjRLk22yB/S7KU9F5tqkmTr
	 g1rJHVMfh6rxmSxSm8+HGRBIikoujP2ZUB6fRjuTjt0FysycBPaeJlEa76nx+U/nSS
	 GDNsQ0gKuJBPXeIMfUNM1ik3LP3JmflSDp3q9l+I=
Date: Thu, 10 Dec 2026 14:42:21 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shuah@kernel.org,ryan.roberts@arm.com,rppt@kernel.org,peterx@redhat.com,
	mhocko@suse.com,lokeshgidra@google.com,ljs@kernel.org,liam@infradead.org,
	david@kernel.org,kaleshsingh@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261122082020.1255434-3-kaleshsingh@google.com>
References: <20261122082020.1255434-3-kaleshsingh@google.com>
Subject: [merged mm-stable] selftests-mm-uffd-unit-tests-filter-required-features-per-memory-type.patch removed from -mm tree
Message-Id: <20261210224222.36BD01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: uffd-unit-tests: filter required features per memory type
has been removed from the -mm tree.  Its filename was
     selftests-mm-uffd-unit-tests-filter-required-features-per-memory-type.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kalesh Singh <kaleshsingh@google.com>
Subject: selftests/mm: uffd-unit-tests: filter required features per memory type
Date: Sun, 22 Nov 2026 08:20:18 +0000

CONFIG_PTE_MARKER_UFFD_WP defaults to y but can be turned off, and
userfaultfd write protection then works only on anonymous memory.  The
kernel still reports UFFD_FEATURE_PAGEFAULT_FLAG_WP but no longer
UFFD_FEATURE_WP_HUGETLBFS_SHMEM.

uffd-unit-tests checks a test's whole feature mask for every memory type,
so the tests that run on all memory types and require
UFFD_FEATURE_WP_HUGETLBFS_SHMEM (register-ioctls, the wp-fork tests,
rwp-wp-exclusive, sigbus-wp and events-wp) skip their anonymous runs too. 
Check and request only the features that apply to the memory type under
test, and make minor-wp require UFFD_FEATURE_WP_HUGETLBFS_SHMEM, as it
write-protects shmem and hugetlbfs.

Link: https://patch.msgid.link/20261122082020.1255434-3-kaleshsingh@google.com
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

 tools/testing/selftests/mm/uffd-unit-tests.c |   42 ++++++++++++++---
 1 file changed, 37 insertions(+), 5 deletions(-)

--- a/tools/testing/selftests/mm/uffd-unit-tests.c~selftests-mm-uffd-unit-tests-filter-required-features-per-memory-type
+++ a/tools/testing/selftests/mm/uffd-unit-tests.c
@@ -176,15 +176,44 @@ out:
 }
 
 
-static bool uffd_feature_supported(uffd_test_case_t *test)
+/*
+ * Filter test->uffd_feature_required down to the features needed for @mem_type.
+ * For example, UFFD_FEATURE_WP_HUGETLBFS_SHMEM (gated on
+ * CONFIG_PTE_MARKER_UFFD_WP) only applies to shmem and hugetlbfs, so anonymous
+ * subtests should still run when it is absent.
+ */
+static uint64_t uffd_test_features(const uffd_test_case_t *test,
+				   const mem_type_t *mem_type)
+{
+	const uint64_t shmem = UFFD_FEATURE_MISSING_SHMEM |
+			       UFFD_FEATURE_MINOR_SHMEM;
+	const uint64_t hugetlb = UFFD_FEATURE_MISSING_HUGETLBFS |
+				 UFFD_FEATURE_MINOR_HUGETLBFS;
+	uint64_t features = test->uffd_feature_required;
+
+	switch (mem_type->mem_flag) {
+	case MEM_ANON:
+		return features & ~(shmem | hugetlb |
+				    UFFD_FEATURE_WP_HUGETLBFS_SHMEM);
+	case MEM_SHMEM:
+	case MEM_SHMEM_PRIVATE:
+		return features & ~hugetlb;
+	case MEM_HUGETLB:
+	case MEM_HUGETLB_PRIVATE:
+		return features & ~shmem;
+	default:
+		return features;
+	}
+}
+
+static bool uffd_feature_supported(uint64_t required)
 {
 	uint64_t features;
 
 	if (uffd_get_features(&features))
 		return false;
 
-	return (features & test->uffd_feature_required) ==
-	    test->uffd_feature_required;
+	return (features & required) == required;
 }
 
 static int pagemap_open(void)
@@ -2742,6 +2771,7 @@ uffd_test_case_t uffd_tests[] = {
 		.uffd_feature_required =
 		UFFD_FEATURE_MINOR_HUGETLBFS | UFFD_FEATURE_MINOR_SHMEM |
 		UFFD_FEATURE_PAGEFAULT_FLAG_WP |
+		UFFD_FEATURE_WP_HUGETLBFS_SHMEM |
 		/*
 		 * HACK: here we leveraged WP_UNPOPULATED to detect whether
 		 * minor mode supports wr-protect.  There's no feature flag
@@ -2961,6 +2991,7 @@ int main(int argc, char *argv[])
 	mem_type_t *mem_type;
 	uffd_test_args_t args;
 	const char *errmsg;
+	uint64_t features;
 	int i, j, opt;
 
 	while ((opt = getopt(argc, argv, "f:hl")) != -1) {
@@ -3036,11 +3067,12 @@ int main(int argc, char *argv[])
 			/* Initialize test arguments */
 			args.mem_type = mem_type;
 
-			if (!uffd_feature_supported(test)) {
+			features = uffd_test_features(test, mem_type);
+			if (!uffd_feature_supported(features)) {
 				uffd_test_skip("feature missing");
 				continue;
 			}
-			if (uffd_test_ctx_init(&gopts, test->uffd_feature_required, &errmsg)) {
+			if (uffd_test_ctx_init(&gopts, features, &errmsg)) {
 				uffd_test_skip(errmsg);
 				continue;
 			}
_

Patches currently in -mm which might be from kaleshsingh@google.com are


