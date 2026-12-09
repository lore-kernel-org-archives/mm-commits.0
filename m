Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795063;
	b=Q2Mn41yWJajNEdTiqxncEEuczpQNIyuIaYgSIOwXcGjm3d3lwV4ZrspSdF6qNjfrdDy+
	 5dlHyFpN6+bG2f8MXBcIJwEq9X/7UyBM8cMlwWP9VVLBCIlJazAPoGPra6XiU/iTGtL8t
	 ob54crL4SUWI3/TDXIBkCCHkGxtB8jSTlDQgDArgOQ154CrFqhlBwKxDR+K7GBz9jKgSH
	 e3hXi5CSVvH4WO51wryheJ/l1KyBh3EeSeM9DF/nttWRcg930pQvNS7OQHLQ93Ve6UXL7
	 nnohe3xRkY+5vhD/3UaMNvA1yZrZN8GWpFkoLXLdNiU3Qan7szrlUAR6ATfoKPTINbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795063;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=D6XONSyvro0SKMYDJ/NrsjgzQ/8/GgBxoj+9VLfl4GQ=;
	b=Zkoqo47OjA+tuJ8TaV4xT4mtfPHjM0Lp/92EqvkMUZ1aYoQJxdqxIxLqhfUuy/Ybr1cV
	 vp1VjZZYw7nDFRbcYNvWRAQ+6wZDS1B+DlKy3DQ/CUNFdBQAjUiuwjmUNcDitf6Oy4uaO
	 rY0GZ2nQis67jGs4J1kYJdLtM9HiwvxvZ2nJrtUJlBoZir56bVrbH7BFUnUoIe9UKo8qq
	 +v/DmXdMRsmF9knvuRJ1xMsIJteCxdiFVwNG5SRgi5/5TJvkMsdlrX6ygqdHNvE/ENCe/
	 qdBqpAzlTz5ZHrB0I07Bj6aS4/mk7gl9vtOx2ijZli6edm3MWBQUQFeW7uwSsZ9KldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ORAoYy+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4B5606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ORAoYy+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486A41F00936;
	Wed,  9 Dec 2026 05:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795063;
	bh=D6XONSyvro0SKMYDJ/NrsjgzQ/8/GgBxoj+9VLfl4GQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ORAoYy+rlE5b3GfappiOtXtA4cww7t4DeGxMuukcAnAHQXICR9LY99Z4zPEzGgZKr
	 iC8s7jjHBa83d8ixIuIhD8K/z4ngUc3pJK3ZKRtGDnPx6k8x/SO40/RTkrE7pqFzxJ
	 BtAb0sycOyONfGE6jQr/0ojRGKzozuNyw0wNOsAw=
Date: Tue, 08 Dec 2026 21:44:22 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,yosry@kernel.org,
	vbabka@kernel.org,usamaarif642@gmail.com,surenb@google.com,
	shikemeng@huaweicloud.com,ryncsn@gmail.com,rppt@kernel.org,nphamcs@gmail.com,
	neil@brown.name,mt4022@columbia.edu,mhocko@suse.com,mason@kernel.org,
	ljs@kernel.org,liam@infradead.org,kasong@tencent.com,hch@lst.de,
	hannes@cmpxchg.org,hanchuanhua@oppo.com,david@kernel.org,chrisl@kernel.org,
	chengming.zhou@linux.dev,baoquan.he@linux.dev,baohua@kernel.org,
	josef@toxicpanda.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104-swap-fixes-v2-3-204be064be5b@tencent.com>
References: <20261104-swap-fixes-v2-3-204be064be5b@tencent.com>
Subject: [merged mm-stable] mm-swap-account-synchronous-swap-reads-as-memory-stall.patch removed from -mm tree
Message-Id: <20261209054423.486A41F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/swap: account synchronous swap reads as memory stall
has been removed from the -mm tree.  Its filename was
     mm-swap-account-synchronous-swap-reads-as-memory-stall.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Josef Bacik <josef@toxicpanda.com>
Subject: mm/swap: account synchronous swap reads as memory stall
Date: Wed, 04 Nov 2026 00:18:16 +0800

Swap-ins from SWP_SYNCHRONOUS_IO devices such as zram are no longer
counted in PSI memory pressure or in the swapin and thrashing delays of
delay accounting.  Refaults of the workingset from zram, the main input
to userspace OOM handlers like lmkd and systemd-oomd on zram systems,
become invisible in /proc/pressure/memory.

swap_read_folio() opens the accounting window with
psi_memstall_enter() and delayacct_swapin_start() and, per its comment,
means to count the submission time.  For synchronous devices the
submission is the entire read: swap_bdev_submit_read() does
submit_bio_wait() and completes the folio.  Since reads are batched in
a swap_iocb, swap_read_folio() only queues the folio with
swap_add_folio(), and the bio is submitted later by swap_read_submit()
in the caller, e.g. swapin_sync(), after the window has been closed.
By then the folio is uptodate and unlocked, so the fault does not wait
on the folio lock either and the read time is not counted anywhere.

Fix by submitting synchronous reads from within swap_read_folio(), as
was done before the batching, rather than from the caller.  This gives
up batching of readahead for synchronous devices, which do their I/O
inline anyway, in exchange for keeping the accounting simple and in one
place.

Link: https://patch.msgid.link/20261104-swap-fixes-v2-3-204be064be5b@tencent.com
Fixes: dda8fb68b590 ("mm/swap: also use struct swap_iocb for block I/O")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Cc: Chris Li <chrisl@kernel.org>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Usama Arif <usamaarif642@gmail.com>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Chuanhua Han <hanchuanhua@oppo.com>
Cc: Mani Tofigh <mt4022@columbia.edu>
Cc: NeilBrown <neil@brown.name>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Chris Mason <mason@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>

 mm/page_io.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/mm/page_io.c~mm-swap-account-synchronous-swap-reads-as-memory-stall
+++ a/mm/page_io.c
@@ -500,6 +500,13 @@ void swap_read_folio(struct swap_io_ctx
 	zswap_folio_swapin(folio);
 	swap_add_folio(ctx, folio, READ);
 
+	/*
+	 * Synchronous devices do the whole read at submission time, submit
+	 * it here so that it is accounted as memory stall and delay.
+	 */
+	if (synchronous)
+		swap_read_submit(ctx);
+
 finish:
 	if (workingset) {
 		delayacct_thrashing_end(&in_thrashing);
_

Patches currently in -mm which might be from josef@toxicpanda.com are

mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks.patch

