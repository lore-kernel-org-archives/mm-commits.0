Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065500;
	b=QDxgIOKAWsgpWcxV9rAmUoXiDZ4kA47p0ttRfRVX94Pf4iEkOcd4pMdpw+GBQ2Nx4KzD
	 0Eh3E3yWrYmxz4w5oIpIjFISBmN++KKbax28Gamtbpy8tb5KA2zC6mo7++CW7VhImiImd
	 EZcSybYQ594fKybOTOpHVFkIpMnqyVUrQ4YoQX6A2VFiusNOrExhabiugmORNTCTJkYAa
	 os/tRtrR5WShBuRI4cV+yoTTm/qhEtMnyYYl/PH6dHKkdBhBK/Fa2wVgTr5XkAz+hPIly
	 j+9Qw1RjLApylAgBTO6micjBMdbLgvyDVk+q7hhSjuTUL9xFTT2RA5Xlb6hDUj71xhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065500;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=g5XiSMX2xxSps+DznMkr3Z3tDb4oXnni2Ji862f1m0U=;
	b=T+2Zgog4xai7mZo9f6jtUIL6VJeqVUJhgOrgaV8pyHMn7pj1D05fEt9Q6Cq6S+uxk3S3
	 h16nXL47dodMhkNku63vzG/GMjgviD0A3zWZ19+YrCRIDEVmwGDquy/d4NRAv8MYqvwAv
	 g/BaRLQiwoTbeiyOk/QKW4P2M6XtZc2PqAlRR8AqcIoOfFEJRSk5CVKGuOvEcpsMFObxS
	 i3krHbjNY87Actf+sSM9kU+NfiFOfKuCMKqeZme1ZZj6fPslg1PQRl+tvZj8wM/3eThlj
	 SfVm5YvHOqLTMxesQTm1ltracyHvQOz6dEHc6EIN4yFCpjPCQ8H/rO40rEHr1EKcBiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FRcraawV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609DE606A32E
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FRcraawV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3001F01565;
	Sat, 12 Dec 2026 08:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065500;
	bh=g5XiSMX2xxSps+DznMkr3Z3tDb4oXnni2Ji862f1m0U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=FRcraawVCDJIDyKE/L8/IOQ1/f3dm+6+AN5sPmaCoDebleGGWv+Of8VqKvmnUtXxM
	 8Su8RHJZCmasW4//WsAGnfbhNvROvxo5A+NwhT/S4n79tRROyhpvsvrn3I109TBrJU
	 DFY4YZ9GCU1vS9uw2M8JWCk2dUpdXYfVXcsakBPw=
Date: Sat, 12 Dec 2026 00:51:39 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,willy@infradead.org,
	vbabka@kernel.org,surenb@google.com,rppt@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,hannes@cmpxchg.org,david@kernel.org,
	brendan.jackman@linux.dev,evanfengff@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261117214947.13471-1-evanfengff@gmail.com>
References: <20261117214947.13471-1-evanfengff@gmail.com>
Subject: [merged mm-stable] tools-mm-page_owner_sort-fix-slab-allocator-labelling.patch removed from -mm tree
Message-Id: <20261212085140.0E3001F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: tools/mm/page_owner_sort: fix slab allocator labelling
has been removed from the -mm tree.  Its filename was
     tools-mm-page_owner_sort-fix-slab-allocator-labelling.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Yifan Feng <evanfengff@gmail.com>
Subject: tools/mm/page_owner_sort: fix slab allocator labelling
Date: Tue, 17 Nov 2026 13:49:47 -0800

page_owner_sort labels a page as allocated by slab when the page flags in
the "PFN" line contain "slab".  Since commit 46df8e73a4a3 ("mm: free up
PG_slab") slab is a page type and is not printed there any more, so slab
pages are reported as allocated by OTHERS.

Also look for the slab page allocation in the stack trace, as is done for
vmalloc.  The frame is new_slab(), or allocate_slab() when new_slab() is
inlined, as in the example in Documentation/mm/page_owner.rst.  Slab pages
allocated before page_owner is initialised have no stack trace and are
still not labelled.

Link: https://patch.msgid.link/20261117214947.13471-1-evanfengff@gmail.com
Fixes: 46df8e73a4a3 ("mm: free up PG_slab")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>

 tools/mm/page_owner_sort.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/tools/mm/page_owner_sort.c~tools-mm-page_owner_sort-fix-slab-allocator-labelling
+++ a/tools/mm/page_owner_sort.c
@@ -489,7 +489,8 @@ static int get_allocator(const char *buf
 
 	if (strstr(migrate_info, "CMA"))
 		allocator |= ALLOCATOR_CMA;
-	if (strstr(migrate_info, "slab"))
+	if (strstr(migrate_info, "slab") || strstr(buf, "new_slab") ||
+	    strstr(buf, "allocate_slab"))
 		allocator |= ALLOCATOR_SLAB;
 	tmp = strstr(buf, "__vmalloc_node_range");
 	if (tmp) {
_

Patches currently in -mm which might be from evanfengff@gmail.com are


