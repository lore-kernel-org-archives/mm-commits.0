Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381569;
	b=f5HtDImB6NoLy3Nakw4/Yvl6dVH7BSzB+BvHJQj3QmSqKvBulSuvW3oLdrsMcaItJ4UN
	 TdmJUfjaptjymjPHNrJ5KQKk4iBoWbwri8Bnek94Ixjr6v/Jzlxh5MWNXTJTusvHBUyLb
	 TxN6lCB7MuroYBINMyzAw+Opo5+fd/VbGIg/x4y9eyv6b9OMciJy4xF19+Cr+eDEYhNsX
	 n4wZe3DqQAIDgFACiduxZa+ByfP/WFKDuRPF6tSzUGZaZhVZV+FMxDExtJ79OxAF7at5U
	 EN4VmgdmOnyxmCybQLdzvaA0JUJC+QGLFOj/lRKhYnQ8q0Ixw3VmR9NXUlOW5a1pKhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381569;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ij10uBM5UQdJjZK4bdcqM/9oiPBix4E6a9BGKQlnvlM=;
	b=YHiXdhkATChUsWA+R/mHSOn5MgNnnr5wpyFYA+h0wu5s6GvWeEpkUPoYIJTQxbupeCew
	 igGXf7/nBfXgLU4/GsOzznDQhkQkI0/mTvnTy9+nvx6pBoqgRAtGeDYVp68c6NqL3331b
	 f5YhxzOFay+Lqo7PduHuU9kuB3J9PxMk430zFDxaVrno3WXtzyKSQH+cQeHgb5IKUeKvX
	 sElhV6qF8wuJnquK9GBFvEEKQUQgve76rItrpBGZhbQMKea/7lC4NoBxiicHNAlLqBtDS
	 VNZA1eROto9wTigRSDZ/vHJhOAlMoJ8diJJmXuXhtw8t9cYtq8dJlQEuuZDnm5fzI1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0k0QMYPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCC6606A31D;
	Wed, 16 Dec 2026 00:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0k0QMYPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263E71F00936;
	Wed, 16 Dec 2026 00:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381569;
	bh=Ij10uBM5UQdJjZK4bdcqM/9oiPBix4E6a9BGKQlnvlM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0k0QMYPfD+PVyTDLNOQGP2w+dwl5iSE5Sy1Xoo5TZY/DIRVDYqJz/tgcSy+A3XaUJ
	 DmlOEVLlhZNYMHCCvSpX78VyTAnXADZTuMHbu4EJJVx9BvHL8cHCKFoS+vaFJcEkpc
	 fsNbZYItjdeAL/dFqv28vgcLXz8+SWDnRCmXdBok=
Date: Tue, 15 Dec 2026 16:39:28 -0800
To: mm-commits@vger.kernel.org,yangge1116@126.com,stable@vger.kernel.org,
	rppt@kernel.org,osalvador@suse.de,muchun.song@linux.dev,david@kernel.org,
	lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
References: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
Subject: [merged mm-stable] mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch removed from -mm tree
Message-Id: <20261216003929.263E71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: always wait for free_hpage_work in test_pages_isolated()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: mm/hugetlb: always wait for free_hpage_work in test_pages_isolated()
Date: Tue, 08 Dec 2026 21:15:18 +0800

wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work) when
hpage_freelist is empty, but free_hpage_workfn() calls llist_del_all()
first, which leaves hpage_freelist empty, and only then walks the detached
chain, restoring the vmemmap and freeing each folio with cond_resched() in
between.  The list gives no indication that the work is still in progress:
while the worker is walking the detached chain, hpage_freelist stays empty
and the folios are neither in the hugetlb pool nor in the buddy allocator.

test_pages_isolated() can therefore run in that window, find
PageBuddy(page) == false for the folios that are still being freed, and
fail with a spurious -EBUSY.  cma_alloc() then returns NULL although the
memory is already free.

Flush unconditionally; flush_work() returns immediately when the work is
not queued or running.

Link: https://patch.msgid.link/20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn
Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Ge Yang <yangge1116@126.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |    3 ---
 1 file changed, 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated
+++ a/mm/hugetlb.c
@@ -3062,9 +3062,6 @@ int replace_free_hugepage_folios(unsigne
 
 void wait_for_freed_hugetlb_folios(void)
 {
-	if (llist_empty(&hpage_freelist))
-		return;
-
 	flush_work(&free_hpage_work);
 }
 
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are


