Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381482;
	b=IXyUy4FPhgH6kQLDt3GYwjPAyeJJRa3xy68cFXcA5lnIxaloSPeAcSMMhBKMYo16qWA6
	 7B1+bkBwNdu95dh/AIuLMT5BseftGhV9lL8RETkZmUl6AOyLU4fDc2uwypFoc2/Hi8D2S
	 RIux7g0FGnO4b2hntREm5GdFrDhWeR0kfCiQLw7OPyv6bueLm8ffEid7Zql1yRcjb6q+M
	 xB/6+N6taKPiPPdlJezeWCoadlqOEzziKlxy5IgFrp+k+H1YjQe6xqyRL/8rtb7lO+R1n
	 qVXCn03tWiD5/zPVQRq16RgIawgvshgtvTpSRdcWfkos9rsj5LeX6/F8D/HpwFBNokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381482;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QUWjO/oC4LkEksMZoWjCgvtv5eChUvsoMFk6cFX7XEU=;
	b=1tSYSyiE1Fdsg6/0aGeQ8UEl/SLydP+QWDvB/idx5N8mL27KfZ9g0pwiIGGWR1pDMxty
	 CQBd5EOQed5s++8+0Q8Ikt3Gvdi7PuQ4JWqFrOW/hpi59DtRacknXTWxpVW58mguM/Mv6
	 PCot8RSXjxGXQIvvZ1sqT6X/4qjny5grwNBy+nqFxkExhW6biR0kQ9SO9PZxnEcRM1+dV
	 t6DW5pcoS/9bbZpZpj/pxDGr7u4QVoG5x8AqvDXiCU+u8sK+LL14K3qU7LOvHFvWHHuna
	 A/x/K4Thzpy4F9qWWizngzk7y+BW56L89BgFwyq/I74cOdNsL6dkp2AduyqPOjuRBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2LCi1sHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B933B606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2LCi1sHg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA751F00936;
	Wed, 16 Dec 2026 00:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381482;
	bh=QUWjO/oC4LkEksMZoWjCgvtv5eChUvsoMFk6cFX7XEU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2LCi1sHgFmNQx6A4lKN/Ery+8kEnQ2wCAULFMdubv6B8tNj5Pm+ntTQc4KaJzbHpS
	 bdkTcAVcLtxn8sAGbTyyah3ZIqAqSIsneWdl3gzXuJYkoAaOmC+37sDBgDtSk9XkPO
	 hXBYf5yiNo0C0Muv3jFJ3AnFlYkaJe3b8dMqXU+w=
Date: Tue, 15 Dec 2026 16:38:02 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vivek.kasireddy@intel.com,vbabka@kernel.org,surenb@google.com,
	skhan@linuxfoundation.org,shy828301@gmail.com,shakeel.butt@linux.dev,
	sashal@kernel.org,rppt@kernel.org,rostedt@goodmis.org,
	roman.gushchin@linux.dev,ritesh.list@gmail.com,rientjes@google.com,
	riel@surriel.com,rdunlap@infradead.org,rakie.kim@sk.com,pfalcato@suse.de,
	peterx@redhat.com,osalvador@kernel.org,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,mhocko@suse.com,mgorman@suse.de,
	matthew.brost@intel.com,mason@kernel.org,ljs@kernel.org,lihongfu@kylinos.cn,
	lihongbo22@huawei.com,liam@infradead.org,lance.yang@linux.dev,
	kraxel@redhat.com,kas@kernel.org,jthoughton@google.com,
	joshua.hahnjy@gmail.com,joern@lazybastard.org,jinmengzhou22@gmail.com,
	jiaqiyan@google.com,jgg@ziepe.ca,jannh@google.com,hughd@google.com,
	harry@kernel.org,hannes@cmpxchg.org,guillaume@morinfr.org,gourry@gourry.net,
	dave@stgolabs.net,corbet@lwn.net,byungchul@sk.com,brauner@kernel.org,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,azpijr@gmail.com,
	axelrasmussen@google.com,apw@canonical.com,apopple@nvidia.com,
	aneesh.kumar@kernel.org,almasrymina@google.com,ak@linux.intel.com,
	airlied@redhat.com,aarcange@redhat.com,david@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-22-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-22-c58829b0625c@kernel.org>
Subject: [merged mm-stable] hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch removed from -mm tree
Message-Id: <20261216003802.6EA751F00936@smtp.kernel.org>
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

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: hugetlbfs: zero all hugetlbfs-specific fields of new inodes
Date: Tue, 08 Dec 2026 15:50:14 +0100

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

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-22-c58829b0625c@kernel.org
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
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>

 fs/hugetlbfs/inode.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes
+++ a/fs/hugetlbfs/inode.c
@@ -903,7 +903,6 @@ static struct inode *hugetlbfs_get_root(
 		simple_inode_init_ts(inode);
 		inode->i_op = &hugetlbfs_dir_inode_operations;
 		inode->i_fop = &simple_dir_operations;
-		HUGETLBFS_I(inode)->resv_map = NULL;
 		/* directory inodes start off with i_nlink == 2 (for "." entry) */
 		inc_nlink(inode);
 		lockdep_annotate_inode_mutex_key(inode);
@@ -1210,6 +1209,7 @@ static struct inode *hugetlbfs_alloc_ino
 		return NULL;
 	}
 	p->vfs_inode.i_mode = 0;
+	memset_after(p, 0, vfs_inode);
 	return &p->vfs_inode;
 }
 
_

Patches currently in -mm which might be from david@kernel.org are


