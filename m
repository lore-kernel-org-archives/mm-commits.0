Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794941;
	b=FtRI5HfQdxYPb7qwn929YiWmGQisZG+/Cm7gfMPJuzRo1aj3XLWrZ3vcJGzQUPTqyjQM
	 YLqJJRATK1Q36r4chVUqhY0uDaudDYyGuhvWGCjHgJkUL/44OkgGF/yJrSy9q/2Vp2FtG
	 0Pmudwr+YtqEKNNzRN0k3+zbfbUBkmhaVTgbgvc7v8OfRbuRqvHacpeUP0xn3mHvemB+s
	 O/i3ZufTPrVU/K31ZZMQiitLdpbigvTSkeMF8IzOjImUQdLjg6Ulvah+r6DsffQyPFNPA
	 bZtfI2w/Cylfdq63lKTGX2o2S7HpBgme0bqtSgU1MIbmF6n2O/CsOkAJo4QDa4+MSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794941;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=oxVU5qgltH0PzazLWbrBNLd2AvBxWXzUwai7XmWQ9f8=;
	b=lGpiE2VtUtGKRI8pOZGKxu0qrbr6NFGv2d8HFJ+EdIyBlvO5o0X7kPEAkV9GFdHctjVL
	 Br/I9n9KfrnHvxKqK0R1s++/V95MywK2FVJI6To36lindkWGwVaXG07wI1B0kfi+SajDQ
	 IjtAYqcK7ADyBYjEzYJatyywDffMe01ZvoS9fjDOYyLhmVKutplvkPwxPWkGJuf/Zx3Xq
	 DPHudcTHmmzytt0rOID1dpZsW5fgMsA0FVTLV1Hb4+0Ri7L+em5wm84b3KK2N1yWw6bYG
	 AZDrmbvYYzAg1SJeZj4x41w6mFAg6RWI7DSMa+NcHsOJR1btmufZ/oOU3Dd/kOL3Nog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ffjnft5i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FDC606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ffjnft5i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40E91F0092B;
	Wed,  9 Dec 2026 05:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794940;
	bh=oxVU5qgltH0PzazLWbrBNLd2AvBxWXzUwai7XmWQ9f8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Ffjnft5i5R/fXjosFdKnwwIsiDqU2ET09AXxsdOxYf4G6CKwrrIjO5qP/Xg620A5Z
	 EwCXtgqTkCJWy8RB1xLvc7wGoM1NqER14Y79e1TIuJ40JZ/Q3+efNO1npSnmkVVIP9
	 uA0nVbexo0vSx2S4OosEyDDUFeoVc66LdMA5yULU=
Date: Tue, 08 Dec 2026 21:42:20 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	surenb@google.com,mhocko@suse.com,hannes@cmpxchg.org,dev.jain@arm.com,
	brendan.jackman@linux.dev,anshuman.khandual@arm.com,zenghui.yu@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022124504.75642-1-zenghui.yu@linux.dev>
References: <20261022124504.75642-1-zenghui.yu@linux.dev>
Subject: [merged mm-stable] mm-page_alloc-remove-unneeded-forward-declaration-of-__free_pages_ok.patch removed from -mm tree
Message-Id: <20261209054220.D40E91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/page_alloc: remove unneeded forward declaration of __free_pages_ok()
has been removed from the -mm tree.  Its filename was
     mm-page_alloc-remove-unneeded-forward-declaration-of-__free_pages_ok.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Zenghui Yu (Huawei)" <zenghui.yu@linux.dev>
Subject: mm/page_alloc: remove unneeded forward declaration of __free_pages_ok()
Date: Thu, 22 Oct 2026 20:45:04 +0800

All remaining callers of __free_pages_ok() appear after its definition, so
the forward declaration near the top of mm/page_alloc.c is no longer
needed.  Remove it.

Link: https://patch.msgid.link/20261022124504.75642-1-zenghui.yu@linux.dev
Signed-off-by: Zenghui Yu (Huawei) <zenghui.yu@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Reviewed-by: Anshuman Khandual <anshuman.khandual@arm.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>

 mm/page_alloc.c |    2 --
 1 file changed, 2 deletions(-)

--- a/mm/page_alloc.c~mm-page_alloc-remove-unneeded-forward-declaration-of-__free_pages_ok
+++ a/mm/page_alloc.c
@@ -213,8 +213,6 @@ gfp_t gfp_allowed_mask __read_mostly = G
 unsigned int pageblock_order __read_mostly;
 #endif
 
-static void __free_pages_ok(struct page *page, unsigned int order,
-			    fpi_t fpi_flags);
 static void reserve_highatomic_pageblock(struct page *page, int order,
 					 struct zone *zone);
 
_

Patches currently in -mm which might be from zenghui.yu@linux.dev are


