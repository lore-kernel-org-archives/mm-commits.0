Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795095;
	b=kJoZW+kNXcmW/G7N8y9XS2Xj7/hZLqT6nDq4gt6Bw/r9Th3CQnYwrB9i97ibGvYARbDV
	 JpQrROVjHYDB8uegJm0GRzGREX0izVjc2fS0nwDXfKT1pIAMFznfF2fPZLl8y1McWKcnS
	 m+YIGad8k/GCQlVhnXLW9xlegzVHHyhxd1yNZbkbPUjyDOzNX5LY9lycIhjwhTDpEAo4w
	 EpWo0GgzzLdME/LFKdE7YrZ9qR1yoZ2WtIxBJ4TrRPBoztVGe34dNzR2s3dAFkJFmrsR3
	 ZRXvMECTS0vaqGvKDnj5qm8ovh8I9iERCeS/oGoUqrlej0ZmS9JFABrMr0qEcMZpo5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795095;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7zSH7D5JybPj1YdPRdnTIjIDfD/ah6Yy8EICT1nUEl8=;
	b=ABXVEIzoF2KdGdZ27B8Z6G1cPahr5NBHj2wg+qVAHesBvhUM/P7YaC28SevxTE1/1jE0
	 UQwGI934Eb7/i2w8xjkWOkGRSZK6lr50j3kNtdju1Caw9qyLE0Bge4xPqizQSMT6d7Pf7
	 8HNWyiBQnc2UX6oEeinCl8TOq6jakK4dRe4I2cBndwKLqxvLYCBwe3g9ZUfQY9byLiSYe
	 PYun/xCL0075sJfEot0M2bXAwn+2wSSSu+4DlYRAXcetGHnojQGK1NgRLNRYsygSJn136
	 micu2eAyjaymeU+meLby9K27HkT8aTobnGoi6gTVRE5xB470lwIoy9W1dSPIET4LG2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=K2oYb9rG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FB9606A334
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=K2oYb9rG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF06B1F0092B;
	Wed,  9 Dec 2026 05:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795094;
	bh=7zSH7D5JybPj1YdPRdnTIjIDfD/ah6Yy8EICT1nUEl8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=K2oYb9rGcVTOqDI6cHWkuCKvacBjrwRcLtLRLvpJ4RJp93h1fAvkYh66ZqHWHUWNH
	 cgymaRHNefA3XVq+3xZ5GFbAxUbBZzL1it2D/cxAXOZpx3h7xJiLG3N/b5fJnN/iT1
	 J7OdoUkT3MLUtSYI6HdFboNnkHA4g1uoJ9OTM60o=
Date: Tue, 08 Dec 2026 21:44:54 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,usama.anjum@arm.com,
	tglx@kernel.org,surenb@google.com,shuah@kernel.org,rppt@kernel.org,
	mhocko@suse.com,ljs@kernel.org,lihongfu@kylinos.cn,liam@infradead.org,
	kevin.brodsky@arm.com,joey.gouly@arm.com,david@kernel.org,
	dave.hansen@linux.intel.com,clopez@suse.de,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261106164639.2959195-1-clopez@suse.de>
References: <20261106164639.2959195-1-clopez@suse.de>
Subject: [merged mm-stable] selftests-mm-pkeys-wait-for-the-child-in-become_child.patch removed from -mm tree
Message-Id: <20261209054454.BF06B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: pkeys: wait for the child in become_child()
has been removed from the -mm tree.  Its filename was
     selftests-mm-pkeys-wait-for-the-child-in-become_child.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Carlos López <clopez@suse.de>
Subject: selftests/mm: pkeys: wait for the child in become_child()
Date: Fri,  6 Nov 2026 17:46:39 +0100

become_child() forks during test_pkey_alloc_exhaust() and has the parent
exit, so that the remaining tests run in the child.  However, the test
runner only waits for the original process, so it sees the test finish
early with a success status while the remaining tests keep running in the
background.  Failures after the first fork are thus not reported in the
exit status, and the remaining tests overlap with the next selftest.

Fix this by waiting for the child in the parent and exiting with its
status.  A previous fix avoided waiting, arguing that the parents would
keep holding their resources [1].  Particularly, the parent keeps the
hugetlb reservation of its test memory, so the child runs out of hugetlb
pages after a few iterations.  Avoid this by freeing the test memory
before waiting.

Link: https://patch.msgid.link/20261106164639.2959195-1-clopez@suse.de
Link: https://lore.kernel.org/all/20240419115027.3848958-1-usama.anjum@collabora.com [1]
Fixes: e1812933b17b ("x86/selftests/pkeys: Fork() to check for state being preserved")
Signed-off-by: Carlos López <clopez@suse.de>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kevin Brodsky <kevin.brodsky@arm.com>
Tested-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Joey Gouly <joey.gouly@arm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Dave Hansen <dave.hansen@linux.intel.com>

 tools/testing/selftests/mm/protection_keys.c |   16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

--- a/tools/testing/selftests/mm/protection_keys.c~selftests-mm-pkeys-wait-for-the-child-in-become_child
+++ a/tools/testing/selftests/mm/protection_keys.c
@@ -1009,9 +1009,10 @@ static void test_pkey_syscalls_bad_args(
 	pkey_assert(err);
 }
 
-static void become_child(void)
+static void become_child(int *ptr)
 {
 	pid_t forkret;
+	int status;
 
 	forkret = fork();
 	pkey_assert(forkret >= 0);
@@ -1021,7 +1022,16 @@ static void become_child(void)
 		/* in the child */
 		return;
 	}
-	_exit(0);
+
+	/*
+	 * Wait for the child to finish the tests and pass on its result.
+	 * Free the test memory first, as it may reserve pages from the
+	 * small hugetlb pool that the child needs.
+	 */
+	free_pkey_malloc(ptr);
+	if (waitpid(forkret, &status, 0) != forkret || !WIFEXITED(status))
+		_exit(KSFT_FAIL);
+	_exit(WEXITSTATUS(status));
 }
 
 /* Assumes that all pkeys other than 'pkey' are unallocated */
@@ -1060,7 +1070,7 @@ static void test_pkey_alloc_exhaust(int
 		 * preserved across fork().
 		 */
 		if (i == NR_PKEYS*2)
-			become_child();
+			become_child(ptr);
 	}
 
 	dprintf3("%s()::%d\n", __func__, __LINE__);
_

Patches currently in -mm which might be from clopez@suse.de are


