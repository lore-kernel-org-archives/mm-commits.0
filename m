Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946222;
	b=H/06CVV1rVXRA+0ai8DPRyNXfUcDadQpA7fYqoie6xwGPbzPvY7dCbxxPe5PrpFqwkf4
	 RCLwLJUwZJ4ERjLifLz7vyQDti63gviJBinkeeBC0kNx3cxyAIfDhjt1J4zyhWqBj+eSZ
	 M4io0wAMZRgEJPl6xvanqaJNXuVwxWxSwxZvkvSbNud62A7eTs6WuabdU1AHi1j2Uje7c
	 MkvO4nX/cocNwLLvpMDb1Ir539HRFSP2yP1dQbbzRzWwWuE4ZFm+Gvg7Dx+BPuY3+J9JC
	 zC1BDqEygxTdk+TE6oSy4s6yuF8imG2ED2McZnSRgieu444uny3ZrXILVFjjfWt4brQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946222;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6HkkbcdGdOPULBD7YG7fnjRnkGxS529cnFD2FZ5aEKg=;
	b=m2/8Vb/DM9o3UdB2ufttncSGJpyS0WXwMcSioZTHm1FYIkimoSddlwUYFARs4E5bJb6i
	 sqhhogbka4lBGiw0LJofHfil4H8stDsVV36AcUFiJx/8CJsSPLvwgPhqN4maar1NpiuLO
	 QtbNV9mdZGGmMe9oTEkBsoU2E7J8YmO/pioUl8EwfMbs/KX4KnjgFF4FKNOCT4HxyEO1M
	 v5P+LBLWL9oQBcHQhl6V6zdPOclsFXQc0UP2JKIB4mZ1j2cuIWXvBgqIkLqpHmtTQ5AyC
	 RgdQDQzZXrEMzuvnthDnaCXrE6/vPg4GXv9mCUUFLqLeUUT2FLCKf9K6YD08FjETJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zceOpdw9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF92606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zceOpdw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C5F1F00936;
	Thu, 10 Dec 2026 23:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946221;
	bh=6HkkbcdGdOPULBD7YG7fnjRnkGxS529cnFD2FZ5aEKg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zceOpdw9MO0IMHTOoAo4a66P4zwB0lQ9RPalUJ8HoLs67Izf1+9/GJIjANMbT/8Ps
	 7Aqgd1RznzkBaZSh6x5YTmnJktYOEFUlM4RJz3diQkpXLPvOEpp5eguDtDBHiFu6XQ
	 Mvh4n7L1zv1D/WBKGgrUbd7bHVnUxyUg0gVFvntQ=
Date: Thu, 10 Dec 2026 15:43:41 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,willy@infradead.org,
	vbabka@kernel.org,shikemeng@huaweicloud.com,senozhatsky@chromium.org,
	pfalcato@suse.de,nphamcs@gmail.com,minchan@kernel.org,ljs@kernel.org,
	liam@infradead.org,kasong@tencent.com,jannh@google.com,jack@suse.cz,
	dev.jain@arm.com,chrisl@kernel.org,baoquan.he@linux.dev,baohua@kernel.org,
	shivankg@amd.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261117-unused-sym-mm-v2-2-2f845e94dd50@amd.com>
References: <20261117-unused-sym-mm-v2-2-2f845e94dd50@amd.com>
Subject: [merged mm-nonmm-stable] mm-swapops-remove-unused-make_guard_swp_entry.patch removed from -mm tree
Message-Id: <20261210234341.B6C5F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/swapops: remove unused make_guard_swp_entry()
has been removed from the -mm tree.  Its filename was
     mm-swapops-remove-unused-make_guard_swp_entry.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shivank Garg <shivankg@amd.com>
Subject: mm/swapops: remove unused make_guard_swp_entry()
Date: Tue, 17 Nov 2026 07:16:49 +0000

make_guard_swp_entry() was added in 7c53dfbdb024 ("mm: add
PTE_MARKER_GUARD PTE marker"), has never had a caller, and none has
been posted in 2 years.

Link: https://patch.msgid.link/20261117-unused-sym-mm-v2-2-2f845e94dd50@amd.com
Signed-off-by: Shivank Garg <shivankg@amd.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Dev Jain <dev.jain@arm.com>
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

 include/linux/swapops.h |    5 -----
 1 file changed, 5 deletions(-)

--- a/include/linux/swapops.h~mm-swapops-remove-unused-make_guard_swp_entry
+++ a/include/linux/swapops.h
@@ -306,11 +306,6 @@ static inline swp_entry_t make_poisoned_
 	return make_pte_marker_entry(PTE_MARKER_POISONED);
 }
 
-static inline swp_entry_t make_guard_swp_entry(void)
-{
-	return make_pte_marker_entry(PTE_MARKER_GUARD);
-}
-
 struct page_vma_mapped_walk;
 
 #ifdef CONFIG_ARCH_HAS_PMD_SOFTLEAVES
_

Patches currently in -mm which might be from shivankg@amd.com are


