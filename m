Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795040;
	b=J1aA15dVsZ15mqWRIbiOyVz2PujV7Pn9ftozVcPkcI50u1qI7+KvrNGUMNiloFv/B10I
	 ltMt+//UsIkDFtmAbKueW1j4nf22IN9Pd8eTk7gydkzTjBIas00Kdq5iEbj55qhdHK25i
	 /kDXoCAwdSmnngU/g3Xh17n4MNOnUY7njxrcy37N1wObVM7Zfez/qUXetrBGv8IO9payK
	 n85myxQbaLxglLRPFBMqkP+O5OJ/j0hJYFqO0ErvRhoHDYvPPG5Ct0X1/PmWDW9k5sAzd
	 WGa7lKlc7MMQs/haER2kO7z7OCRR9jIGHqDXOqSqbMAEpGNiqIf/snVa+U8hd8TeUQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795040;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Z7Lm3IL3lI8NhwFDbxcbX0jTeNmAi/gUgq0W/nrcvXk=;
	b=i9hEG5u04OT1j7oBeX/mXgcW3+6lQ2JF4BJufqRx8rqblTwqVnNJ7r60rbeavzzTOITe
	 h4zo6HuKvoxhLutMGwru7tbgS5G/08I7n5aRS+HMK5900nmY88P3+Tfrifn4oQr8o38Cz
	 rcokhjKDuANQsk3aEBVV85bo+QR6A3BjEzcVfBOq3t1K3KOef0uLbD1Ng5pj1nb6VZpLV
	 3rk+NOZ4ktu/HQ7fSqimVVJJqUcPul1WSZTXmK8N/OMDhUpnN8Zcue6zpHrho5C4plwvD
	 jXc1VJPkaxpfwCy2yhhJ4AF9CSXcQqvmA83h0ljqY3ZwowzuGZ2imMB0lGxm8PP2p6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ut4A2U3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A83606A32D;
	Wed,  9 Dec 2026 05:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ut4A2U3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 581EA1F0092B;
	Wed,  9 Dec 2026 05:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795040;
	bh=Z7Lm3IL3lI8NhwFDbxcbX0jTeNmAi/gUgq0W/nrcvXk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Ut4A2U3TPeggjn1SVg7/rNmhGJFuwZOW8cQKzTtSiny7N/cLDmE7arfFSotQrJGEk
	 tN7CcrInfuXY8/BwDQ3dwpuEUb1Y7JKZ32xcg85vlN16oMvKqL3oHjbY7NwL/akZ8l
	 XFUrVe/xOeWUAK17k2BshdtE78fgieQPltoz1yOo=
Date: Tue, 08 Dec 2026 21:43:59 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,rppt@kernel.org,
	qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	muchun.song@linux.dev,lance.yang@linux.dev,kas@kernel.org,
	jthoughton@google.com,david@kernel.org,chenhuacai@kernel.org,
	zhangyili01@baidu.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107022756.77731-2-songmuchun@bytedance.com>
References: <20261107022756.77731-2-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-fix-oom-during-head-page-allocation.patch removed from -mm tree
Message-Id: <20261209054400.581EA1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb_vmemmap: fix OOM during head page allocation
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-fix-oom-during-head-page-allocation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Yili Zhang <zhangyili01@baidu.com>
Subject: mm: hugetlb_vmemmap: fix OOM during head page allocation
Date: Sat, 07 Nov 2026 10:27:44 +0800

Patch series "mm: Decouple folio-based vmemmap optimization from HugeTLB",
v4.

Section-based vmemmap optimization is implemented in sparse-vmemmap.c,
while folio-based optimization currently lives in hugetlb_vmemmap.c.
The latter is tightly coupled to HugeTLB-specific state even though the
underlying page-table remapping operates on one folio at a time.

To make these interfaces easier to maintain, the folio-based remapping
mechanics first need a boundary that is independent of HugeTLB-specific
state and raw address ranges. This will allow the mechanics to be moved
into a common vmemmap optimization layer alongside the section-based
interface.

This series establishes that boundary through three folio-oriented
operations, each with a distinct role:

  - vmemmap_optimize_folio() optimizes the vmemmap backing of a folio;
  - vmemmap_restore_folio() restores the vmemmap backing of a folio; and
  - vmemmap_pteify_folio() converts the vmemmap backing of a folio to
    PTE mappings.

Together, these operations encapsulate the address-range calculation and
remapping mechanics for a folio. HugeTLB wrappers retain policy decisions
such as eligibility, optimized state, batching and TLB flush handling.

Patch 1 is a standalone prerequisite fix for best-effort HVO head-page
allocation. Patches 2-9 generalize the underlying vmemmap remapping
infrastructure by removing HugeTLB-specific assumptions and simplifying
remap control and resource handling. Patches 10-13 then establish
folio-oriented operations for optimization, restoration and PTE
conversion.

The implementation remains in hugetlb_vmemmap.c for now. A follow-up can
move the folio-based operations into the common vmemmap optimization layer
once the interface boundary is in place.


This patch (of 13):

The head page used during HugeTLB vmemmap optimization is allocated with
a bare GFP_KERNEL mask. When boot-time hugepage allocation drains free
memory, parallel optimization workers can enter OOM handling before
userspace exists, leaving the kernel with no killable process and causing
a panic.

hugetlb_pages_alloc_boot_node() invokes HVO on the folios accumulated so
far when available memory reaches zero, allowing the released vmemmap pages
to support further hugepage allocations. If allocating the HVO head page
returns -ENOMEM, the bulk HVO path frees any vmemmap pages it has already
accumulated and retries, while callers can continue with an unoptimized
folio if the retry still fails. Therefore, neither an allocation warning
nor OOM handling helps this best-effort allocation. Use GFP_KERNEL |
__GFP_NOWARN | __GFP_RETRY_MAYFAIL to allow reclaim retries while avoiding
both.

Link: https://lore.kernel.org/20261107022756.77731-1-songmuchun@bytedance.com
Link: https://lore.kernel.org/20261107022756.77731-2-songmuchun@bytedance.com
Fixes: c0b495b91a47 ("mm/hugetlb: refactor code around vmemmap_walk")
Signed-off-by: Yili Zhang <zhangyili01@baidu.com>
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: James Houghton <jthoughton@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Huacai Chen <chenhuacai@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/hugetlb_vmemmap.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-fix-oom-during-head-page-allocation
+++ a/mm/hugetlb_vmemmap.c
@@ -501,6 +501,7 @@ static int __hugetlb_vmemmap_optimize_fo
 {
 	unsigned long vmemmap_start, vmemmap_end;
 	struct page *vmemmap_head, *vmemmap_tail;
+	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN | __GFP_RETRY_MAYFAIL;
 	int nid, ret = 0;
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
@@ -527,7 +528,7 @@ static int __hugetlb_vmemmap_optimize_fo
 	 */
 	folio_set_hugetlb_vmemmap_optimized(folio);
 
-	vmemmap_head = alloc_pages_node(nid, GFP_KERNEL, 0);
+	vmemmap_head = alloc_pages_node(nid, gfp_mask, 0);
 	if (!vmemmap_head) {
 		ret = -ENOMEM;
 		goto out;
_

Patches currently in -mm which might be from zhangyili01@baidu.com are


