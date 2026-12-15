Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300449;
	b=cAswZsKuXh3s7Z9ocTYTpmdfOUNwoZaMgCP0Gop3VrBQDdQljWpTfcyp0cNyxykI0P8T
	 itf49ahqlNL6ONbTnkRVu2jNmCzbnI8hOmav9plU6dgko1QnTqSCYsUw4R8VyxYmbRY5O
	 jW2LSMSBoS6VNmA+tWjo0Bn+cSRBSXGelTZh+5tyijRyY9v3mZL0YQ83TM/VphqsFeZ+s
	 qmRUwshOutIkrEb4FG4mC2uIZq28cb9mbQLLDbVVNFgG+nbfOagS8zHkvoGIfzdBvIe0B
	 KfMJz+yOX0O/mI8wBDJf8tpSDzeIgAMi42k4+E3/fffTHI1QU0NZNw2JOAJbaAdts9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300449;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=XKTrERMrTJ5l0p+ltkKc2gJnHgKIzVsCLA+9VoHKHjk=;
	b=pwsNK4NE+GEEVXAx5Ao/K+CsT4nd35UeQW0XWTHgodxVFYy88CEa/TTLS2pdQqnxMd80
	 w+GrTXfO8YFGumfe3fFfYd4N1brpBwui849tmcAjZc93lx85YrGqKGVQyNELMfTBjTFvr
	 ppcU8snKSpiFQZDHIPX3NSsrzBSSbrHxEG6d7ctook5A6F6gmFPXwdpsSAhV/kUb2ZLzB
	 zdINn4eOAe7hCw4OD7CLBK1Od5E8INe/sDfo7IE/M4YfUD0OtAyJJGKRk5peV5b+DvFHg
	 klgnYmNiloj/NOcVLYuoly8uRnY5TWQZazqRhoQbR2aaYoyCXX3IpHxqLyf9RVVFhKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NlYBGjtb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E661606A327
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 02:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NlYBGjtb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49D91F01565;
	Tue, 15 Dec 2026 02:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797300448;
	bh=XKTrERMrTJ5l0p+ltkKc2gJnHgKIzVsCLA+9VoHKHjk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NlYBGjtbULw3+NR2uSBr7kDeaH/psCR4YuVXCtIMTUvA1uGIZe61jtIcDyXT5vQLT
	 V+jFE9vMLfYsBFuoVP+iTkNf4KZn026QzE4vTbKM0w8v1DDGlplVh8kXuQofYJ6W0M
	 YZDuSNrCkYAQ3Br3C1PT+rv7CohKiC9hqt75vHl8=
Date: Mon, 14 Dec 2026 18:07:28 -0800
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
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
Subject: + maintainers-remove-inactive-zswap-reviewer.patch added to mm-unstable branch
Message-Id: <20261215020728.A49D91F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: MAINTAINERS: remove inactive zswap reviewer
has been added to the -mm mm-unstable branch.  Its filename is
     maintainers-remove-inactive-zswap-reviewer.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/maintainers-remove-inactive-zswap-reviewer.patch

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
Subject: MAINTAINERS: remove inactive zswap reviewer
Date: Mon, 14 Dec 2026 10:13:17 +0000

Over the past 12 months 189 series touched the zswap entry, drawing 893
replies.

Chengming Zhou - 2 replies.

Remove them as a reviewer.

Link: https://patch.msgid.link/20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org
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

 MAINTAINERS |    1 -
 1 file changed, 1 deletion(-)

--- a/MAINTAINERS~maintainers-remove-inactive-zswap-reviewer
+++ a/MAINTAINERS
@@ -30979,7 +30979,6 @@ ZSWAP COMPRESSED SWAP CACHING
 M:	Johannes Weiner <hannes@cmpxchg.org>
 M:	Yosry Ahmed <yosry@kernel.org>
 M:	Nhat Pham <nphamcs@gmail.com>
-R:	Chengming Zhou <chengming.zhou@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/admin-guide/mm/zswap.rst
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

