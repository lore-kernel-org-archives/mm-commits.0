Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065548;
	b=35G7sov+QHx8p0I4lBFe/To0X5J0VfrHD73UbMiDMG7Ua5od6JujYvKwOA5xoc/TKLDs
	 c6z6qCVN/kDmvxv/jDFd2DEIZfLoYOi+0uEO5sixaOlxkWDD5gmK6ob2jhD1hfm9nevwU
	 Iaux4uy3k/Mqmi/4UZ1YOSTmdF+vkzwXnshm2kkCmzQrPv0wOornX9fjrGhbfAiZqt7wt
	 fDK0oUI6X7yw01kvrUF/f5BCjHMKujB4/n6PWq8XDbmOS4ZZPBax7yD8e+WGK1VE3aUXR
	 eVbxVRAYEYihDSYADNJud8x0b5VFVDQqMOqfjD4k1Ek5IXWPq/yAoxT9tiolkSyGV0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065548;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=T2kb3S4X7aNuUACiYxS19Arq+YqIKfcF6cMwURjHpgI=;
	b=uMmbBerpBL3TcR04UbV/Mfzk4ZO6d1eQun5qwbP9A/c+wYdt5g9d5hLfQKNl/XDDI764
	 0oc8BMGuqtR+OZOluv5kuJgjorcTjEO2PBqcCv1L9sF4LS0lctM+nU5M9cWuO2KzRkPcv
	 yCIIBsnQsW+M1mBakspvkX9PbF5Nhmv1AHsW80OxDW2G4zo7aJ2a5IHhGN2sZWE93725F
	 /sDiOxo657V92IRSTMT6RVP3l0K9ivIPZ8RMr3RSsmKRgGkfITsWKjSgBoc2txVfFIeqb
	 FtHzauUjJp+u+kTi5oIa+YAgRuEs660SSNVJuZH7LKKpVw9GdvN11XF4dB5HTOearXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=of4aaA9F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFF9606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=of4aaA9F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAF471F01562;
	Sat, 12 Dec 2026 08:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065547;
	bh=T2kb3S4X7aNuUACiYxS19Arq+YqIKfcF6cMwURjHpgI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=of4aaA9FHjMrCnbZhJBeHuw9UYAlUZcmb5W9DacWeBfIjUs5P8lctw0S9Em48Qlt6
	 dUToKyWOLOpkj7x6+gsI5zoYWX/51eavI+2+tVVYoHUmPjF/ZUCqeGcbXHZXvYBN0e
	 BzoTbqDnZEwX8wXJAMtw9kb16FIXS++lp+vHgKF8=
Date: Sat, 12 Dec 2026 00:52:27 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,willy@infradead.org,
	vbabka@kernel.org,usama.arif@linux.dev,surenb@google.com,
	shakeel.butt@linux.dev,ryan.roberts@arm.com,roman.gushchin@linux.dev,
	nico.pache@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	liam@infradead.org,lance.yang@linux.dev,kas@kernel.org,hannes@cmpxchg.org,
	escape@deepseek.com,dev.jain@arm.com,david@kernel.org,
	brendan.jackman@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	daejun7.park@samsung.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104-kpagecgroup-split-v1-2-f70e947fec85@samsung.com>
References: <20261104-kpagecgroup-split-v1-2-f70e947fec85@samsung.com>
Subject: [merged mm-stable] mm-page_owner-also-check-pagetail-before-reading-memcg_data.patch removed from -mm tree
Message-Id: <20261212085227.CAF471F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/page_owner: also check PageTail before reading memcg_data
has been removed from the -mm tree.  Its filename was
     mm-page_owner-also-check-pagetail-before-reading-memcg_data.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Daejun Park <daejun7.park@samsung.com>
Subject: mm/page_owner: also check PageTail before reading memcg_data
Date: Wed, 04 Nov 2026 18:59:09 +0900

print_page_owner_memcg() loads memcg_data before it tests PageTail().  In
the first tail page, memcg_data holds the folio's _nr_pages.  A split can
make the page a folio between the two loads.  The stale _nr_pages then
passes the PageTail() test and is used as an objcg pointer.

__split_folio_to_order() stores memcg_data before the smp_wmb() that
precedes clear_compound_head().  Also test PageTail() before the load,
with a paired smp_rmb().  Keep the test after the load for a page that
becomes a tail in between.

Link: https://patch.msgid.link/20261104-kpagecgroup-split-v1-2-f70e947fec85@samsung.com
Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Cc: Tao Yi <escape@deepseek.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>

 mm/page_owner.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/mm/page_owner.c~mm-page_owner-also-check-pagetail-before-reading-memcg_data
+++ a/mm/page_owner.c
@@ -564,6 +564,13 @@ static inline int print_page_owner_memcg
 	char name[80];
 
 	rcu_read_lock();
+	if (PageTail(page))
+		goto out_unlock;
+	/*
+	 * Order the memcg_data load after the PageTail() load. Pairs with
+	 * smp_wmb() in __split_folio_to_order().
+	 */
+	smp_rmb();
 	memcg_data = READ_ONCE(page->memcg_data);
 	if (!memcg_data || PageTail(page))
 		goto out_unlock;
_

Patches currently in -mm which might be from daejun7.park@samsung.com are


