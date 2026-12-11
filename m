Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953109;
	b=TJlBDm/5oQIrW3h+2FgACw+jwY0AtGzIgGbCJEtCn4i8T1WmYFIOIzYVMN2f8DFgUfIK
	 DCiyAFDvrFRGp/LP9qrRLTlhFMpaYYcJJpdSHyH3gMsGKePFLczo/ig8QznJfCTU+KHyg
	 g7Y79eqGTm1dl4/zMN7a3sb9vQdPhLyN6yygAS/hVAiiz4UFLD1LGAvvtG5B0LuBoDGvi
	 WvtA9w8dgQBCcaj9+yYS8FaSSAECm6qfNOJcOiKtiMcyiplH3PTFtq97O5ZCzftEd1wA3
	 Cqlxj1y9FKmpiDqfQBPKk8TWDjm03qtCLnB7847H+iOqUG0x7VZcbMlJjGMaMoQkcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953109;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5MdCGlcAC79mYmqZ5iYZDVIHQRYTwGEJfd3HSZkEt0w=;
	b=JyIBOBdN2xF3imrp0EBrNjPdM9iUOJ8QBWDRyQCXX94mVJTbKfi+4OWw8+ZjA+D7DIAl
	 76iKOA6PY7P4b3GEiBx0mt626CEGQ9iIZCAQ71gZejP/ScGS85RW1SVyrqt+2mj/Np6/M
	 p9GhN6izuDudEGE3GqImOvp0jW/S7fL04NYQj1T71ib/4DtSqUn5YENfteJvLNZrAPDl7
	 qRxr6efPrDnOqn1bBK13/IYN4x+ZwYXuaGb6mYDchJfNk2MTap/OJWCfZbvhBGLLSV6hb
	 gKlnWG3m0z/J2iqPdLbM8haSfbYSp47r7L2ccBqvPP6r0LNce7e0P8FV6oZiSgb8GQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ngo3JrKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C06606A331
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 01:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ngo3JrKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE0DD1F0093B;
	Fri, 11 Dec 2026 01:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796953108;
	bh=5MdCGlcAC79mYmqZ5iYZDVIHQRYTwGEJfd3HSZkEt0w=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ngo3JrKkCmJT4BZndIL+HRM9+fAds1PHrg+JUx5+fB+tTNPzZmkDV6hWSnOcb3AsH
	 Yvu6f9Ri542mLoEne8FVCLhbPc29EOjVw+DUbXjkzzH/c2rAmLu7XqAHm0pduy85+d
	 PteMhQPh53Y95roRKuAmTrTazyNSqu4uRkHro4hA=
Date: Thu, 10 Dec 2026 17:38:28 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shuah@kernel.org,
	shakeel.butt@linux.dev,rppt@linux.vnet.ibm.com,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,hannes@cmpxchg.org,
	haifeng.xu@shopee.com,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
Subject: + selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server.patch added to mm-unstable branch
Message-Id: <20261211013828.CE0DD1F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
has been added to the -mm mm-unstable branch.  Its filename is
     selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server.patch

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
Subject: selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
Date: Fri, 11 Dec 2026 09:24:00 +0800

tcp_server() declares a 1 MiB stack buffer inside its write loop and
hands it to write() without initializing it. tcp_client() throws the
received data away, but write() still copies the whole buffer to the
socket, so whatever the process left on its stack is sent to the peer,
and Valgrind reports the write() as using uninitialized memory.

The payload is irrelevant; use a zero filled buffer instead, which also
moves the 1 MiB buffer out of the function's stack frame.

Link: https://patch.msgid.link/20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn
Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Tejun Heo <tj@kernel.org>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Mike Rapoport <rppt@linux.vnet.ibm.com>
Cc: Haifeng Xu <haifeng.xu@shopee.com>

 tools/testing/selftests/cgroup/test_memcontrol.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/cgroup/test_memcontrol.c~selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server
+++ a/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1315,7 +1315,7 @@ static int tcp_server(const char *cgroup
 
 	ret = -1;
 	for (;;) {
-		uint8_t buf[0x100000];
+		static uint8_t buf[0x100000];
 
 		if (write(client_sk, buf, sizeof(buf)) <= 0) {
 			if (errno == ECONNRESET)
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch
selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks.patch
selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server.patch
selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client.patch
selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

