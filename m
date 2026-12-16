Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381492;
	b=kHJShZSQay9nNPzxi7gEI7LKlyh16MzAJHUo0rp2jMTBf/88aBv1Fk/uFwyfQR0kB6X0
	 CD66f3nVqUoGM+3XKkp36ROXwGgb51mRcRwAZ5f7b8jfUpvrtw0d9IQWsB2+F9qk1Fz67
	 CpJh1WYEPCmshMtxmHoPs2G/lNyYlWPg10PFUw4dKv4fWMsohWz5Lw5seezJjYnZucsA7
	 EfFmJhPPLiVoqySLF0t0SaY960Hi4S/YeSvevCn8ipeo52taEcDl74USzPELHQKizicgw
	 61SHrJiqAAvRjaBxclQT03dE9jXXUVdfS8YRvAKR14O4+ba9zGbKzQDpaMNmGAut0Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381492;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=256qHBJ4eA2SxchHv8TO4hGRUESDPemhFDvsmTCiosE=;
	b=omx3VD4avN5JuXOLTHFHooUzIbCfDLZgRGW9TuXl/H4WfuDZF6TKhAsz9U0ucJzIsh1k
	 vSccnvexx/ggvA8TZlm/HQzPVMjuisqDQLGR+4Q2vqMeZxzbQYCrbtusnWHTqPHFANDia
	 qreZhhqbD/aqele8gW6pYoWE490z8U2SshKY1T3+YheBMvb0KlW4df2eegnsJglUUCcuz
	 K3kIL6wdgNG3/kfB/RHZXI+VR8Z1uBUbByNnrv/sSEobxyy4F+lgzvH49MfYOiDiDPdMZ
	 RZesctTjN+wNOZQWTYEVFSYYVABX+mBfoVzVERbrhwvQkI53/uqz1EHojtXiGCsWw8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y5lNtzRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E64606A31F;
	Wed, 16 Dec 2026 00:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y5lNtzRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205DE1F00936;
	Wed, 16 Dec 2026 00:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381492;
	bh=256qHBJ4eA2SxchHv8TO4hGRUESDPemhFDvsmTCiosE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Y5lNtzRxdiX+V47VI3ONuGUo9YjZ+hpv7Oqs3CYAbwe7FnNmstZzBYDY+ZD0Xzjrx
	 phReaGxpkHhzpOqihdStMLAv0I8YHrILXEbASUPqxyqIMOwPv6wL/GNHgHOlaQaRCH
	 tfk2Nka+9C+1isP/RKAC+tdmP+8W9sgwu8bE4+PM=
Date: Tue, 15 Dec 2026 16:38:11 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vivek.kasireddy@intel.com,vbabka@kernel.org,surenb@google.com,
	stable@vger.kernel.org,skhan@linuxfoundation.org,shy828301@gmail.com,
	shakeel.butt@linux.dev,sashal@kernel.org,rppt@kernel.org,rostedt@goodmis.org,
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-28-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-28-c58829b0625c@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch removed from -mm tree
Message-Id: <20261216003812.205DE1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: unshare PMDs of a split VMA if allocating its lock fails
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/hugetlb: unshare PMDs of a split VMA if allocating its lock fails
Date: Tue, 08 Dec 2026 15:50:20 +0100

If we split a VMA that has shared PMD page tables mapped, and allocating
the hugetlb VMA lock for the new VMA fails, a fault in the new VMA can
race with a hole punch and access page tables that were already freed.

__split_vma() calls hugetlb_vm_op_open() for the new VMA, which
allocates its hugetlb VMA lock in hugetlb_vma_lock_alloc(). If that
allocation fails, the new VMA is left without a lock.

A VMA that has shared PMD page tables needs the hugetlb VMA lock, since
the lock synchronizes huge_pmd_unshare() with concurrent page table
walks, including faults.

want_pmd_share() and page_table_shareable() prevent new sharing without
the lock, but a split leaves previously shared page tables in place for
the new VMA, and hugetlb_vm_op_open() can't currently return an error if
the allocation fails.

This can, for example, happen for an OOM victim. Then, nothing prevents
a hole punch from unsharing the page table of the new VMA while a fault
in the new VMA is still using it, and the last other sharer from freeing
it:

    fault in the new VMA             hole punch, then munmap()
    ====================             =========================
    hugetlb_vma_lock_read()
      no lock, does nothing
    huge_pte_alloc()
      pointer into shared table
    folio_zero_user()
                                     hugetlb_vma_trylock_write()
                                       no lock, returns 1
                                     huge_pmd_unshare(new VMA)
                                       pud_clear()
                                     last sharer frees the table
    huge_pte_lock()
    set_huge_pte_at()

