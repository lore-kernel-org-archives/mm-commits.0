Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065639;
	b=4nyVLpUe1uswAui7U3R+fUR5WPsbxUVCZnfiddqTVd6PoxJFE6AEZrng5X1RIIjTGkTZ
	 ZMKMon3PA9He8aDCeiEIIQW1WwYYfgzzNGRnMoajcLIWKsT41kwZu7w1OsncradVIKfFn
	 21vZDgIkRPog3LxgFXz/f10j0SK6pZ5ODhThqXVDxbJ0wmVK4ols9KjCfZjqGpRajA5sw
	 wNyWZDZLWjLXXIIRXpLJjg4gIFpjxO+b+Knxu1oLbAdU/n88TPmPyfvaQTtr+d41fy60u
	 MN6FY5ooSPVQfpmfhkzSoDAPbmusVWyjCggKLpvUOafrTwfN5kOFZ8gFG7kLBvLqaLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065639;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zQdiSn6+niwhOBgwqHxd1JtvATls17uUTFFz4VP1EJI=;
	b=WtP/8eqfui6Ef3FEs1rUaFIVjLnQtuqt59laemPpaE8kE2fn99F2TFmVD+Km00Zs7/JM
	 nWj5B+MA/dgtZrgP30katytCdXqXo1G6tavcP4H46jL/j0OWYLR/YVqO1xYxNvr9FXOxZ
	 UFuSsIDI4//AXk+jXXy/AjoHV0u4KHSw5YGkFLetODF/JMTw3iaOqmsQapAiWS7emuBxV
	 4BomsSym7s79iQINOGkFUAJYw0wdvRxQidGpY5iUkzPc5L3x3B+/xN2PMXWivQmxHC4+D
	 t3yoB8u5mtUQBHU8uoQU4Q2UmYCeW7/vFyJ5S8EiI4KkvzY2KbRvhu/sZi8oBHm+xAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D21Dtqpj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02695606A32D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D21Dtqpj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF02A1F01562;
	Sat, 12 Dec 2026 08:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065638;
	bh=zQdiSn6+niwhOBgwqHxd1JtvATls17uUTFFz4VP1EJI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=D21Dtqpj8RjyuhiwJGKMZQ/8LokaK/sFprewMUro+x3iDz+IptUSm5Ih4WJECk3rv
	 CXxmMq8/++ShrQFrTvP1dD4K09X/Gr9Mij4rrWNfRrQR34Umim7aJM7SkZ0G+4UJsE
	 2sEEg6mjjoWVJ6WXPL6UVGSZNDREFQ9xqYSHAUfc=
Date: Sat, 12 Dec 2026 00:53:58 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shuah@kernel.org,
	shakeel.butt@linux.dev,rppt@linux.vnet.ibm.com,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,hannes@cmpxchg.org,
	haifeng.xu@shopee.com,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-4-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-4-2b322c75c4d8@kylinos.cn>
Subject: [merged mm-stable] selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client.patch removed from -mm tree
Message-Id: <20261212085358.BF02A1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests: cgroup: don't report success when socket() fails in tcp_client()
has been removed from the -mm tree.  Its filename was
     selftests-cgroup-dont-report-success-when-socket-fails-in-tcp_client.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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

mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

