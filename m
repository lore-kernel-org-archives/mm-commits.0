Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953106;
	b=lFygCqVjsAXtgX5k/Wfd/KNMpwVZ0936DWUCqTAVl69M7Gl8plAZ+ZSlbEqbAS8DcrjB
	 2tRK8zNbpdl+0eCgKwHFtYRpXb3+/gJbdaI3/F50q4SMI4bb0SoiD2/qXfDyh6UxqyzX2
	 guPz9SbfE30joSukIoXod+3POqCKoyq6mAULoN8dybNzXz7kCD+YEagtpBphBALegokjs
	 JVvocH/8KvwpF3slF8dqXyGbBmULhYqUJrCXwWPYZZnT6DU4adboQndVRshbfe1xHWy/p
	 wsr+UJ/JPXxi9unUXxgEMraA5XEOTFHFK9U5npZUV2Hy4DcW7tBzh2tPk8DGP2F+Ovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953106;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7r/K26z7DFQ7/rOH4Uj5gt1JCM1d0HWMP2FrtRe3J2g=;
	b=cMCdkQSlxFqIl4Q2i+UXOJXpJBBw8dppFiKbMt40SZCnryApBLzFzY3PsWuiDDJhKdiQ
	 rZfIhIr9XvepWigEmJGkcyLtemO+y+djMrRRqxjwe5aDnUDRcK8MiVYFzcPyai8Q5tBSW
	 KnKnBYuvDP4wRj8RKphPME3MBTzbwF7RBWsjHXvGF7lEwGjnH89gNfKTce5N2xY1Q6Tym
	 kv/byn0dcGfS5O2uKv4lZdA6EwtQwWEn8k/h3B5IEAA0/kPPw4b+X6wwNXu82LBZJv8Ir
	 bW0SDwCH9Byrq/TSbXxPE3+wiZGauAe0+GXGQRGbYcL9UFwcKWvcnK9bvatmJWh/8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fwq6G+gq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D3E606A31D
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 01:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fwq6G+gq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F36A1F0092B;
	Fri, 11 Dec 2026 01:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796953106;
	bh=7r/K26z7DFQ7/rOH4Uj5gt1JCM1d0HWMP2FrtRe3J2g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fwq6G+gqwzJiekOo8f3UXRXNVXWgXjoLtNzGuScubbMa+LMaAC20LKhhIqUIZN1ho
	 GUBAiZskrW5iED08xz0HsmvmihctOg9VdsCMovtTBZKVgXyTjvDlSuv0gAYEEbtsUg
	 RkMIJOehO5F74km/g8PM3IEYmSvXy09rPHwzNMgM=
Date: Thu, 10 Dec 2026 17:38:26 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shuah@kernel.org,
	shakeel.butt@linux.dev,rppt@linux.vnet.ibm.com,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,hannes@cmpxchg.org,
	haifeng.xu@shopee.com,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-1-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-1-2b322c75c4d8@kylinos.cn>
Subject: + selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks.patch added to mm-unstable branch
Message-Id: <20261211013826.8F36A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests: cgroup: fix unsigned comparison in the 50M charge checks
has been added to the -mm mm-unstable branch.  Its filename is
     selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks.patch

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

hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch
selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks.patch
selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server.patch
selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client.patch
selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

