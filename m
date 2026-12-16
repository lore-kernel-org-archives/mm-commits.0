Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381500;
	b=ZcUkYqrlTQtwgYIBv3ZaHNQkRhM7rXm0/ZP4xey78ncuRX2Wdtyv2R0YmKM56Km8pOKX
	 8gQqbyyaeDNggjAW3nxn6+qPEdtgcz+9bPYXyXt1QpxkIggA+B2gG9yCuzAg+t9OAcPYG
	 NsFXQ8pxovGxejCm0H3t65WbRvDT6Dk3TmZzI20cYyUvAnMNBHAEVkJ680BfkKi1MTE0f
	 Ax3HC1ThhOx7psbtLO+ouUb2SsvL3k4OpCh98R+SMIZ229mZLU0PP5yzyp75p3GmTXHWO
	 2BKaA/KwkGNoyPJKmgdBe4BAXfHkwAeSj8nDD3/LyOQWNHN+HF8k8+pOx5OnmRNJwQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381500;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fnyxfVjj9kb+mrIqy5Sltu4O79kf+J6mlH/aX0aZ1/Q=;
	b=MaUoLfY3HGgpngimUaVQn392n4i0pBuRgOECb/V+nWDQCCFC7hnFpb2PS8Eg7WZF4+o2
	 AShShfIggwdMr+qoCOyg0DZA8Igba3vVEIOx/KdDcchR4At4FVWitbay+gNW7SkZ0+ZH4
	 ov4n+wQ47/lrw3jvzAb04NF3gmHZ6cBMvXRkPQS4b+/fSILRln4GmO1vNvv6x2+R20knX
	 fliXouANNbMiI/J8OmTwGQiWnz4CN+3OjV2YV3Ns6r0eLVnXk2nLUCx6FhPGaeRB+Y13s
	 o/xOxasyci7mHF072zd/UlygguHskciG99Jkmtuzjd7WgNlaoGizN2k8OON8/QJg3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xbSqe255;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7CE606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xbSqe255
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AB771F00936;
	Wed, 16 Dec 2026 00:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381500;
	bh=fnyxfVjj9kb+mrIqy5Sltu4O79kf+J6mlH/aX0aZ1/Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xbSqe255rR+sOayVyzfFJ/4ng7zjiKqd3CJmdA4AtjFltcVdN7adZMlr/0tkl1Bpt
	 yDS7vA4M07f/CFZwQk/Dc7n7bTZKseYLUQyoznvRn2pD5aGgpDIJ96sFlV5Z4KPvFP
	 Rhif7+1g+8iN+tSIBFUSQvQqJ6xumtUNu6QQ36M8=
Date: Tue, 15 Dec 2026 16:38:20 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vivek.kasireddy@intel.com,vbabka@kernel.org,surenb@google.com,
	skhan@linuxfoundation.org,shy828301@gmail.com,shakeel.butt@linux.dev,
	sashal@kernel.org,rppt@kernel.org,rostedt@goodmis.org,
	roman.gushchin@linux.dev,ritesh.list@gmail.com,rientjes@google.com,
	riel@surriel.com,rdunlap@infradead.org,rakie.kim@sk.com,pfalcato@suse.de,
	peterx@redhat.com,osalvador@kernel.org,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,mhocko@suse.com,mgorman@suse.de,
	matthew.brost@intel.com,ljs@kernel.org,lihongfu@kylinos.cn,
	lihongbo22@huawei.com,liam@infradead.org,lance.yang@linux.dev,
	kraxel@redhat.com,kas@kernel.org,jthoughton@google.com,
	joshua.hahnjy@gmail.com,joern@lazybastard.org,jinmengzhou22@gmail.com,
	jiaqiyan@google.com,jgg@ziepe.ca,jannh@google.com,hughd@google.com,
	harry@kernel.org,hannes@cmpxchg.org,guillaume@morinfr.org,gourry@gourry.net,
	david@kernel.org,dave@stgolabs.net,corbet@lwn.net,byungchul@sk.com,
	brauner@kernel.org,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	azpijr@gmail.com,axelrasmussen@google.com,apw@canonical.com,
	apopple@nvidia.com,aneesh.kumar@kernel.org,almasrymina@google.com,
	ak@linux.intel.com,airlied@redhat.com,aarcange@redhat.com,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-33-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-33-c58829b0625c@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch removed from -mm tree
