Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942416;
	b=UINsPOCzz0CIWQGxnTmKE5ANrJkfNssj6tT5fbdcJqNoZyDVP9NTTtA23k/pCm4/d/ep
	 eaocSWog6Z1URC7xO3oPTqa5yZveYFDvgu5iNoQh+9F/YcCWN2hOL1Zg7+6TS4MSuB6yE
	 Y8Z/h3zBgzfFecH1na/vYM4fDjWgoI4C6svzJNV40kK2/AeqWvnBYFE1TpaHNfx1lJkhn
	 Mb3unxNHKqqzG96DcIpM0tmpxooPm4fMMz5BNEZQKgJAsTPJ4MjeTDDMJdH/qIYULq4NG
	 cK/osBuL7TkARKh6CjLeMniSpDPYo1HRpesd1ieNuwsVMPbDYbjmHW0TrKmwS+KhyDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942416;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Y0fpS1Oxuz7bHk+kdOQaAUw4aaFoeh1yjPAImhU28L4=;
	b=123zHA3q1SS5gv02x0qr+cqk5XzRl+a6xlGqXRhz88K9bg0O6/OfTy/6rmZcX5b9x0AH
	 L2y8inDEaALkw9u54XKKF4f2CCCXMlyastc1GONrsjDRRC/TmE7jpbQL6wuXd62q8WW2S
	 rT0IE/uUxVlESaQgdQVSzxJ3CbTRLlbK7MpZVLtLd0LhXSfcZQRfu9jsTv1a9dhgmYOMu
	 MwzdToa8vusqp+RH8sVde4bf5POcS/DRDD2Hub2LAZ8r9skC3nbY90qz2O2OL4jGV9lhN
	 k+PlhJg4oM4WOqoLYJAv4WST5OFdVqELx+FAwPkMkbk2165EahCP/WLcju4IR1NPIvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R3sNjoE8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61FA606A31A;
	Thu, 10 Dec 2026 22:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R3sNjoE8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF54A1F00A04;
	Thu, 10 Dec 2026 22:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942415;
	bh=Y0fpS1Oxuz7bHk+kdOQaAUw4aaFoeh1yjPAImhU28L4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=R3sNjoE8gQ5lcKuOOb7vzNgXp46X5pbqFn7d67OacEw65+GlXA8yGs35V6PwQPT9U
	 OlXSrZqae85T0SOhbkaBFm6yq30yGlTgjSWkbi1rHT4o6M2h61GtNRTzMz/Um3lfsv
	 WoBPlJBt1h8zK3k6hxKB8RSNIQ00wXfZUzPy437s=
Date: Thu, 10 Dec 2026 14:40:15 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,osalvador@suse.de,
	muchun.song@linux.dev,fvdl@google.com,david@kernel.org,azpijr@gmail.com,
	zhengqi.arch@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261122065527.33123-1-qi.zheng@linux.dev>
References: <20261122065527.33123-1-qi.zheng@linux.dev>
Subject: [merged mm-stable] mm-hugetlb-allocate-larger-early-cma-pages-first.patch removed from -mm tree
Message-Id: <20261210224015.AF54A1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb: allocate larger early CMA pages first
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-allocate-larger-early-cma-pages-first.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qi Zheng <zhengqi.arch@bytedance.com>
Subject: mm: hugetlb: allocate larger early CMA pages first
Date: Sun, 22 Nov 2026 14:55:26 +0800

With hugetlb_cma_only=1, early HugeTLB CMA allocations follow hstate
registration order, which can depend on the order of hugepagesz= and
default_hugepagesz= parameters.  cma_reserve_early() advances early_pfn by
the requested size without aligning the start of each allocation.

On arm64 with 4 KiB base pages, 32 MiB and 1 GiB pages share a CMA pool
aligned to 1 GiB.  In a 2 GiB CMA range starting at 4 GiB, allocating a 32
MiB page followed by a 1 GiB page places the latter at 4 GiB + 32 MiB,
violating its required 1 GiB physical alignment.

Simply rounding early_pfn up before the 1 GiB allocation would leave a 992
MiB gap and advance the cursor to 6 GiB.  cma_activate_area() marks the
entire prefix below early_pfn as allocated and only frees pageblocks after
it.  The gap would remain reserved with its bitmap bits set, and releasing
the two HugeTLB folios would not reclaim it, permanently losing 992 MiB of
usable CMA capacity.  An alignment-only fix would therefore also need to
track and reclaim such gaps.

The same alignment issue can affect non-LPAR PowerPC64 hash MMU systems
supporting 16 MiB and 16 GiB pages, with 64 KiB base pages and
CONFIG_ARCH_FORCE_MAX_ORDER=7.  The 16 MiB size then has order 8 and is
also gigantic, sharing the 16 GiB-aligned CMA pool.

Allocate early CMA hstates in descending order.  Each range starts aligned
to the largest supported size, so this preserves alignment for subsequent
smaller allocations without creating gaps.

Link: https://patch.msgid.link/20261122065527.33123-1-qi.zheng@linux.dev
Fixes: d2d786714080 ("mm/hugetlb: enable bootmem allocation from CMA areas")
Signed-off-by: Qi Zheng <zhengqi.arch@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Frank van der Linden <fvdl@google.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

--- a/mm/hugetlb.c~mm-hugetlb-allocate-larger-early-cma-pages-first
+++ a/mm/hugetlb.c
@@ -4669,8 +4669,25 @@ void __init hugetlb_bootmem_set_nodes(vo
 		node_set(nid, hugetlb_bootmem_nodes);
 }
 
+/* Return the largest early-CMA hstate below the given order. */
+static struct hstate *__init hugetlb_next_early_cma_hstate(unsigned int order)
+{
+	struct hstate *h, *next = NULL;
+
+	for_each_hstate(h) {
+		if (!hugetlb_early_cma(h) || huge_page_order(h) >= order)
+			continue;
+
+		if (!next || huge_page_order(h) > huge_page_order(next))
+			next = h;
+	}
+
+	return next;
+}
+
 void __init hugetlb_bootmem_alloc(void)
 {
+	unsigned int order;
 	struct hstate *h;
 	int i;
 
@@ -4684,9 +4701,19 @@ void __init hugetlb_bootmem_alloc(void)
 	for_each_hstate(h) {
 		h->next_nid_to_alloc = first_online_node;
 
-		if (hstate_is_gigantic(h))
+		if (hstate_is_gigantic(h) && !hugetlb_early_cma(h))
 			hugetlb_hstate_alloc_pages(h);
 	}
+
+	/*
+	 * CMA ranges are aligned to the largest supported size. Allocate larger
+	 * sizes first to keep the early reservation cursor aligned without gaps.
+	 */
+	order = MAX_FOLIO_ORDER + 1;
+	while ((h = hugetlb_next_early_cma_hstate(order))) {
+		hugetlb_hstate_alloc_pages(h);
+		order = huge_page_order(h);
+	}
 }
 
 /*
_

Patches currently in -mm which might be from zhengqi.arch@bytedance.com are


