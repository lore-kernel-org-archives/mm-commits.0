Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942392;
	b=rU5n/8AmSRdEua8iBsp2zME5MwxCd1prTEFyI1rUDj3ZkH1oaFG2GGNYb/WC7f9+9Ukz
	 dRh1ONalSug99QmuqucwExijicEHn/yLKX4rtJ4I3wW8xSur+/RmHsCeGiqoc73AmFlQy
	 ieItnC6ADYNcYdSM3SnLhkyDhveDvtkrzk3BD+xOhcLybE9JVsc8EljfZgTVHrOQON0Oy
	 9qB0qWcPofg6J+bjkxyUYyX/kDLAOaj5q3e5aDh58IOpglsMvmdTYHkV8Hud20v4qny/1
	 N0GKGUUcc62JhzFgYzRiAcHpwHM1y74PycAEwT6fFAK+WL8JbIJAOTPurkG66gGNjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942392;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9nwmpInQ5gjYRyvW9Xa+d/ite11nPCwX3ICjwUIuvR4=;
	b=d4oFD6tXFlGYLGyFzEeEE9Uz8GEwBc/u/fNvy5qLeXWJJEjOBr3AmqeM7E/lP0Y+k+gA
	 rUJysXoNH3GxlBlKBazmbDSBQwoC37FWTr6eO/wB3r91In5fFUZth6X3FhfrkfvrrlJ13
	 v7RvogkzFWt7MpqXgYw255RHYrJdO6duxlaY2Cl+vwj2Xrp0HbncfN/A2NnKEaaZmWVyW
	 goQGbDla1XaflbWWz5nBvcTXyVOP7efb3A9QAsUbuOeyHnYftDEpLBTku/7xLtZj3M/6A
	 UBUP1xnIITg7RZ5ovjW2yVSQ2YLeuUeEQny0RntTt9mHTIXthazs/aXtXDNVMS6yJvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yJEFkbNs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8264606A325;
	Thu, 10 Dec 2026 22:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yJEFkbNs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A721F0092B;
	Thu, 10 Dec 2026 22:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942392;
	bh=9nwmpInQ5gjYRyvW9Xa+d/ite11nPCwX3ICjwUIuvR4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yJEFkbNsslpLP/PuTftHE1N2iQu0TaBr4ymbtsIJHrXVvkPtMKc+ZQLa85aAjEB9E
	 A0sqk4zCRH7vPGPEcC2dLpnyE1MYgh4HtUsGivVrc6vMAz6jUV1XKNWMY+iKrwlZE/
	 JbUbz/AvTTPlsbWXWzm4SoBHLTvFCRjxqWa5+e5w=
Date: Thu, 10 Dec 2026 14:39:51 -0800
To: mm-commits@vger.kernel.org,will@kernel.org,vivek.kasireddy@intel.com,
	vbabka@kernel.org,svens@linux.ibm.com,surenb@google.com,
	stable@vger.kernel.org,skhan@linuxfoundation.org,rppt@kernel.org,
	riel@surriel.com,rdunlap@infradead.org,peterz@infradead.org,
	peterx@redhat.com,osalvador@suse.de,osalvador@kernel.org,npiggin@gmail.com,
	nao.horiguchi@gmail.com,muchun.song@linux.dev,mhocko@suse.com,
	mgorman@suse.de,luojiajun3@huawei.com,ljs@kernel.org,linmiaohe@huawei.com,
	liam@infradead.org,leitao@debian.org,kraxel@redhat.com,josef@toxicpanda.com,
	jgg@ziepe.ca,hughd@google.com,hca@linux.ibm.com,gourry@gourry.net,
	gor@linux.ibm.com,david@kernel.org,corbet@lwn.net,borntraeger@linux.ibm.com,
	baolin.wang@linux.alibaba.com,arnd@arndb.de,apw@canonical.com,
	aneesh.kumar@kernel.org,airlied@redhat.com,agordeev@linux.ibm.com,
	ackerleytng@google.com,4ncienth@gmail.com,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116-fixes_hugetlb-v2-11-4dd9e94ea9ac@kernel.org>