Message-Id: <20261216003820.7AB771F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: resolve protnone faults without a uffd bit
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/hugetlb: resolve protnone faults without a uffd bit
Date: Tue, 08 Dec 2026 15:50:25 +0100

hugetlb_fault() only restores the protection of protnone entries that
have the uffd bit set, assuming that accessible VMAs cannot have other
protnone entries. If such an entry existed nevertheless, any access to
it would result in an endless fault loop.

We are not aware of a way to trigger this: paths that drop the uffd bit
(fork(), mremap(), unregistering) restore the protection, and
remove_migration_pte() only drops the uffd bit for writable migration
entries, which cannot be created from protnone entries.

Let's be defensive and make any protnone entry in an accessible VMA
accessible again, unless it is an RWP fault that has to be reported to
user space, like do_numa_page() does for small folios.

[david@kernel.org: adjust comments and description]
Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-33-c58829b0625c@kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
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
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>

 mm/hugetlb.c |   27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit
+++ a/mm/hugetlb.c
@@ -6347,32 +6347,33 @@ vm_fault_t hugetlb_fault(struct mm_struc
 	}
 
 	/*
-	 * Protnone hugetlb PTEs with the uffd bit are used by
-	 * userfaultfd RWP for access tracking. Plain PROT_NONE (without the
-	 * marker) is not an RWP fault and is not expected on hugetlb (no
-	 * NUMA hinting), so let normal hugetlb fault handling proceed.
+	 * Protnone hugetlb PTEs with the uffd bit are used by userfaultfd RWP
+	 * for access tracking. Without the bit there is nothing to report, so
+	 * just make the PTE accessible.
 	 */
-	if (pte_protnone(vmf.orig_pte) && vma_is_accessible(vma) &&
-	    huge_pte_uffd(vmf.orig_pte)) {
+	if (pte_protnone(vmf.orig_pte) && vma_is_accessible(vma)) {
 		spinlock_t *ptl;
 		pte_t pte;
 
 		/* Sync: drop hugetlb locks before blocking in handle_userfault() */
-		if (userfaultfd_rwp(vma) && !userfaultfd_rwp_async(vma))
+		if (huge_pte_uffd(vmf.orig_pte) && userfaultfd_rwp(vma) &&
+		    !userfaultfd_rwp_async(vma))
 			return hugetlb_handle_userfault(&vmf, mapping, VM_UFFD_RWP);
 
 		ptl = huge_pte_lock(h, mm, vmf.pte);
 		pte = huge_ptep_get(mm, vmf.address, vmf.pte);
-		/*
-		 * TODO: fix all cases where uffd PTE bits remain in VMAs that
-		 * are no longer registered with uffd.
-		 */
-		if (pte_protnone(pte) && huge_pte_uffd(pte)) {
+		if (pte_same(pte, vmf.orig_pte)) {
 			unsigned int shift = huge_page_shift(h);
 
 			pte = huge_pte_modify(pte, vma->vm_page_prot);
 			pte = arch_make_huge_pte(pte, shift, vma->vm_flags);
-			/* huge_pte_modify() preserves _PAGE_UFFD; drop it on resolution */
+			/*
+			 * huge_pte_modify() preserves _PAGE_UFFD; drop it on
+			 * resolution.
+			 *
+			 * TODO: fix all cases where uffd PTE bits remain in VMAs
+			 * that are no longer registered with uffd.
+			 */
 			pte = huge_pte_clear_uffd(pte);
 			pte = pte_mkyoung(pte);
 			/*
_

Patches currently in -mm which might be from mason@kernel.org are

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

