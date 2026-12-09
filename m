Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794958;
	b=R2RWKeMGHHnAR8Hq58MupanshjFeCvPwD3BFE9AV5HxHJeJB1WG/14zEDbJ/403j1K/e
	 4EczPzAOQIL7oAI9Kbi9XGDPidUKzFjJBzVtrTMtwf73fKK8Ef7y14xCWsEYCefga4AC2
	 U9brYzTOY2P+EarURc13i21zqX9uLU0UT8ZYnbRYeU9kZKpSV5+0XkeHdm9nkdeiPRWSO
	 nnmUEFNEbS6eKHJ7TlA9vf7KzzQ72R+uq/zAmk92d5Wx0yTZZmA9vMQFj8nI3h7ns/W+R
	 MAMqIxW4k6XXl9UjkiEOW21WdtgUtOMvRxpPdM702mO7rBk7cCvK1hS2VJgVkyZbR+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794958;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=h1NkF9iWI8FmHOXvv1vyKi6yxCZi7Sso0cF7UhnFfOw=;
	b=hPS7/qglGz1PV8e+izow97TmbtpkWBeTgwPSiaBd2fmD3+TyOiKXiBqeB6rkjo1drXHP
	 5c9yj5EHeSsez8en5Y+NAIq+AEcs1Zb3T6loVqY6dscvBfti8moYaR/oIKiUd75ctCN8R
	 59j0Wtm/TuSwodQKP08fcpRDe4BML7PNM/36hvjjImSUyIjc2v0DHkd3OINJYmFRdfqPG
	 tV3ua6IVjUFF4uxCwqCZIrwrLI/fcs4o26tC7Gjt/wPVH8NJ3Jd5KjsmavjkG8QZoJkkW
	 KESfsoBQFg3WpUzAfCwCfGoYERvHTws9SAwSajnbGWN3yaQJS7NeGsEeDfk25T2yoNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2nFYeIjs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0067606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2nFYeIjs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEAED1F0092B;
	Wed,  9 Dec 2026 05:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794957;
	bh=h1NkF9iWI8FmHOXvv1vyKi6yxCZi7Sso0cF7UhnFfOw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2nFYeIjsPFD9jloNq8URGWs9DKULMElpuB4n7/AUZKqEPQ+42mk3FRSfnC86k8rJS
	 dRsYntMQoRlya5eZC+fb1Vw0IFpfn4yuG+K95el/2WOjRCUULFzF4u4godCVcVngKe
	 DD0iEqXI212gcUJdXCeVGfVYutXcJj2tofKpX1Uo=
Date: Tue, 08 Dec 2026 21:42:37 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	usama.arif@linux.dev,surenb@google.com,shuah@kernel.org,
	sarthak.sharma@arm.com,ryan.roberts@arm.com,rppt@kernel.org,
	peterx@redhat.com,nico.pache@linux.dev,mhocko@suse.com,ljs@kernel.org,
	liam@infradead.org,leon@kernel.org,lance.yang@linux.dev,kas@kernel.org,
	jgg@ziepe.ca,dev.jain@arm.com,david@kernel.org,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,yeoreum.yun@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261013-fix_hpage_macro-v7-3-3d77129e0557@arm.com>
References: <20261013-fix_hpage_macro-v7-3-3d77129e0557@arm.com>
Subject: [merged mm-stable] kselftest-mm-introduce-size_to_shift-helper.patch removed from -mm tree
Message-Id: <20261209054237.BEAED1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: kselftest: mm: introduce size_to_shift() helper
has been removed from the -mm tree.  Its filename was
     kselftest-mm-introduce-size_to_shift-helper.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Yeoreum Yun <yeoreum.yun@arm.com>
Subject: kselftest: mm: introduce size_to_shift() helper
Date: Tue, 13 Oct 2026 11:37:05 +0100

Introduce size_to_shift() for future users that need to
obtain shift of a huge-page which is other than pmd_psize().

Link: https://patch.msgid.link/20261013-fix_hpage_macro-v7-3-3d77129e0557@arm.com
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Tested-by: Sarthak Sharma <sarthak.sharma@arm.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Sarthak Sharma <sarthak.sharma@arm.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>

 tools/testing/selftests/mm/vm_util.c |    2 +-
 tools/testing/selftests/mm/vm_util.h |   12 ++++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

--- a/tools/testing/selftests/mm/vm_util.c~kselftest-mm-introduce-size_to_shift-helper
+++ a/tools/testing/selftests/mm/vm_util.c
@@ -194,7 +194,7 @@ uint64_t pmd_pshift(void)
 	if (__pmd_psize == -1ull)
 		__pmd_psize = pmd_psize();
 
-	__pmd_pshift = (__pmd_psize > 0) ? ffsl(__pmd_psize) - 1 : 0;
+	__pmd_pshift = size_to_shift(__pmd_psize);
 
 	return __pmd_pshift;
 }
--- a/tools/testing/selftests/mm/vm_util.h~kselftest-mm-introduce-size_to_shift-helper
+++ a/tools/testing/selftests/mm/vm_util.h
@@ -161,6 +161,18 @@ static inline int sz2ord(size_t size, si
 	return __builtin_ctzll(size / pagesize);
 }
 
+static inline uint64_t size_to_shift(uint64_t size)
+{
+	/*
+	 * The function returns the corresponding shift only when the size
+	 * is a power of two; otherwise, it returns 0.
+	 */
+	if (!size || (size & (size - 1)))
+		return 0;
+
+	return ffsl(size) - 1;
+}
+
 void *sys_mremap(void *old_address, unsigned long old_size,
 		 unsigned long new_size, int flags, void *new_address);
 
_

Patches currently in -mm which might be from yeoreum.yun@arm.com are


