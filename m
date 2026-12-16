Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381628;
	b=ereygtkjdFA/AnzCWN9PignzuFNhri+ln5ikQG6pcdqnJ2rWBfc4wPXr8y0TuQuAJwyv
	 bU9ZMAINws9TY1lSXOu3OeS5VhIKGRKWhyqjGp12k8MG2b36f6TPmFVHKFOBX9f/qdjEq
	 s+Y0YOpaF1DUKdwd/G8ZLaqka4Ha2UOeM5syGzPxRSziNaskfVkpURnxrHFaudoJhBH+Z
	 yDH62wlmCbOoEMhvRvqM01DphM33ta4c65ceVBogxr/PHBtqSQ5lo+TsYRU7ZS9BMlI0h
	 vg+YTVGI0pTx1/+A+3qDRDrNJRECZanioUY5J+8qCJLYdmuh0VByIfuDf+NLDa1Abbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381628;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EZL47il2VddKsuMurTajIL1j4s2+8Sy0CDcQEpmvg64=;
	b=E555uZeFjzNBOMWJY5be9xSDGnqSapPpuddQP0CfZzAPSDGVW16rBmQMQdPUtDSI9zwa
	 78sDQSkDL9sgJ0JR6h/NRfDAw5diTlBayi2YyzixUEApJTzMuvKBdnkacowE+z8oS0HJX
	 3nlnPqfSrlwjc3w3IVEbTl9hXkAlLabu07yeVJR7MtlVFSb79bnS9PxQ7ZJuKvbNqgEqa
	 ad87Y0HX3M+ZkanKRZUcIlsrl78pjMXu1xBq4qe5U5dPue3al768Xl8i19quAspLYD8/K
	 47jgy9hNKp1FO2JxMkh2EEvihUFygAat/TEgp3AosBLXIww63V8LccUQ621RlIR1Hig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=afDxBWbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A90F606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=afDxBWbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290F81F01567;
	Wed, 16 Dec 2026 00:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381628;
	bh=EZL47il2VddKsuMurTajIL1j4s2+8Sy0CDcQEpmvg64=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=afDxBWbCo0ahdoAQF6C2Rub0yafABxoUpZ7FoNJbZXYc/uFpxvw0yo7DVu0/8Bzrx
	 x3VZNGhE/KGm5fGWpL+TayrNZIVQMZoXJxyBzvXeqNP49iLa+5/GwJKxl77VxYScrA
	 AfAloo+ERgBFeTJtqkIncOlqIF/2kPshI+Nz4N/o=
Date: Tue, 15 Dec 2026 16:40:27 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yuanchu@google.com,
	youngjun.park@lge.com,yosry@kernel.org,ying.huang@linux.alibaba.com,
	xu.xin@linux.dev,weixugc@google.com,vbabka@kernel.org,usama.arif@linux.dev,
	tj@kernel.org,surenb@google.com,shakeel.butt@linux.dev,ryan.roberts@arm.com,
	rppt@kernel.org,roman.gushchin@linux.dev,rientjes@google.com,
	riel@surriel.com,qi.zheng@linux.dev,pratyush@kernel.org,pfalcato@suse.de,
	peterx@redhat.com,pasha.tatashin@soleen.com,nphamcs@gmail.com,
	nico.pache@linux.dev,nao.horiguchi@gmail.com,muchun.song@linux.dev,
	mhocko@kernel.org,matthew.brost@intel.com,linmiaohe@huawei.com,
	liam@infradead.org,lance.yang@linux.dev,kasong@tencent.com,kas@kernel.org,
	joshua.hahnjy@gmail.com,jhubbard@nvidia.com,jgg@ziepe.ca,jannh@google.com,
	harry@kernel.org,hao.li@linux.dev,hannes@cmpxchg.org,graf@amazon.com,
	gourry@gourry.net,dev.jain@arm.com,dennis@kernel.org,david@kernel.org,
	cl@gentwo.org,chrisl@kernel.org,chengming.zhou@linux.dev,byungchul@sk.com,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,apopple@nvidia.com,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-1-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-1-01225afefe67@kernel.org>
Subject: [merged mm-stable] maintainers-remove-inactive-per-cpu-maintainers.patch removed from -mm tree
Message-Id: <20261216004028.290F81F01567@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: remove inactive per-cpu maintainers
has been removed from the -mm tree.  Its filename was
     maintainers-remove-inactive-per-cpu-maintainers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: MAINTAINERS: remove inactive per-cpu maintainers
Date: Mon, 14 Dec 2026 10:13:09 +0000

Patch series "MAINTAINERS: remove inactive mm maintainers and reviewers",
v2.

mm has moved to a proactive model of maintainership, and as such,
MAINTAINERS needs to reflect those who are actively engaged in
maintainership and review upstream.

This series removes maintainers and reviewers from mm entries in which they
have not been active over the past year.

Activity is measured as replies on linux-mm to other people's patches which
touch the files listed in each entry, excluding replies to one's own work.

Everybody removed accounted for less than 0.5% of those replies, and only
entries which saw at least 100 series were considered.

The misc section was excluded, as this is a catch-all for stuff that
doesn't fit elsewhere.

Removals are per-entry, and a number of those removed remain active
elsewhere in mm.

This is no comment whatsoever on anybody's past contributions - it is
simply a bookkeeping exercise so the entries reflect those who are actively
engaged in the community.


This patch (of 13):

Over the past 12 months 137 series touched the per-cpu entry.

Christoph Lameter - reviewed 1, last patch December 2014.
Tejun Heo - reviewed none, sent 1 patch.

Remove both as maintainers.

Add a CREDITS entry for Tejun and update Christoph's to reflect their
contributions to the per-cpu allocator.

Link: https://lore.kernel.org/20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org
Link: https://patch.msgid.link/20261214-cleanup-inactive-mm-maintainers-v2-1-01225afefe67@kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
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
Cc: David Rientjes <rientjes@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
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

 CREDITS     |    5 +++++
 MAINTAINERS |    2 --
 2 files changed, 5 insertions(+), 2 deletions(-)

--- a/CREDITS~maintainers-remove-inactive-per-cpu-maintainers
+++ a/CREDITS
@@ -1677,6 +1677,10 @@ S: 1668 California St.
 S: Mountain View, California 94041
 S: USA
 
+N: Tejun Heo
+E: tj@kernel.org
+D: Per-CPU memory allocator
+
 N: Benjamin Herrenschmidt
 E: benh@kernel.crashing.org
 D: Various parts of PPC/PPC64 & PowerMac
@@ -2391,6 +2395,7 @@ E: cl@gentwo.org
 D: Digiboard PC/Xe and PC/Xi, Digiboard EPCA
 D: NUMA support, Slab allocators, Page migration
 D: Scalability, Time subsystem
+D: Per-CPU memory allocator
 
 N: Anders Larsen
 E: al@alarsen.net
--- a/MAINTAINERS~maintainers-remove-inactive-per-cpu-maintainers
+++ a/MAINTAINERS
@@ -21931,8 +21931,6 @@ F:	drivers/net/ethernet/pensando/
 
 PER-CPU MEMORY ALLOCATOR
 M:	Dennis Zhou <dennis@kernel.org>
-M:	Tejun Heo <tj@kernel.org>
-M:	Christoph Lameter <cl@gentwo.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dennis/percpu.git
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

