Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300430;
	b=t/zZK7SfUWauuSnfEPG1w/W6djl3lgXFBjsERh1sXGXOoqE7W034qU76a9m2rov0gaTL
	 4ctPwYmJmYx5OQCy7QHZBsk8VQqsvrWQRICTCsTjJfkhfhtG78wROY18vy6vWogwwbKs0
	 jtbyIG2nlIdKUg2905al5/l3t7xPDW0Wi76wTUy/H5DYn3AgkrVVeBCNb+3iJUuJ42EX2
	 YjMDQQQL2JaKrDQ8b7ce/ka+TOIuJokLdBhy4f+BS2uPQJ3EDGBSCoM+Kb8XvWOMmyowH
	 3eiB9Yc+LNlydujeFcrH7WnW1q9BDdUg5bLdn/Nrt6ei4xbVM4lyZ6f1twnbPY8573Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300430;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9Za/sBPmxOnAHSrfspXcK9loOIGct4QZ4gvCoJViMj0=;
	b=5nUvvUHqlCncQWFvX7XqkAl+VcEdXK5GyMxM7giD24XNftEkC7NGn1/pP6LVSRCpzL42
	 I6b/c93BsbSKNmWdDd6DLEoyLnZjcMwHaC0ZmEFGfRPGrUpeyn5U5hU6/d5R3eAPv2UpU
	 KOKP1z1zJDd8cXHmM67VDal/eGUzIh98khshpYdDaBDOTKY7JYVhv3kWU2lnrYcd/bpNF
	 MY/TNaIjOtuRCaJ919H8NPRnnWFYmFysNLw7jCLX+7bmT1FEfUxNa1w+6SVoQGhkGkdyF
	 VKFw2mEuONC0vh1HJ6cF6CItNRqIwEE/PfuHZf6MDIsLRCXhutX71mFmmgB8VBO0qgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="av2g/RyS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD9F606A322
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 02:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=av2g/RyS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416E71F01564;
	Tue, 15 Dec 2026 02:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797300430;
	bh=9Za/sBPmxOnAHSrfspXcK9loOIGct4QZ4gvCoJViMj0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=av2g/RySkNx6J4NpJHbnUq4njEKO0QjD5FPFh5ug4ihAEAHX/ZslhMWz/YfATTI5g
	 atusbEXqx2XtBe1PiGxt9lm5HMF8H0bVJkjCCMwTN/p0X5f182BOdY+qxHMoKBOFVo
	 J5Arz2ZhFIKehg01FRR1kcYDloUraTO0zF3Rhk7I=
Date: Mon, 14 Dec 2026 18:07:09 -0800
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
Subject: + maintainers-remove-inactive-per-cpu-maintainers.patch added to mm-unstable branch
Message-Id: <20261215020710.416E71F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: MAINTAINERS: remove inactive per-cpu maintainers
has been added to the -mm mm-unstable branch.  Its filename is
     maintainers-remove-inactive-per-cpu-maintainers.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/maintainers-remove-inactive-per-cpu-maintainers.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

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
@@ -21934,8 +21934,6 @@ F:	drivers/net/ethernet/pensando/
 
 PER-CPU MEMORY ALLOCATOR
 M:	Dennis Zhou <dennis@kernel.org>
-M:	Tejun Heo <tj@kernel.org>
-M:	Christoph Lameter <cl@gentwo.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dennis/percpu.git
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch
mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch
percpu-fix-contig-hints-that-are-too-low.patch
percpu-search-the-whole-reserved-chunk.patch
mm-filemap-convert-fault-and-readahead-logic-to-use-vma_flags_t.patch
mm-madvise-convert-madvise_vma_behavior-to-use-vma_flags_t.patch
mm-convert-miscellaneous-vma-flag-tests-to-use-vma_flags_t.patch
fs-proc-task_mmu-convert-vma-flag-tests-to-use-vma_flags_t.patch
fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch
uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch
perf-convert-vma-flag-tests-to-use-vma_flags_t.patch
apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch
ima-convert-vma-flag-tests-to-use-vma_flags_t.patch
ipe-convert-vma-flag-tests-to-use-vma_flags_t.patch
maintainers-remove-inactive-per-cpu-maintainers.patch
maintainers-remove-inactive-memory-failure-reviewer.patch
maintainers-remove-inactive-gup-reviewers.patch
maintainers-remove-inactive-migration-reviewers.patch
maintainers-remove-inactive-mglru-reviewers.patch
maintainers-remove-inactive-swap-reviewer.patch
maintainers-remove-inactive-ksm-reviewer.patch
maintainers-remove-inactive-slab-reviewers.patch
maintainers-remove-inactive-zswap-reviewer.patch
maintainers-remove-inactive-kho-reviewer.patch
maintainers-remove-inactive-thp-reviewers.patch
maintainers-remove-inactive-vma-reviewers.patch
maintainers-remove-inactive-rmap-reviewer.patch

