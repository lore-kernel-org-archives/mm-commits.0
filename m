Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953113;
	b=UXt3mY/L44cT+ceQoc7yVORy2rWoa9eBH8BWEtKNVwXYwlZI8V3u++eClWB5Wp9tHkPb
	 rgmk99Y3Mh0ZviHsGCh8dOfkai6H95PunL0vLqmWfzViGKKDMX9PvCNaurlxmB3CX+G+h
	 sXpmQ6EKx1R57oAW9U9/K2cqHwibUHonPUYZOIB4yAuyST1eSVscTc2zP8Qdymb8GzJ/q
	 O6SEX7C720dKHPZBsz9v6yIAg4HnPA742pjve11nMoL5SeTr7evtjYkkxpdOmWet49rPw
	 YI12jiyEOPuPibSsuDDZnn4MWIAe1GAxpNhHkqwBo2EXi2jKsDr+6r4U2bmXFUbmpCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953113;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hbxE2CAC2I6tiKzPq+rRwO9FcPcGnryIE/qecqjSVI4=;
	b=Ex+tbFw+HLAU2k8UfsxUX2Y5xaA8YtH2nLaMnoESH56NVCm6KH5V37PVcn8A+OgsKIwc
	 s45ocMdNytIaBft4dlKVuW78IBpA6Z5rli5v0kapVfPHse9SoR4ifPHUwg2TRGcS3ddUM
	 EmnK2KNPyK4yDGsQvoV2F+B69r96zU+bR9kGR/skRONNZiqmnJEmOHUFeomuZIKHA85ep
	 Bzwrk2vJr9tExTe/1DML0b3OW/AugJtuwAu2IT/t9/XHnH9RJANRh19hOwTNQnjk3yoD6
	 ZNDNR0mu9cOE8gixAI5R2+LlNKsmVOtemaKNeSeDpXRb21L38CzUd1GuuEBrRJPsH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="ZtGhbTj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C018B606A31A
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 01:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZtGhbTj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0131F0092B;
	Fri, 11 Dec 2026 01:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796953113;
	bh=hbxE2CAC2I6tiKzPq+rRwO9FcPcGnryIE/qecqjSVI4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZtGhbTj/sT+e5wSJeW0n2TLSeftzhTT2WjBscQR54ei+JNyR0HdiBmypjTnUN7ofX
	 /Lzc0QNAzpsS43pRDlsTrUuuBwu1t+3cnsU6QDHS4uCZWw8Y1NTawVXE+bkyY6m/vL
	 6X8kqErm+vXk3V+Me5A7UgReUkscA1cF6AphpMos=
Date: Thu, 10 Dec 2026 17:38:32 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shuah@kernel.org,
	shakeel.butt@linux.dev,rppt@linux.vnet.ibm.com,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,hannes@cmpxchg.org,
	haifeng.xu@shopee.com,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-4-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-4-2b322c75c4d8@kylinos.cn>
Subject: + selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client.patch added to mm-unstable branch
Message-Id: <20261211013833.4E0131F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests: cgroup: don't report success when socket() fails in tcp_client()
has been added to the -mm mm-unstable branch.  Its filename is
     selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client.patch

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
Subject: selftests: cgroup: don't report success when socket() fails in tcp_client()
Date: Fri, 11 Dec 2026 09:24:02 +0800

getaddrinfo() returns 0 on success, so ret is still 0 (KSFT_PASS) when
tcp_client() continues with socket(). If socket() then fails, the
function jumps to free_ainfo and returns that value, so a failed
connection attempt is reported as KSFT_PASS. test_memcg_sock() then
trusts the result and calls waitpid() on a server that is still blocked
in accept(), which hangs the test indefinitely.

Reset ret to KSFT_FAIL right after getaddrinfo() returns 0, so a
socket() failure is no longer reported as success.

Link: https://patch.msgid.link/20261211-for-selftests-cgroup-v2-4-2b322c75c4d8@kylinos.cn
Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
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

 tools/testing/selftests/cgroup/test_memcontrol.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/tools/testing/selftests/cgroup/test_memcontrol.c~selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client
+++ a/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1350,6 +1350,8 @@ static int tcp_client(const char *cgroup
 	if (ret)
 		return ret;
 
+	ret = KSFT_FAIL;
+
 	sk = socket(ai->ai_family, ai->ai_socktype, ai->ai_protocol);
 	if (sk < 0)
 		goto free_ainfo;
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch
selftests-cgroup-fix-unsigned-comparison-in-the-50m-charge-checks.patch
selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server.patch
selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client.patch
selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

