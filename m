Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942378;
	b=E3YitThjVdZvCdG+6b2FceRDkQipGm3da21uO0aoGp+tFGWEUt/fcIHRWBCm5/MfnBrf
	 Pld5yrjhoIlCJ3Fjut8NcyvCkLxS4owK+yB9tIboApGUT2U1NH0NuWABOf17Mv57O/djP
	 35iFOdwiG+R8ik2YeUnsGVEpco+xvZ4uD9WDzvSYeVp1GlSwaP7XXgumYpQPKmvrHvLz6
	 0dZfleqfg3hLFsjHUWHSx31PksKEKQuznKli8+ItMr933ajWch2Hrp5C5pCseNrEMCUTE
	 FbYo9zyIXmZAL2ZXniskn20G6olvqJrhqwGp4KqSIchK0JiRn4aeyqqrGRcK5NwOakQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942378;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=vfAys+7JOxCgICsF9EBgKcXVxdHDsXieQeAdYAoANGI=;
	b=ZkvZzOiPZgoGZq5ngyimX69Rcrw6DJxxBOlrq8mNCiaPKmmOWwOO/5IPtuc/omBmXXSW
	 9YM+NpV700bu+W8ECOBGRtOsgxuRa57M70hLQHBDFJyZBjyOHQ2Sq+LBOomFQFkyW0Gxz
	 6rOqBgemm8AJ3t88uWXwnuETrAoUyvXahAQ6iZ1qmRsVUy16ZfiHuc/YaS5l5dV73q5vD
	 I5YzAx7a7NEl7LUZ1tiJpz/506mOwzqv0PoEoEWirxb0g156HE6R/krsguQt2m1ykkwTn
	 OkG3VanVgWclIt9XJl1u0Gi2f6t4CkTjJwOHvZSfDaucgPEJB/F0jtL9iyid1vMMNUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nJLAbBcV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07F6606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nJLAbBcV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68561F0092B;
	Thu, 10 Dec 2026 22:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942377;
	bh=vfAys+7JOxCgICsF9EBgKcXVxdHDsXieQeAdYAoANGI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nJLAbBcVZL4s6VKgdpECXnbxD5Uu7yD8lZTEiO0lvsqN/xUjRZ8tAqv2yeqgwKfsb
	 AyX/5chRSY0XuKqJ+ltlD91iBTsCxvCsxIkvAR8TFxzP2g1Ho5uGgW8Sz4WTNHsr1Z
	 OB0dNm71fojkQVeMVi4haef6K4yoo87xxcGbgqsY=
Date: Thu, 10 Dec 2026 14:39:37 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	shakeel.butt@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,
	kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baohua@kernel.org,axelrasmussen@google.com,baolin.wang@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <b2386c5da61f9a15e60daa421b033bc1e0bcdd41.1794481498.git.baolin.wang@linux.alibaba.com>
References: <b2386c5da61f9a15e60daa421b033bc1e0bcdd41.1794481498.git.baolin.wang@linux.alibaba.com>
Subject: [merged mm-stable] mm-mglru-use-pte_table_clamped_end-helper-to-calculate-the-end.patch removed from -mm tree
Message-Id: <20261210223937.A68561F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: mglru: use pte_table_clamped_end() helper to calculate the end
has been removed from the -mm tree.  Its filename was
     mm-mglru-use-pte_table_clamped_end-helper-to-calculate-the-end.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Baolin Wang <baolin.wang@linux.alibaba.com>
Subject: mm: mglru: use pte_table_clamped_end() helper to calculate the end
Date: Thu, 12 Nov 2026 19:12:39 +0800

Use pte_table_clamped_end() to clamp the range to the PTE table and VMA
boundaries when batch-checking young flags, making the code more readable.

No functional changes intended.

Link: https://patch.msgid.link/b2386c5da61f9a15e60daa421b033bc1e0bcdd41.1794481498.git.baolin.wang@linux.alibaba.com
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>

 mm/vmscan.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/vmscan.c~mm-mglru-use-pte_table_clamped_end-helper-to-calculate-the-end
+++ a/mm/vmscan.c
@@ -4437,7 +4437,7 @@ bool lru_gen_look_around(struct page_vma
 	walk = current->reclaim_state ? current->reclaim_state->mm_walk : NULL;
 
 	start = max(addr & PMD_MASK, vma->vm_start);
-	end = min(addr | ~PMD_MASK, vma->vm_end - 1) + 1;
+	end = pte_table_clamped_end(addr, vma->vm_end);
 
 	if (end - start == PAGE_SIZE)
 		return true;
_

Patches currently in -mm which might be from baolin.wang@linux.alibaba.com are


