Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795077;
	b=k3fENUljw+Ew/WraL8btatVvRvcxPSjHformn/dqM/QHvDmKitF2+9YPasHu8zPeIiZK
	 Xr+OQp+aauHwjbHj7rivWFd8NKgfdFkY+41YROlbw0r3oFrTQn4656mFk3ZmtQ4R6ctMS
	 mpCiPYKWkS1tQdIvzWtyDoynow1nCYBrIuak7N5cMCliwqGagGT7AtDUlil2uTkJnJT5m
	 QGcapp7vW9iz37kQ38zI/6+Wkc0ocrCzRZorjHaQ/bhEGVqWXDMPIPquTzFW909XmXoaA
	 rSpKqL8JPZ7KS3BjnDN8KFq7OtXwYue69fTfjBz3+m6+MYuKlDM9tJ3pc0WfOuzFatg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795077;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=O4v9ZfHEM5I/1YyVVx+hUo1VNnDebTENBUzHrrtdfh4=;
	b=dxHZChI9evgLzOMS9ZA/43aaoq9HUw7c2YGPu2F58Y4vBrAK7x7ipN5CPj8gmIRgwoOR
	 rrb5YWeVaMd2dDDb6JUKGBIZ351NsQpxyW4R2G3LW/adksVmgKfGd+/9TF8BBT2tfHJhG
	 CJmc4wYBFeiKOJHgPpuDYpjgh97o9ckqTG9i5SFShJNcbZpSu0KvC4jXZIxaZCq4geLMA
	 6lnUWXAgcmgE7fB1ieGeDPRT5lTCVZpqrBpznqaLl1NIeu8Obpg2dYiSkDyzRjpzDQPPa
	 QBIVaSON9s7SiQGpiX0vFe94x4aidLvxCHRZhbLIyMNTGrGQy2+1YnlvC7rF5VW5EFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=twr0Zo9F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAC8606A333
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=twr0Zo9F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695A81F0092B;
	Wed,  9 Dec 2026 05:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795077;
	bh=O4v9ZfHEM5I/1YyVVx+hUo1VNnDebTENBUzHrrtdfh4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=twr0Zo9FQlAmBhA2BszkfMh2Nu7LHiZIjRJaO7VZrRJRagJplXyUZF6NlTsSVFEim
	 7vpumLBJDj7W2m/oIaQHuSjLJV03iMRvIm6Q8+q84VJCw/jfyK16JRSVi9hRBCrlul
	 T6ekt3VH32keCUdBxqNZXaPjhrjsoh6PuGXfWkDA=
Date: Tue, 08 Dec 2026 21:44:37 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,osalvador@suse.de,
	kernel@xen0n.name,kas@kernel.org,david@kernel.org,chenhuacai@kernel.org,
	akpm@linux-foundation.org,muchun.song@linux.dev
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104071858.757793-1-songmuchun@bytedance.com>
References: <20261104071858.757793-1-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb-fix-validation-of-unsupported-hugetlb-orders.patch removed from -mm tree
Message-Id: <20261209054437.695A81F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: fix validation of unsupported HugeTLB orders
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-fix-validation-of-unsupported-hugetlb-orders.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm/hugetlb: fix validation of unsupported HugeTLB orders
Date: Wed,  4 Nov 2026 15:18:57 +0800

Commit 7ce6048d3a7d ("loongarch: drop ranges for definition of
ARCH_FORCE_MAX_ORDER") removed the ARCH_FORCE_MAX_ORDER ranges for
LoongArch.  Besides dropping unreasonable upper limits, this allowed
values below the architecture defaults.

With 16KB pages, LoongArch defaults ARCH_FORCE_MAX_ORDER to 11, matching
HUGETLB_PAGE_ORDER.  Forcing it to 10 while enabling HugeTLB permits
order-11 HugeTLB folios even though MAX_FOLIO_ORDER is 10.  LoongArch does
not select ARCH_HAS_GIGANTIC_PAGE, so this violates the generic MM
assumption that folios cannot exceed MAX_PAGE_ORDER.

This invalid configuration is accepted by Kconfig.  BUILD_BUG_ON_INVALID()
does not reject it either because it only checks whether the expression is
valid and never evaluates the comparison.  Detection is left to the
runtime warning in hugetlb_add_hstate(), after earlier boot paths may
already have used the invalid configuration.

When an invalid HugeTLB order can be identified at build time, reject it
there.  Otherwise, reject it at runtime before the mismatch propagates
further.  Use MAYBE_BUILD_BUG_ON() so constant violations fail the build
while dynamically determined orders are checked at runtime.

Link: https://patch.msgid.link/20261104071858.757793-1-songmuchun@bytedance.com
Fixes: 7ce6048d3a7d ("loongarch: drop ranges for definition of ARCH_FORCE_MAX_ORDER")
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/sashiko-outbox-192874@kernel.org/
Suggested-by: Huacai Chen <chenhuacai@kernel.org>
Reviewed-by: Huacai Chen <chenhuacai@kernel.org>
Acked-by: Oscar Salvador <osalvador@suse.de>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>

 mm/hugetlb.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/hugetlb.c~mm-hugetlb-fix-validation-of-unsupported-hugetlb-orders
+++ a/mm/hugetlb.c
@@ -4222,7 +4222,6 @@ static int __init hugetlb_init(void)
 
 	BUILD_BUG_ON(sizeof_field(struct page, private) * BITS_PER_BYTE <
 			__NR_HPAGEFLAGS);
-	BUILD_BUG_ON_INVALID(HUGETLB_PAGE_ORDER > MAX_FOLIO_ORDER);
 
 	if (!hugepages_supported()) {
 		if (hugetlb_max_hstate || default_hstate_max_huge_pages)
@@ -4230,6 +4229,8 @@ static int __init hugetlb_init(void)
 		return 0;
 	}
 
+	MAYBE_BUILD_BUG_ON(HUGETLB_PAGE_ORDER > MAX_FOLIO_ORDER);
+
 	/*
 	 * Make sure HPAGE_SIZE (HUGETLB_PAGE_ORDER) hstate exists.  Some
 	 * architectures depend on setup being done here.
_

Patches currently in -mm which might be from muchun.song@linux.dev are