Let's fix it by unsharing the PMD page tables of a new VMA that has no
lock. Also, exit hugetlb_split() early if the original VMA has no lock,
as it cannot have shared PMD page tables then.

This has low urgency, as it requires allocating the hugetlb VMA lock to
fail during a split, which is practically only possible for OOM victims,
and a race with a hole punch.

[david@kernel.org: return early if the original VMA has no lock, adjust comment and description]
Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-28-c58829b0625c@kernel.org
Fixes: 131a79b474e9 ("hugetlb: fix vma lock handling during split vma and range unmapping")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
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

 include/linux/hugetlb.h           |    6 ++++--
 mm/hugetlb.c                      |   17 ++++++++++++++++-
 mm/vma.c                          |    2 +-
 tools/testing/vma/include/stubs.h |    3 ++-
 4 files changed, 23 insertions(+), 5 deletions(-)

--- a/include/linux/hugetlb.h~mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails
+++ a/include/linux/hugetlb.h
@@ -274,7 +274,8 @@ long hugetlb_change_protection(struct vm
 		unsigned long cp_flags);
 void hugetlb_unshare_all_pmds(struct vm_area_struct *vma);
 void fixup_hugetlb_reservations(struct vm_area_struct *vma);
-void hugetlb_split(struct vm_area_struct *vma, unsigned long addr);
+void hugetlb_split(struct vm_area_struct *vma, struct vm_area_struct *new,
+		unsigned long addr);
 
 unsigned int arch_hugetlb_cma_order(void);
 
@@ -457,7 +458,8 @@ static inline void fixup_hugetlb_reserva
 {
 }
 
-static inline void hugetlb_split(struct vm_area_struct *vma, unsigned long addr) {}
+static inline void hugetlb_split(struct vm_area_struct *vma,
+		struct vm_area_struct *new, unsigned long addr) {}
 
 #endif /* !CONFIG_HUGETLB_PAGE */
 
--- a/mm/hugetlb.c~mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails
+++ a/mm/hugetlb.c
@@ -4908,7 +4908,8 @@ static int hugetlb_vm_op_split(struct vm
 	return 0;
 }
 
-void hugetlb_split(struct vm_area_struct *vma, unsigned long addr)
+void hugetlb_split(struct vm_area_struct *vma, struct vm_area_struct *new,
+		unsigned long addr)
 {
 	/*
 	 * PMD sharing is only possible for PUD_SIZE-aligned address ranges
@@ -4919,8 +4920,13 @@ void hugetlb_split(struct vm_area_struct
 	 * walks (except hardware and gup_fast()).
 	 */
 	vma_assert_write_locked(vma);
+	vma_assert_write_locked(new);
 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
 
+	/* Shared PMDs require a hugetlb VMA lock. */
+	if (!__vma_shareable_lock(vma))
+		return;
+
 	if (addr & ~PUD_MASK) {
 		unsigned long floor = addr & PUD_MASK;
 		unsigned long ceil = floor + PUD_SIZE;
@@ -4939,6 +4945,15 @@ void hugetlb_split(struct vm_area_struct
 			hugetlb_unshare_pmds(vma, floor, ceil, /* take_locks = */ false);
 		}
 	}
+
+	/*
+	 * If we failed to allocate the hugetlb VMA lock, unshare everything
+	 * that the new VMA covers.
+	 */
+	if (!__vma_shareable_lock(new))
+		hugetlb_unshare_pmds(new, ALIGN(new->vm_start, PUD_SIZE),
+				     ALIGN_DOWN(new->vm_end, PUD_SIZE),
+				     /* take_locks = */ false);
 }
 
 static unsigned long hugetlb_vm_op_pagesize(struct vm_area_struct *vma)
--- a/mm/vma.c~mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails
+++ a/mm/vma.c
@@ -590,7 +590,7 @@ __split_vma(struct vma_iterator *vmi, st
 	 */
 	vma_adjust_trans_huge(vma, vma->vm_start, addr, NULL);
 	if (vma_is_hugetlb(vma))
-		hugetlb_split(vma, addr);
+		hugetlb_split(vma, new, addr);
 
 	if (new_below) {
 		vma->vm_start = addr;
--- a/tools/testing/vma/include/stubs.h~mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails
+++ a/tools/testing/vma/include/stubs.h
@@ -469,7 +469,8 @@ static inline void vma_adjust_trans_huge
 {
 }
 
-static inline void hugetlb_split(struct vm_area_struct *, unsigned long) {}
+static inline void hugetlb_split(struct vm_area_struct *,
+		struct vm_area_struct *, unsigned long) {}
 
 static inline bool vma_supports_mlock(const struct vm_area_struct *vma)
 {
_

Patches currently in -mm which might be from mason@kernel.org are

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

