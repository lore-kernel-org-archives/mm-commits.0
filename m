Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946223;
	b=CiGqqPO0cf/4NHeDacAxMxK6bFyTa4EtfVy1X+K389FM4DklDVIufcHwMZR3y95UJYny
	 gclPsRpYIyQHut8VXI9BhrMqp+vqM9VFnxPrZH386a3HNhrRhYznDxlGFmcoz1m4mAm3w
	 Hx0+swlxhUlGoQHqLIHd99B5Pu2wioSpI1WzmZfL5qHgLJ3p/w8esllSRZyo7VhD/ik6Z
	 O4jL0VvbTUF/w38HnclyHExw8jFCPF6z5Lxfh4pj2m/ROdUJNsdLyrsXC8zTeSdK380mh
	 PbiKn3qLGMYfGXMqdYmseqQ7IyHMFvnfPCJKAheBBerMLEiUIBTMJTV7GLbGPksFT6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946223;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=OBfOQUn5rKElE1RFnwaBvqvGsXTRDXvUunrrIpFCiIA=;
	b=bUAlXP2wI8XnndecyfKr0WiYCxq329bEW65NDJ5hosGQn3o2AcSb7Hx6O6KpqWEXrdvU
	 p/0yaJLrCOw0FiQqs3QvZ4suvFxJTtI76n4LGMH3RC0PCx6XKhOlDOeB+/AcAyPMf3rh7
	 7fNlTwv6WdfNNpBdFKdcYCadrEf0/VcExS5eCKTyknPd3vuAWyFpdvI/0uIPPsRHErQGu
	 Y8oqF61hRxHc5Mf+LMqpM0ClFu71h+jd6gkF3kJves1z9huTRtjpxgRwlkrQu5RTzyGE2
	 QEvezws4OLldZhgJ+o0g4+KR6O9RGP4PPAYEpJC1cFEudFZgLU/8A8i4SBFCStm79xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jUsRbs4y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183C7606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jUsRbs4y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD521F00936;
	Thu, 10 Dec 2026 23:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946222;
	bh=OBfOQUn5rKElE1RFnwaBvqvGsXTRDXvUunrrIpFCiIA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=jUsRbs4yquh33l7g+A1eGhG0vpyMFVVmqPbcXbdYTgc0umHJc61OD8kkGZLqJtoal
	 dsWFMC1XBpPviQGxJlhRZpIWfbOl1MZPUrrTvAE5tQzms0vPH6spZ4G+1mlb7ClLa9
	 lICYp2EN8NTaaKjqVSgTPEWzDao1/CPT4Tu/yOZU=
Date: Thu, 10 Dec 2026 15:43:42 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,willy@infradead.org,
	vbabka@kernel.org,shikemeng@huaweicloud.com,senozhatsky@chromium.org,
	pfalcato@suse.de,nphamcs@gmail.com,minchan@kernel.org,ljs@kernel.org,
	liam@infradead.org,kasong@tencent.com,jannh@google.com,jack@suse.cz,
	dev.jain@arm.com,chrisl@kernel.org,baoquan.he@linux.dev,baohua@kernel.org,
	shivankg@amd.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261117-unused-sym-mm-v2-3-2f845e94dd50@amd.com>
References: <20261117-unused-sym-mm-v2-3-2f845e94dd50@amd.com>
Subject: [merged mm-nonmm-stable] mm-swap-remove-unused-folio_to_swp_tb.patch removed from -mm tree
Message-Id: <20261210234342.DBD521F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/swap: remove unused folio_to_swp_tb()
has been removed from the -mm tree.  Its filename was
     mm-swap-remove-unused-folio_to_swp_tb.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shivank Garg <shivankg@amd.com>
Subject: mm/swap: remove unused folio_to_swp_tb()
Date: Tue, 17 Nov 2026 07:16:50 +0000

Its last users were removed in commit 0d6af9bcf383 ("mm, swap: use the
swap table to track the swap count").

Link: https://patch.msgid.link/20261117-unused-sym-mm-v2-3-2f845e94dd50@amd.com
Signed-off-by: Shivank Garg <shivankg@amd.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>

 mm/swap_table.h |    5 -----
 1 file changed, 5 deletions(-)

--- a/mm/swap_table.h~mm-swap-remove-unused-folio_to_swp_tb
+++ a/mm/swap_table.h
@@ -126,11 +126,6 @@ static inline unsigned long pfn_to_swp_t
 	return swp_tb | __flags_to_swp_tb(flags);
 }
 
-static inline unsigned long folio_to_swp_tb(struct folio *folio, unsigned char flags)
-{
-	return pfn_to_swp_tb(folio_pfn(folio), flags);
-}
-
 static inline unsigned long shadow_to_swp_tb(void *shadow, unsigned char flags)
 {
 	BUILD_BUG_ON((BITS_PER_XA_VALUE + 1) !=
_

Patches currently in -mm which might be from shivankg@amd.com are


