Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754059;
	b=g6Ye6u3UNgfIC2zVZCn6MY28zVV+fYZAW8JP7KnN6Buqk+Nr5p0pflqc7ayIf3r/aLcc
	 iAoXBAt+3LAdNVF+br5KS06DwFEO+hzlidLMbNdjwYPi8PomZ/zMJu9Z421jh7ONwtSxp
	 hEDzVHA71wEn6sIlfyxe2G4ZpK/sITk7qErzv/iVf02bpgJctFtK650yghGS0hWp8/C1t
	 p8oIRWSTG6aLwoBm5mjFQS4rKfYP7LnfgTGnZs/bkTrLU02U+tXEcryW0BE26HPQcEmWU
	 ONP+eL67e82DdP8akSxk9MILmWbCu0A23/J66AfD8MHdh0REvXnuGOzcr2JFwQ757cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754059;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=IlCMzdxWlYD7Gk1FwwO5W85eGoNlp3k2nsrrkPP+YDo=;
	b=DQdoV/JMfQWD6iZgCMLrpPL0qwXZzL8/jWo7YNKvAEqrxGzDslLVlG5+rbMRIONH/mft
	 +WL5x0li1xjvf73AP1hH2of89nZpM38gqCPRe45dZXiv3wudCR6+fZQI/p1VgQBS7UbX9
	 lKbbW+fjo3CkBgCHpPjplybTGQPBeKuDALTGUkD0QwBDLwQZh2XOkDUGzSOtDjBClzmWB
	 OCmQ+gpXb9qQzJZq4U9yBR6NNtHuUR1lJZOn8yBSp7d1qoR/lA9XSJvfnj9pj+KEyr6Jc
	 IGF4ejJ2yAvZaLWlYBdOhjDdIQ+/gVw+D+W26t0o9fIe95+dzxm5s18s0Zc2qasmwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="QRhJh3/Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8053A606A330
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QRhJh3/Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6061F0092B;
	Tue,  8 Dec 2026 18:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754059;
	bh=IlCMzdxWlYD7Gk1FwwO5W85eGoNlp3k2nsrrkPP+YDo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=QRhJh3/ZyEWEQBvV5HF9J+omGzVvC8pdwA85Ajx3uhHG2RFIsCqmCz3QecLY22SrB
	 EArQXFcBBuhyQMG4e1DVh5PopibQwA8V1EpHHmuLjlAeFhJNKSAOH0W+nFKI3NmJp9
	 KVXjBkBw3CnEX1xoYtSaRvnwvo8H464+TJoYbRU0=
Date: Tue, 08 Dec 2026 10:20:58 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch removed from -mm tree
Message-Id: <20261208182059.4A6061F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: zero all hugetlbfs-specific fields of new inodes
has been removed from the -mm tree.  Its filename was
     hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: hugetlbfs: zero all hugetlbfs-specific fields of new inodes
Date: Thu, 03 Dec 2026 12:37:48 +0100

hugetlbfs_get_inode() initializes the seals of new hugetlbfs inodes, and
the hugetlbfs inode tracepoints record them.

However, we don't initialize the seals in two cases:

 (1) For the root inode through hugetlbfs_get_root()

 (2) For an inode that alloc_inode() destroys right away because
     inode_init_always() failed.

Consequently, when such an inode is evicted or destroyed with the
tracepoints enabled, we record stale seals, and KMSAN reports an
uninit-value.

Reproduced by closing a hugetlb memfd with seals, and mounting and
unmounting hugetlbfs with the hugetlbfs_evict_inode tracepoint enabled:
the root inode reports the seals of the memfd.

Let's fix it by zeroing all hugetlbfs-specific inode fields when
allocating the inode in hugetlbfs_alloc_inode().

We can now drop the manual initialization of resv_map in
hugetlbfs_get_root().

This has low urgency, as it only affects the tracepoints. No need to CC
stable.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org
Fixes: 318580ad7f28 ("hugetlbfs: support tracepoint")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Oscar Salvador <osalvador@kernel.org>
Cc: Hongfu Li <lihongfu@kylinos.cn>
Cc: Jinmeng Zhou <jinmengzhou22@gmail.com>
Cc: Mina Almasry <almasrymina@google.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Guillaume Morin <guillaume@morinfr.org>
Cc: Yang Shi <shy828301@gmail.com>
Cc: James Houghton <jthoughton@google.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Harry Yoo <harry@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Sasha Levin <sashal@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Hongbo Li <lihongbo22@huawei.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Andi Kleen <ak@linux.intel.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Joern Engel <joern@lazybastard.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>

 fs/hugetlbfs/inode.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes
+++ a/fs/hugetlbfs/inode.c
@@ -905,7 +905,6 @@ static struct inode *hugetlbfs_get_root(
 		simple_inode_init_ts(inode);
 		inode->i_op = &hugetlbfs_dir_inode_operations;
 		inode->i_fop = &simple_dir_operations;
-		HUGETLBFS_I(inode)->resv_map = NULL;
 		/* directory inodes start off with i_nlink == 2 (for "." entry) */
 		inc_nlink(inode);
 		lockdep_annotate_inode_mutex_key(inode);
@@ -1207,6 +1206,7 @@ static struct inode *hugetlbfs_alloc_ino
 		hugetlbfs_inc_free_inodes(sbinfo);
 		return NULL;
 	}
+	memset_after(p, 0, vfs_inode);
 	return &p->vfs_inode;
 }
 
_

Patches currently in -mm which might be from david@kernel.org are

mm-mprotect-dont-skip-uffd-marker-install-when-racing-with-pte-table-reclaim.patch
mm-userfaultfd-prevent-poison-marker-loss.patch
mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch
mm-hugetlb-preserve-reservations-when-shrinking-on-highmem.patch
mm-hugetlb-account-temporary-folios-separately.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch
mm-memfd-recheck-the-page-cache-before-allocating-a-hugetlb-folio.patch
mm-hugetlb-count-again-if-the-reserve-map-shrank.patch
mm-hugetlb-account-restored-reservations-before-freeing-folios.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush.patch
mm-userfaultfd-reject-dax-mappings.patch
mm-filemap-avoid-retrying-faults-on-uffd-wp-markers.patch
mm-rmap-dont-fail-unmapping-hugetlb-folios-from-private-vmas.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

