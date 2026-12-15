Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300433;
	b=XOsgo4bC+97BoBmh0zOotJHyLFYl2YQBfIPC8MrqPPlG7tMApcENxiAKMhf6sIOYHTCn
	 qvF7cutATxold2wGMv5VM7i6guCyev+ly58CEfbOJMR/WEjNF4F7BHviupfkTNyEGsRdk
	 Uc+q4kqi2QN0l5JKc+U49yd+VMzfyaRrjLfqXBS1ZxVyLevakvcZksyXw1ICMIob/NGeV
	 rHk0yvUXXSY6lnf0/OiVuNjEjokK3esGztYNupjRiz90ucYrcZZqzT+U7UiDj1G2XnoTU
	 JHai6s7l5KFbRvkhPTBZByD4ZRf9+RjuMG7zPgLdrR2GsGHsEDn1XF6j/Ctd2hMlC+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300433;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1KU/zkRsmDF2sK3k3yUDKr9yZcLInvGhZOdrc9A7ScA=;
	b=tSF29S/ygyaoKbmYfG7fCn5uv8NJviHfLBo3uWAvz9dBc0FLXlAiXzTzAIX54lCbfWJB
	 Q6CoxfmTB9xPpuLiHETpsVu/cU++snqz0TYIpZNdsFs2lPgdB9KYmAfmGTWHNYOIAt7RV
	 gDTLryCVwF2tzvTlLds5yDjgPiQmD57pwqppwRuQi32vEt4caOtA2Gr+ns9sEnLVaoHX2
	 KsR8ApJcwQMfVrlAmOaT7YnGM7xJkS7QTLnqAWOMU0bsNVkcKzGrN/Os9dU1j/lFo1z4N
	 J4vHDkeSXQHdLrT36YUujqZII42O70ip/+Hc6mgNIy2WOd2woiMCtuf8xUT/XLiva0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=usk5AQpc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E1F606A324
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 02:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=usk5AQpc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29EF1F01565;
	Tue, 15 Dec 2026 02:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797300433;
	bh=1KU/zkRsmDF2sK3k3yUDKr9yZcLInvGhZOdrc9A7ScA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=usk5AQpctEooXjN3QaQHAGQ6eHqeX4tcdP/1Kh8rPB7NBDq1SrE61yQTJRrA1R1/O
	 cPkdY4B6MacKhKjkpXrgdlJPU/NbpklZwnPrE2945D1FFf9K1BGZiWTD7WnTiPV0x5
	 0pI3I4k+tiS4kkhL/IFxGNCCiN+EyMsIY0FK5W5c=
Date: Mon, 14 Dec 2026 18:07:12 -0800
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
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-2-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-2-01225afefe67@kernel.org>
Subject: + maintainers-remove-inactive-memory-failure-reviewer.patch added to mm-unstable branch
Message-Id: <20261215020712.F29EF1F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: MAINTAINERS: remove inactive memory failure reviewer
has been added to the -mm mm-unstable branch.  Its filename is
     maintainers-remove-inactive-memory-failure-reviewer.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/maintainers-remove-inactive-memory-failure-reviewer.patch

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
Subject: MAINTAINERS: remove inactive memory failure reviewer
Date: Mon, 14 Dec 2026 10:13:10 +0000

Over the past 12 months 146 series touched the memory failure entry,
drawing 643 replies.

Naoya Horiguchi - no replies, last tag August 2023.

Remove them as a reviewer.

Link: https://patch.msgid.link/20261214-cleanup-inactive-mm-maintainers-v2-2-01225afefe67@kernel.org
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

--- a/MAINTAINERS~maintainers-remove-inactive-memory-failure-reviewer
+++ a/MAINTAINERS
@@ -12388,7 +12388,6 @@ F:	drivers/media/platform/st/sti/hva
 
 HWPOISON MEMORY FAILURE HANDLING
 M:	Miaohe Lin <linmiaohe@huawei.com>
-R:	Naoya Horiguchi <nao.horiguchi@gmail.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-memory-page-offline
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