References: <20261116-fixes_hugetlb-v2-11-4dd9e94ea9ac@kernel.org>
Subject: [merged mm-stable] hugetlbfs-do-not-grow-a-sealed-file-in-mmap.patch removed from -mm tree
Message-Id: <20261210223952.54A721F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: do not grow a sealed file in mmap()
has been removed from the -mm tree.  Its filename was
     hugetlbfs-do-not-grow-a-sealed-file-in-mmap.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: hugetlbfs: do not grow a sealed file in mmap()
Date: Mon, 16 Nov 2026 19:29:32 +0100

hugetlbfs_file_mmap() grows a file when a writable mapping extends beyond
EOF. We are missing seal checks similar to hugetlbfs_setattr() and
hugetlbfs_fallocate(), allowing a user to grow a file that has F_SEAL_GROW
set.

To fix it, skip the resize when F_SEAL_GROW is set; mmap() still succeeds
without growing the file.

We currently also allow CoW mappings to grow a file. Disallowing this,
maybe even only for read-only file descriptors, could break existing
userspace, so we have to be more careful. QEMU's file backend is an
example user that might rely on such things, and would suddenly start
getting SIGBUS when faulting in memory outside EOF.

So be careful and focus on F_SEAL_GROW for now.

Fix generated by an LLM and sent by Chris Mason in private.

[david@kernel.org: drop comment; simplify+extend description]
Link: https://patch.msgid.link/20261116-fixes_hugetlb-v2-11-4dd9e94ea9ac@kernel.org
Fixes: ff62a3421044 ("hugetlb: implement memfd sealing")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song <muchun.song@linux.dev>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
  Link: https://lore.kernel.org/20261116-fixes_hugetlb-v2-11-4dd9e94ea9ac@kernel.org
  Link: https://lore.kernel.org/179460657279.482102.3328777708780344971.b4-reply@b4
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Breno Leitao <leitao@debian.org>
Cc: Will Deacon <will@kernel.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: Daehyeon Ko <4ncienth@gmail.com>
Cc: luojiajun <luojiajun3@huawei.com>
Cc: Ackerley Tng <ackerleytng@google.com>
Cc: <stable@vger.kernel.org>

 fs/hugetlbfs/inode.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-do-not-grow-a-sealed-file-in-mmap
+++ a/fs/hugetlbfs/inode.c
@@ -157,7 +157,8 @@ static int hugetlbfs_file_mmap(struct fi
 		goto out;
 
 	ret = 0;
-	if (vma_test(vma, VMA_WRITE_BIT) && inode->i_size < len)
+	if (vma_test(vma, VMA_WRITE_BIT) && inode->i_size < len &&
+	    !(HUGETLBFS_I(inode)->seals & F_SEAL_GROW))
 		i_size_write(inode, len);
 out:
 	inode_unlock(inode);
_

Patches currently in -mm which might be from mason@kernel.org are

kfence-use-a-nofault-store-to-zero-the-guard-page.patch
mm-filemap-update-the-folio-order-range-atomically.patch
mm-userfaultfd-account-memory-allocated-for-unmap-events.patch
mm-userfaultfd-drop-fork-context-reference-outside-event_wqhlock.patch
mm-madvise-dont-declare-oom-for-madv_willneed-swapin.patch
mm-mprotect-fix-unpaired-notifier-start-at-address-0.patch
mm-list_lru-fix-xarray-node-leak-at-destroy.patch
mm-list_lru-charge-per-memcg-lists-and-xarray-nodes.patch
mm-cachestat-count-each-page-only-once.patch
mm-cachestat-restart-the-walk-after-each-entry.patch
percpu-queue-the-balance-work-on-an-unbound-workqueue.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch
mm-mglru-count-all-generations-as-evictable.patch
mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch
mm-mglru-report-root-reclaim-to-memorypressure_level.patch
mm-hugetlb-fix-truncated-copy-result-in-uffdio_copy.patch
hugetlbfs-fix-deadlock-between-hole-punching-and-memory-failure.patch
hugetlbfs-recheck-the-vma-range-after-the-lock-wait.patch
mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch
hugetlbfs-seal-shm_hugetlb-files-against-growth.patch
mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch
mm-hugetlb_cgroup-track-in-use-folios-per-cgroup.patch
mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch
mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch
mm-make-mm_count-an-atomic_long_t.patch

