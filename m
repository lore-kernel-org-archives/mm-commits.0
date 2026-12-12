Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065635;
	b=Ckd35p8O1qrNT4ovK3ni+Wj0W4goEDqDADxbgP64nk/nEP/2O6uxNgBEMr4xh+Q1E6Su
	 t9Gp5EAzEqEYbCwPAc4/NUxx2MRwg5GhPHGlF7yC5VuyeP68Xh3h0RgjxvJOhxFoxkm3r
	 ffWhAe+FffdwFc8Jd8A3vRmghZwYSsdBrwkar42Z6ysCHjzwvS3kJLeqCFvolZMgJfPol
	 vVqgVnTvzYhc301wDn0UPvcPSEvUwy6OQxQj8MIaHg5LRQA167dsZs4jlFfAAdJJf2dVk
	 6FFPJ9Z1AQ712/5NcHOcqvrz+qkFQ/RA+JYpYr7YhTc08DcNYfCoi4uC3hH8x8h7sSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065635;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nH8VnUxCJlm6hB6H48J6I59kKoEkuzPfIuHJlI5EpBo=;
	b=BkzhPQl/GRKceEbBx2ZCOwAvcC1kqH03CwnCtbi2eUnBpgxsjONYG7Qw9Y4T2liC+1j3
	 F77yfi8YIPEhFyC9pWc0Yr8NcAdtdKXXgYHvfqsKgcyHfB7wuvJmMgrrBVNpSDa27NdoX
	 v3raYfQRdbvgRcvAsiWs19P3oRAQCIivcae7aZfejLCZL9MRBFOUm+oK83+uhcpGxRnie
	 3FL1SO5dwMfQ/w5Iu4LU4pdCVV0U8WAB06+XTzlDm2sxWTr0/eY/0TAx79YcE7V0JPZ2B
	 ONhHCT0WSIUU/TRXF87tiGpbcxsuVI+yYE0wBeKB9xzIsK+E30+TN0fqF1Ozt4c4nmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Iphi2qxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BEC606A33F
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Iphi2qxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5AE1F01562;
	Sat, 12 Dec 2026 08:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065635;
	bh=nH8VnUxCJlm6hB6H48J6I59kKoEkuzPfIuHJlI5EpBo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Iphi2qxPeqRWTsZMW1yqHKbEbW64DqwB6cybgYXGaeV8jf086S4C9kgGGRWAcmZdQ
	 SGdKcV3gO0z8On5ocRQgo96TfQsBIviZMuxBpMO642CGUuFomFvAu71Dlf6dROL1UO
	 0RzzkVdxzKXJ+Gz/caucp7ddA835zpeFs8qZ3GG8=
Date: Sat, 12 Dec 2026 00:53:54 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shuah@kernel.org,
	shakeel.butt@linux.dev,rppt@linux.vnet.ibm.com,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,hannes@cmpxchg.org,
	haifeng.xu@shopee.com,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-1-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-1-2b322c75c4d8@kylinos.cn>
Subject: [merged mm-stable] selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks.patch removed from -mm tree
Message-Id: <20261212085355.3B5AE1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests: cgroup: fix unsigned comparison in the 50M charge checks
has been removed from the -mm tree.  Its filename was
     selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: selftests: cgroup: fix unsigned comparison in the 50M charge checks
Date: Fri, 11 Dec 2026 09:23:59 +0800

Patch series "selftests: cgroup: fix error handling in test_memcontrol",
v2.

This series fixes error-handling bugs in test_memcontrol.c. When a
read or a syscall fails, the error is lost and the test reports a
pass, hangs instead of failing, or fails for the wrong reason. No
test expectation is changed.


This patch (of 4):

alloc_anon_50M_check() and alloc_pagecache_50M_check() compare the
signed long value returned by cg_read_long() against size, which is a
size_t. The usual arithmetic conversions turn the comparison into an
unsigned one, so a failed read (cg_read_long() returns -1) is promoted
to ULONG_MAX and the "current < size" check is bypassed. The test then
compares the charge against an invalid value and fails for the wrong
reason.

Keep the comparison signed so a read error takes the cleanup path.

Link: https://lore.kernel.org/20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn
Link: https://patch.msgid.link/20261211-for-selftests-cgroup-v2-1-2b322c75c4d8@kylinos.cn
Fixes: 84092dbcf901 ("selftests: cgroup: add memory controller self-tests")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Mike Rapoport <rppt@linux.vnet.ibm.com>
Cc: Haifeng Xu <haifeng.xu@shopee.com>

 tools/testing/selftests/cgroup/test_memcontrol.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/tools/testing/selftests/cgroup/test_memcontrol.c~selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks
+++ a/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -203,7 +203,7 @@ static int alloc_anon_50M_check(const ch
 		return -1;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	if (!values_close(size, current, 3))
@@ -237,7 +237,7 @@ static int alloc_pagecache_50M_check(con
 		goto cleanup;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	file = cg_read_key_long(cgroup, "memory.stat", "file ");
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

