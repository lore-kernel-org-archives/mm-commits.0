Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798159513;
	b=MOguPKoq+/eWfTKWqtXadGKKEGJL7DY5EVU3oQt4emrsni7ZJT2pnOP2NyouX1P2sMDR
	 or3auXweRg+lfcEid4ifba03WhwUOXiyTWhrtHx47Tf4QbOCOZ8G5dBOi6t9yD9Ro19B6
	 PchkTs2d5C2hbfkqx8l6+pAFenQYXlopoLDW3xrc6VmA5CjvsDybO91A03Pld4WQqrf8i
	 UlesqL9jzmF27Xi5sptFX7o9O1kXy8wVKwqOGzEJsG9LbvwLY9dxe+mkoYIPMjN+jrI7p
	 dxxIF0pCdJ5yEPIbJAU11hkexaorDCid3IqzpJ04Es89HlI+/Rj/wfeCeQVmS75g9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798159513;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ojVWDH9/AMpqd5me14sQH1MqW2vY5ugqqY/R5iuxm0g=;
	b=WGCFeggy8egbYYqwJsuldgAn4Ay2jnxFT/3SSbUo86cIVWD4kKRQj0HSDdbxjvbb58kD
	 XIS80Xhelauc7FjitYOEDGKmuskrGkmU+h9GYofsLPU6zlqCoEI6BfwlWXVCFfAvoG9Df
	 W8fmwWu/TiHofZep+2Tqb/0pR7dwUkPTFXzlozHgyeIOJlHkJo3JTYkMyyUwcaq5/bA/W
	 7Z+OLTndFmj/55MSMx8amI9vIf0AOInaF9T/9dgxZY+R96fCfJtSQeKf/Q/YyWlbB47ko
	 5Rh70NxyvOGbLZShJQ7ddOIb8GcbIkY94412DvfMu6kEphTBvkTYhmY221pZdJmPT7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E9L0Nela;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96CD606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 00:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E9L0Nela
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76BE61F000D9;
	Fri, 25 Dec 2026 00:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798159512;
	bh=ojVWDH9/AMpqd5me14sQH1MqW2vY5ugqqY/R5iuxm0g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=E9L0NelaYAeLVZXk263nJtmC1W/BBZq6GOdgRQbH1kpH7DVCABHvJaJ6ddkr2wcBW
	 b4akuPgV8DwfiqZBmhyLu8yg2Pg9C2jBRg3nSEnQZ3HcGmR7J7WjcptFsdgLluOkHd
	 PzUeona1tI3u+zLHxB15+7HAxk+1xegECJlaW6SY=
Date: Thu, 24 Dec 2026 16:45:12 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	steven@liquorix.net,shakeel.butt@linux.dev,roman.gushchin@linux.dev,
	qi.zheng@linux.dev,oleksandr@natalenko.name,mhocko@kernel.org,
	kasong@tencent.com,heftig@archlinux.org,hannes@cmpxchg.org,
	chris@chrisdown.name,bgeffon@google.com,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	zhuhui@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261224070423.55586-1-hui.zhu@linux.dev>
References: <20261224070423.55586-1-hui.zhu@linux.dev>
Subject: + mm-vmscan-fix-overflow-in-proportional-reclaim-protection.patch added to mm-new branch
Message-Id: <20261225004512.76BE61F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: vmscan: fix overflow in proportional reclaim protection
has been added to the -mm mm-new branch.  Its filename is
     mm-vmscan-fix-overflow-in-proportional-reclaim-protection.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vmscan-fix-overflow-in-proportional-reclaim-protection.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
From: Hui Zhu <zhuhui@kylinos.cn>
Subject: mm: vmscan: fix overflow in proportional reclaim protection
Date: Thu, 24 Dec 2026 15:04:23 +0800

apply_proportional_protection() computes the scan deduction as scan *
protection / (usage + 1) in unsigned long.  On 32-bit kernels the product
wraps once it reaches 2^32, so raising protection can increase the scan
budget instead of lowering it: with scan and usage both 131072 pages,
going from 32767 to 32768 pages of protection jumps the pre-shift budget
from 98306 to 131072, while the correct value is 98305.

The effect is that on 32-bit kernels a cgroup which is above its
memory.low or memory.min can be reclaimed harder than its protection calls
for, up to the pressure an unprotected cgroup gets.

Use mul_u64_u64_div_u64() to keep the product wide.  Since protection <=
usage, the deduction never exceeds scan and the result still fits in
unsigned long.

Link: https://patch.msgid.link/20261224070423.55586-1-hui.zhu@linux.dev
Fixes: 9783aa9917f8 ("mm, memcg: proportional memory.{low,min} reclaim")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Chris Down <chris@chrisdown.name>
Cc: Jan Alexander Steffens (heftig) <heftig@archlinux.org>
Cc: Steven Barrett <steven@liquorix.net>
Cc: Oleksandr Natalenko <oleksandr@natalenko.name>
Cc: Brian Geffon <bgeffon@google.com>

 mm/vmscan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/vmscan.c~mm-vmscan-fix-overflow-in-proportional-reclaim-protection
+++ a/mm/vmscan.c
@@ -17,6 +17,7 @@
 #include <linux/module.h>
 #include <linux/gfp.h>
 #include <linux/kernel_stat.h>
+#include <linux/math64.h>
 #include <linux/swap.h>
 #include <linux/pagemap.h>
 #include <linux/init.h>
@@ -3003,7 +3004,7 @@ static unsigned long apply_proportional_
 		/* Avoid TOCTOU with earlier protection check */
 		usage = max(usage, protection);
 
-		scan -= scan * protection / (usage + 1);
+		scan -= mul_u64_u64_div_u64(scan, protection, usage + 1);
 
 		/*
 		 * Minimally target SWAP_CLUSTER_MAX pages to keep
_

Patches currently in -mm which might be from zhuhui@kylinos.cn are

mm-vmscan-fix-overflow-in-proportional-reclaim-protection.patch

