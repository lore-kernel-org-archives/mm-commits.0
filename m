Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065636;
	b=vPwwrzt/kZ8YHmHr7m2vENc9LwCqqp56VLE7xLKJ5bKFqmCz6heyxuySChRpX7Gxf/gi
	 9GKm+7UAvuFvdIIQrfrVc9rS/iAIDtwr394tJvzdXNNuyRUJb2qfxOysgdDwt2P65wws7
	 SXL9B9aUaT1sQT3iKrfN4jN1TZ9iz2HDwgIJbgTlSoQDC1iVBx1hQPn4sEKY5lEb9W3Qo
	 I6VxT8cMn8f78+R4aU94GhOFLBaigzkTpEINJJkZtAaSJlP59EWtiXfxvEeQ2ewkydcdf
	 hP875lv5BhTJzhqn7bie/Xkr00lLB27XDcKo01XEVme0tuYm2HiQQ3joA1xOQMKD07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065636;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=GFjnMHZfFqV0WKMz3Ad8zPPlq5RMr946d/1U0I3FeFs=;
	b=03dpT9MDiJdvJKl8m2/TVsy84cC9S1kfZH21NnyUDiCb/6xfLnp2BIFdcMUbjKt5ZUNm
	 4OwXkKhyp5P4sP1LHDskI8kExFB0YPf9nVfGywL4Q0QB6amt2lQK5qIw0ge8dg0gsOGn5
	 Nuk4owl20ulBYXhDSzRaeBIju3H/n/0qE/6Wu0WUWkQA83SBfI2rFXwbQqgZWMfQYCHJm
	 mhU6Cqxj3/JLcwazBMSurHlXYxLMqoBJwCLO0jGxm/Z0mrNZh0THjsR6P1/a2MHwKFDUH
	 d9PluhU6FKecN3z31moLFllqkmcKgjfzjZHwYE2oEjqYrbwz5clEWtBaiOiQIlXFkqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=avHkdKw1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAE0606A699
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=avHkdKw1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C891F00936;
	Sat, 12 Dec 2026 08:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065636;
	bh=GFjnMHZfFqV0WKMz3Ad8zPPlq5RMr946d/1U0I3FeFs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=avHkdKw16lYmYejaVwsGw7DTxmiTdvJyEUSkYrp0QGcyYFe1LOTPdzPtp5uzacyY1
	 ZkKFzoaIlzL6spnGDIxOE9A71b/d+EJ03sLvjgV+7+qaD5H/ujZkHmz+KuQ4JOeysz
	 MMh077pYMHjXSIkAqzUJT+ovD0wfnwZDyjgV8TJU=
Date: Sat, 12 Dec 2026 00:53:56 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shuah@kernel.org,
	shakeel.butt@linux.dev,rppt@linux.vnet.ibm.com,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,hannes@cmpxchg.org,
	haifeng.xu@shopee.com,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
Subject: [merged mm-stable] selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server.patch removed from -mm tree
Message-Id: <20261212085356.67C891F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
has been removed from the -mm tree.  Its filename was
     selftests-cgroup-stop-sending-uninitialized-stack-memory-in-tcp_server.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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

mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

