Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795105;
	b=3e6sIiYn7ENwidsl7X1xx/I12plBHjb5ovWrhRm+lwoL0MIHfGefNoU2YBLNnCgvxAXk
	 HBBNqaXhhXWFW0a6TCRU3yjOC1DHJhSc5MJhDE6SLw9g+ZoUXkhiCjxC8foinIu1AYDQt
	 HMTuDqHUUj6X6nAmZCY1BfzfdH6dZ2HsGqQnP/tGQ8vD5aVOgjJ5qo+Nz4ESVHj+NF7Mb
	 IOD6aowdRwkS2TIw7BdMXQ4RCTuI/H0rTNZ7Y6MeB+YW7x8J/JtiQdw4CamfoXSTxEMxL
	 ijzxAIZJ7tbChZiYqmtaIVyB1cXLVVWvI4FhDM3h+9XgzYy1npKjs9O6QRaZXZYC1Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795105;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Pc00A030jlJZvFcmc37SaO85EcsJbWI713IjHVZbiOs=;
	b=OK+Vf2uqzBLFkN+3edbwgEDkUjiAj+ME7tIP6gGzF5rb6PRdOjNNQwh4hsK2SrojflVc
	 VjV8+EUvoFWdDmkSXLd4uLp2xitesbaSAMWu6mYMm9M84RQHCT8RR5vzpSZzkF3j5K2vY
	 o2rNnLgs1JZmffglET5Mu8lwuwD26qM/xrLapY2sCttG8CIEcv40oQ7DAbwQUaemc7UWf
	 NPXgjCxm1jlisDdK15Pb2vmrQCdVZYd/keZ1B7Z8pSXtPw6ZI2xsajVdrf7iHh9xeYuFW
	 t1ZEQIQAIcc4CD4GmwUg3Z1yvzDsPuxmMhgUTmmPoElHusmGEz6FjCuWCDP0wmcKaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bXvEwS18;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C58606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bXvEwS18
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 677691F0092B;
	Wed,  9 Dec 2026 05:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795104;
	bh=Pc00A030jlJZvFcmc37SaO85EcsJbWI713IjHVZbiOs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bXvEwS18+evF3hv0KwmjWSxisVWq4XQRrOBNhVSej8qtr7XPIdPu8mslN0b/KVzJi
	 pgP4mBVGAk+LxXNtWVXV1/uhOpw0eQpgPFAyj67OcAJAfe7AR1PsFAdIp8sC3Zxxul
	 7H0EMXhi7EEeMWwcT7sczdC5i0kNZHQk0vZ0mIvk=
Date: Tue, 08 Dec 2026 21:45:04 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,nphamcs@gmail.com,
	hannes@cmpxchg.org,chengming.zhou@linux.dev,zhangchujun@cmss.chinamobile.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104095315.2326-1-zhangchujun@cmss.chinamobile.com>
References: <20261104095315.2326-1-zhangchujun@cmss.chinamobile.com>
Subject: [merged mm-stable] selftests-cgroup-test_zswap-check-malloc-return-value.patch removed from -mm tree
Message-Id: <20261209054504.677691F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/cgroup: test_zswap: check malloc() return value
has been removed from the -mm tree.  Its filename was
     selftests-cgroup-test_zswap-check-malloc-return-value.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: zhangchujun <zhangchujun@cmss.chinamobile.com>
Subject: selftests/cgroup: test_zswap: check malloc() return value
Date: Wed, 04 Nov 2026 17:53:15 +0800

test_no_invasive_cgroup_shrink() uses zw_allocation immediately after
malloc() without checking for allocation failure.

Check for NULL before accessing the buffer and use the existing cleanup
path to report test failure, matching the handling of wb_allocation later
in the function.

Link: https://patch.msgid.link/20261104095315.2326-1-zhangchujun@cmss.chinamobile.com
Signed-off-by: zhangchujun <zhangchujun@cmss.chinamobile.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Chengming Zhou <chengming.zhou@linux.dev>

 tools/testing/selftests/cgroup/test_zswap.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/tools/testing/selftests/cgroup/test_zswap.c~selftests-cgroup-test_zswap-check-malloc-return-value
+++ a/tools/testing/selftests/cgroup/test_zswap.c
@@ -503,6 +503,8 @@ static int test_no_invasive_cgroup_shrin
 	if (cg_enter_current(zw_group))
 		goto out;
 	zw_allocation = malloc(allocation_size);
+	if (!zw_allocation)
+		goto out;
 	for (int i = 0; i < nr_pages; i++) {
 		off = (unsigned long)i * page_size;
 		memset(&zw_allocation[off], 0, page_size);
_

Patches currently in -mm which might be from zhangchujun@cmss.chinamobile.com are

selftests-memfd-close-fd-in-sysctl-helpers.patch

