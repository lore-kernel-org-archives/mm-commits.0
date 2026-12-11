Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953111;
	b=epVDxY9BxM6QcpzX05rtu2M2US7xQMwoh5JtS4gMz6ilwVKYUSSJbuEGRi8+QuR+B+se
	 QToI6w4Ybj+1pT+/ozijc1RT/zeEb+LbFStQhi6lu2t7lZDfYw2ip+KmZrY4Vz9WUwMvh
	 J+bzrTWKd578gG9R9xjxvb3nOMFuxFQtQaWNqE2QKDy2YvW29ZOziaQIbNxBEo6Rh4pwJ
	 6PWvjg8WxYq4aSSBQVnKcnJaI7oMP94LKtQCANGbXUMhzKLQCw1VaGGTxjTXvLEu00r+U
	 j6SuOej7QqCaaDCExtZIeAo14SV+O89w8oRT+SqcS7tBvmap1mXJDeVq/AdJvYhxTfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953111;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QbecCFGpKPQVl+fWZeyY1nHR3tupAbdj8JK+peY2AcU=;
	b=qSsqD5vcZZrN18YH5OEnoSz2TXV8quWYffsK9zfispZqEnX1HdyfjSBBvEcwb025mC3M
	 oiIAycACXx+faWFNHm+/q6hBgkLCfKxhMCsUSlG3Rcoz8+wk5vXvI7ztntm5yOjw/cB6t
	 enjvkhnmlOFi9ZEepbRrtkq2P22iwnP0OQY7FN6yWs2R4ZUfYbAjz0ASBAE1HzO3ArIrX
	 3bULaTtcdIt2oyxbmxKqz8l4lIL3fhuDyhYHq0SbPmxJOHGx/SeH/yXSYhvg9c0a8qipz
	 St5rSlMdkUtofP37KgLvvRHUg9T+pGW3NfOzmRw18C08YcVLWfyqLvewNcezWRLHw3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ylUJFdXN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB7E606A31D
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 01:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ylUJFdXN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119D81F0093B;
	Fri, 11 Dec 2026 01:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796953111;
	bh=QbecCFGpKPQVl+fWZeyY1nHR3tupAbdj8JK+peY2AcU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ylUJFdXNXieZCglFN5ISBzzqoF1z5hVAFNlAb8JpgWkvqkC6HsDmR2Zsg1JQw1i9p
	 36DS2FIIr/K6RT0RkcS2u9DfA7k2NeSxeQj7eMYwbu2+YbH68wUsd3jnqUmY+IyG4u
	 xYOuZZpKg5/P9g6KmJpZlx3B9C1FtGnbIf19l5ho=
Date: Thu, 10 Dec 2026 17:38:30 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shuah@kernel.org,
	shakeel.butt@linux.dev,rppt@linux.vnet.ibm.com,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,hannes@cmpxchg.org,
	haifeng.xu@shopee.com,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-3-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-3-2b322c75c4d8@kylinos.cn>
Subject: + selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client.patch added to mm-unstable branch
Message-Id: <20261211013831.119D81F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests: cgroup: check the initial memory.current read in tcp_client()
has been added to the -mm mm-unstable branch.  Its filename is
     selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client.patch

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
Subject: selftests: cgroup: check the initial memory.current read in tcp_client()
Date: Fri, 11 Dec 2026 09:24:01 +0800

tcp_client() stores the result of cg_read_long(cgroup,
"memory.current") in the local variable allocated without checking
it. cg_read_long() returns -1 on a failed read, and that value is
then used as the baseline in "current - allocated", which becomes
current + 1 and shifts the socket accounting comparison by one byte.

Bail out with KSFT_FAIL if the baseline could not be read.

Link: https://patch.msgid.link/20261211-for-selftests-cgroup-v2-3-2b322c75c4d8@kylinos.cn
Fixes: 3360cd30a4c5 ("selftests: cgroup: fix unexpected failure on test_memcg_sock")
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

 tools/testing/selftests/cgroup/test_memcontrol.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/tools/testing/selftests/cgroup/test_memcontrol.c~selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client
+++ a/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1342,6 +1342,9 @@ static int tcp_client(const char *cgroup
 	long allocated;
 
 	allocated = cg_read_long(cgroup, "memory.current");
+	if (allocated < 0)
+		return KSFT_FAIL;
+
 	snprintf(servport, sizeof(servport), "%hd", port);
 	ret = getaddrinfo(server, servport, NULL, &ai);
 	if (ret)
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch
selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks.patch
selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server.patch
selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client.patch
selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

