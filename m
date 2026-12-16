Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381649;
	b=FC9b0YsQWLkKMgxCpiKS7ADVQi9Z5CGRAhpIFiwHu+tqwZWDXjnwJvfLZCs93WU8TllU
	 Owr8Q7HlOEvHX06IQPlhwaUi2dEKb9rUyRiHG8XJumRgwvBeLrjsEJxQ56FEz+5dljfXH
	 JNmz75j4VTw1D1JxuC6YgFhqm22zPt2MaSdQnalBxSl1Z+tAmtQMUB5TUdClg3HC5s411
	 5xcA56RfsIicTSjuZHAT3vm4QRb93glrqmKOC6EpFq7KILW+ag3vIVaU+7ru14Db/0qD2
	 vNKSsFSjp/p6MJPItRrtmiPK0BBHSqYXbu2qEntTTOZym1Jvv0ZLciJyeK4IB9/bGWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381649;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MrGukzl+0SukMZgpFwZ4yXNEbDZX8h8x9M4SHbYUong=;
	b=R+BrJ+ku9nKqIwo+YFy2hESJHkRXeN94vY+soMo6Q6fBpy8u62h60hz9XLI4tFWczQJK
	 WLrKuVIFFh+497FwJdiYyD4xzR+pmrpKbX3VoA9F0yUiLa+MQfdp2RgTsrQUw75GT2zpY
	 h/T8Jc0eEi7fuebdeFa4+tzVQOSsKfjdMuPC8/yYZjrzQctBSGdZtJ+qXlZGZ/nLd+Kex
	 fL+FALqox2HlFgwdZoInOJrij4i/ze9H/OBM7JitllvOnMk6fG5I5mQ8MEc1opvB+4LXe
	 udOLepAl9rN+tTy9+mFRsdOcXLlDpx6ZhZHErfvwy1f4/U1TxMQp0kYvvl7dhzlc8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BYGOTa6Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD243606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BYGOTa6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78B731F00936;
	Wed, 16 Dec 2026 00:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381649;
	bh=MrGukzl+0SukMZgpFwZ4yXNEbDZX8h8x9M4SHbYUong=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BYGOTa6Z1iO77m7/kqIBjgxnRY0vew4euNKdVDI+C4wZUEWoaRhqtvhPICrvbtn+a
	 /6N+ZzcfrIJtez3Qf8FJ5hsnyXiRs4T+Ug7waw4rOCtv2ZjOFVidQExAlv0F7K5w5c
	 VSX2lwZF49v/VMy7QlCjBXLMqC4wyaavwZyw8NGU=
Date: Tue, 15 Dec 2026 16:40:49 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yuanchu@google.com,
	youngjun.park@lge.com,yosry@kernel.org,ying.huang@linux.alibaba.com,
	xu.xin@linux.dev,weixugc@google.com,vbabka@kernel.org,usama.arif@linux.dev,
	tj@kernel.org,surenb@google.com,shakeel.butt@linux.dev,ryan.roberts@arm.com,
	rppt@kernel.org,roman@kernel.org,roman.gushchin@linux.dev,
	rientjes@google.com,riel@surriel.com,qi.zheng@linux.dev,pratyush@kernel.org,
	pfalcato@suse.de,peterx@redhat.com,pasha.tatashin@soleen.com,
	nphamcs@gmail.com,nico.pache@linux.dev,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,mhocko@kernel.org,matthew.brost@intel.com,
	linmiaohe@huawei.com,liam@infradead.org,lance.yang@linux.dev,
	kasong@tencent.com,kas@kernel.org,joshua.hahnjy@gmail.com,
	jhubbard@nvidia.com,jgg@ziepe.ca,jannh@google.com,harry@kernel.org,
	hao.li@linux.dev,hannes@cmpxchg.org,graf@amazon.com,gourry@gourry.net,
	dev.jain@arm.com,dennis@kernel.org,david@kernel.org,cl@gentwo.org,
	chrisl@kernel.org,chengming.zhou@linux.dev,byungchul@sk.com,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,apopple@nvidia.com,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-8-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-8-01225afefe67@kernel.org>
Subject: [merged mm-stable] maintainers-remove-inactive-slab-reviewers.patch removed from -mm tree
Message-Id: <20261216004049.78B731F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: remove inactive slab reviewers
has been removed from the -mm tree.  Its filename was
     maintainers-remove-inactive-slab-reviewers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: MAINTAINERS: remove inactive slab reviewers
Date: Mon, 14 Dec 2026 10:13:16 +0000

Over the past 12 months 333 series touched the slab entry, drawing 1,487
replies.

Roman Gushchin - 2 replies.
Christoph Lameter - 7 replies.
David Rientjes - 5 replies.

Remove all three as reviewers.

Link: https://patch.msgid.link/20261214-cleanup-inactive-mm-maintainers-v2-8-01225afefe67@kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Acked-by: Roman Gushchin <roman@kernel.org>
Acked-by: David Rientjes <rientjes@google.com>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Xu Xin <xu.xin@linux.dev>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Hao Li <hao.li@linux.dev>
Cc: Christoph Lameter <cl@gentwo.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Dennis Zhou <dennis@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>

 MAINTAINERS |    3 ---
 1 file changed, 3 deletions(-)

--- a/MAINTAINERS~maintainers-remove-inactive-slab-reviewers
+++ a/MAINTAINERS
@@ -17859,9 +17859,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
 M:	Vlastimil Babka <vbabka@kernel.org>
 M:	Harry Yoo <harry@kernel.org>
 R:	Hao Li <hao.li@linux.dev>
-R:	Christoph Lameter <cl@gentwo.org>
-R:	David Rientjes <rientjes@google.com>
-R:	Roman Gushchin <roman.gushchin@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

