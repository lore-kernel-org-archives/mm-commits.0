Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946225;
	b=ltjtbJliRoS/9q7xuRhzbu9zu1GHtD61GNZpHpZKJbxkfhFJMMpQIusbyyBQM6HlnRvZ
	 nOOVaxH3akddMQOMpRXBWYaFNeYPUAHv3G1ATWqyEeHGMtqrmQHXnEzNf/7ynOkTLUXnz
	 vNVa4qKCNnIAAN51iKI3Vn6HfaeU6KmDHRQFGH4YfMg45xKd3tNOmY3ZoAbDDwjeQfHgj
	 NDWUYRARo856yMNYTL3SkyLCCVQsAMrwF2ajwwrVgZbGBASCP+P4nypsKGQ4XxmKUp/KF
	 T6HH1ugFq06MZwbb4bMoOBZnPgPQdw32OkvHy3pGWohz9N/7oAorb/sWti7pufaaldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946225;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=n9Kx8/tv/NMJkmf5XU2Y1fT0bin/9hG1A4+MQ1fAWz4=;
	b=FT0J4yksQ+P/toSguoshI/6p53GT3bJQ/eW+ygkAksVw+qEeOLj/m+dYFLgEINHOUDTO
	 MJeIyvnHzI6NdS9GMBXeVT+Z5Za/rffroJFYJBkYvGnG/Nf8MhHhN4wtupqLbidu4h695
	 JcbeptMD3QLA99lGoAYBRCmTuMqGmcdu58kHhmbXAiVheOSjKorD1PZg4ObOXV60zbpQg
	 U3DY+RmAS0vdyXvw+utoTDAGegFiDLv5TKNRXRudX/O9O0rZb//1m5QamsdvNpLvwOM1B
	 VRemPate+pie1giaEmKNLRobFd6p2OFhB6dlwu4QHEA3ptTBHEHQjVuk/ECGG71E0rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mYhqlAvP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79245606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mYhqlAvP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AA551F0092B;
	Thu, 10 Dec 2026 23:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946225;
	bh=n9Kx8/tv/NMJkmf5XU2Y1fT0bin/9hG1A4+MQ1fAWz4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mYhqlAvPi2gunO4ei0VN99yG9Y2IgZAAX/u9UJ0OnomrHQs9+ikXthz8T2uh58lPX
	 ll3MR77vXG+Xm9UstwgCjc4AV8/cmSexHTfpQDgmIgAmR/2rUv/k5YicHPKGUezax9
	 WgJBErMMpqpCDoBHsrZ2izWqrIXwrZ+4HKdH1bHc=
Date: Thu, 10 Dec 2026 15:43:44 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,willy@infradead.org,
	vbabka@kernel.org,shikemeng@huaweicloud.com,senozhatsky@chromium.org,
	pfalcato@suse.de,nphamcs@gmail.com,minchan@kernel.org,ljs@kernel.org,
	liam@infradead.org,kasong@tencent.com,jannh@google.com,jack@suse.cz,
	dev.jain@arm.com,chrisl@kernel.org,baoquan.he@linux.dev,baohua@kernel.org,
	shivankg@amd.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261117-unused-sym-mm-v2-5-2f845e94dd50@amd.com>
References: <20261117-unused-sym-mm-v2-5-2f845e94dd50@amd.com>
Subject: [merged mm-nonmm-stable] mm-nommu-remove-unused-heap_stack_gap.patch removed from -mm tree
Message-Id: <20261210234345.3AA551F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: nommu: remove unused heap_stack_gap
has been removed from the -mm tree.  Its filename was
     mm-nommu-remove-unused-heap_stack_gap.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shivank Garg <shivankg@amd.com>
Subject: mm: nommu: remove unused heap_stack_gap
Date: Tue, 17 Nov 2026 07:16:52 +0000

heap_stack_gap has been unused since at least the start of git history,
commit 1da177e4c3f4 ("Linux-2.6.12-rc2").

Link: https://patch.msgid.link/20261117-unused-sym-mm-v2-5-2f845e94dd50@amd.com
Link: https://lore.kernel.org/linux-mm/20140430083620.GA4711@dhcp22.suse.cz/
Signed-off-by: Shivank Garg <shivankg@amd.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>

 mm/nommu.c |    1 -
 1 file changed, 1 deletion(-)

--- a/mm/nommu.c~mm-nommu-remove-unused-heap_stack_gap
+++ a/mm/nommu.c
@@ -43,7 +43,6 @@
 #include "internal.h"
 
 unsigned long highest_memmap_pfn;
-int heap_stack_gap = 0;
 
 atomic_long_t mmap_pages_allocated;
 
_

Patches currently in -mm which might be from shivankg@amd.com are


