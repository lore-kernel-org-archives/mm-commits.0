Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381489;
	b=qY8loXaiTD3N1YJR8dTMMkW2b+PrmCu534P2I1MBw9pDQlJ9Yj9x0bNpLlIYRdHKx+S4
	 wbveE8wxbsMFeFfyXM+AaR4B/rdaHJRkeWt0AUj7IEpOM85JutqzOypvWZHkRES09MUVO
	 D3o/vGTSur/aqyTFoFwInh/Af4OIZu/hNfxWWNEyPYRbCmVvho/HuKzLi01XyygFngJl8
	 CjLwNhsEbZYXEz5zfKNzDQsbNIVUdbatKv86oyT3+dYI6tkYd73y/8yMYiZ7tQ9EwI5bi
	 q+Zm48I9tyiG8yfRC00+XEeal5udv6ygWu00xIiQCPsH1mi1cMIbwtE7Zjc8iymKPng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381489;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+V7sHLzpiyH+yLJmP4Dzg/R1qowjRDGldTCOduZqlnY=;
	b=Vhbfba2G+L+ZQSIFQGoGysIJCEIHNOwXadVjtqSL44+lTMxI4eqsRD7kfdsk2Ma2iiL6
	 Lz/oMAqJyF70/B1MGS3Et3rOQSdtM+LwoMEPX4l66xofEQrEcEaGmMsgJhFN2x0Y5wsjH
	 Low+4cP4IADS5Flrw5vlpmmAD3gJatcNSrS3L4COMiq72do6Iq7B/slffwtsKeDUpJmD0
	 po+4rugex+fGW2YMXbuVL5LVHsIWVaf66Mp7x//7DDmarYEquMB37jvXMTo16/Cb46ZjG
	 vbt2ozne507H2Vs5rtkboSeUxcXcdylejK8T1iCVhfNXLeUYnHyNQpr/Q97xLmQUVYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="EzmXq/tN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BC7606A31D;
	Wed, 16 Dec 2026 00:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EzmXq/tN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282C91F00936;
	Wed, 16 Dec 2026 00:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381489;
	bh=+V7sHLzpiyH+yLJmP4Dzg/R1qowjRDGldTCOduZqlnY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EzmXq/tNhAZwu8A1d5uDC/OdhuCg6BQ3L74ddQrQEYfnNihghO/wQR0H9IhqaKFl/
	 pZimrTvrI/P7WNZ9Xe0zAcP305O/s5RnAhz+WWWFQqZPuqSdIVxL1btNFpMW6LXaQs
	 TPJmqGVK/3oPjJV1yKE9sUGQOGvDB/lsp3ruHDyA=
Date: Tue, 15 Dec 2026 16:38:08 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vivek.kasireddy@intel.com,vbabka@kernel.org,surenb@google.com,
	stable@vger.kernel.org,skhan@linuxfoundation.org,shy828301@gmail.com,
	shakeel.butt@linux.dev,sashal@kernel.org,rppt@kernel.org,rostedt@goodmis.org,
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-26-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-26-c58829b0625c@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch removed from -mm tree
Message-Id: <20261216003809.282C91F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: don't share page tables of a VMA during mprotect()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: don't share page tables of a VMA during mprotect()
Date: Tue, 08 Dec 2026 15:50:18 +0100

When mprotect() of a shared hugetlb mapping races with a hugetlb fault
in another process that can share the same PMD table, we can end up with
page table entries that don't match the VMA flags, such as writable ones
in a PROT_READ mapping or PROT_NONE ones in accessible VMAs.

huge_pmd_share() takes i_mmap_rwsem and shares a PMD table if the flags
of the two VMAs match, so while that lock is held the entries in a
table have to match the flags of its VMA.

However, mprotect_fixup() stores the new flags without i_mmap_rwsem, and
only hugetlb_change_protection() takes it. A fault in between shares a
table that still has the old entries, and the walk then unshares the
table instead of changing them:

    process A                        process C
    VMA is RW, entries are RW        VMA is R, PUD is empty
    =========================        ======================
    mprotect_fixup()
      VMA flags = R
                                     huge_pmd_share()
                                       i_mmap_lock_read()
                                       flags match, take A's table
                                       i_mmap_unlock_read()
      hugetlb_change_protection()
        i_mmap_lock_write()
        huge_pmd_unshare()
          clear A's PUD, return 1
        skip the entries
                                     VMA is R, entries are RW

mprotect() changes both the flags and the entries while holding the
mmap lock in write mode.

Let's fix it by only sharing the page tables of another VMA if we can
try-read-lock the mmap lock of its mm. If the trylock fails, we simply
try the next VMA, or allocate our own page table.

A trylock is fine, as we hold i_mmap_rwsem, which is usually taken under
the mmap lock.

This has medium urgency, as it can result in endless page fault loops if
mprotect() races with PMD table sharing and we end up with PROT_NONE
entries in accessible VMAs. If the kernel accesses such memory, for
example in copy_to_user(), the loop happens in the kernel and the task
cannot be killed.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-26-c58829b0625c@kernel.org
Fixes: 39dde65c9940 ("[PATCH] shared page table for hugetlb page")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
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
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect
+++ a/mm/hugetlb.c
@@ -7261,15 +7261,23 @@ pte_t *huge_pmd_share(struct mm_struct *
 		if (svma == vma)
 			continue;
 
+		/*
+		 * Stabilize the svma flags, as mprotect() changes flags
+		 * before adjusting page tables.
+		 */
+		if (!mmap_read_trylock(svma->vm_mm))
+			continue;
+
 		saddr = page_table_shareable(svma, vma, addr, idx);
 		if (saddr) {
 			spte = hugetlb_walk(svma, saddr,
 					    vma_mmu_pagesize(svma));
-			if (spte) {
+			if (spte)
 				ptdesc_pmd_pts_inc(virt_to_ptdesc(spte));
-				break;
-			}
 		}
+		mmap_read_unlock(svma->vm_mm);
+		if (spte)
+			break;
 	}
 
 	if (!spte)
_

Patches currently in -mm which might be from david@kernel.org are


