Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381455;
	b=F8gYwPqIufdyrgdnKp8yOqoxV15tmaI2exEDvqdbDdODazppV2/gfuF39L6rnOa9sRg2
	 3WffhSrCNyJU0MBA5tMEz/rXQNj4In1lFxPNN0xxJUE/TDqLuG/Q/q2dX2w3CvuaJi/JU
	 smX5Owksws2Rs3ePCPyVgkaOISM6zPuGPY+5xH5bPW3UgsyJIUjb8x1+F/KVcDREtdF8I
	 EXb9W5mdO2tU+LA2HWJm1uVPJ4eY3ZTvCvo0r6g/tg/BjmuAyFSW/N4MXMRMnuA11f0zB
	 t1qiVBueTDkQhI9Cyw9B0aC57QCoboA4ik7MdvDO1QrRKuIt2PBjFlE0/fPaz7eVSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381455;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QTeY8reeQJ4EFl7t1500K4AwcbkiDbDbE7Ual+5s8h8=;
	b=mheMQtERjvU1ykpQ2BBhoRpJ6QOjFq2dZYHDloxGsDlKBzg5CDKkbrGBVPFSi8vU4zWQ
	 1hAF41yFplZkJKzJJD5B00GX7wKjTYEnE0C4FHjq6MZMmnOQPUBx7m0HoSrAxZSs5+J1y
	 mvirNMJ4dZOosd0fU6k2fFLOd1W6GAC1hQ/GgKGFb4uWRCneU/qsVeGpPD594SIsh78Hm
	 WT05ejOsfVFZwSST6R7RUgRgInO0Mh19a8SuI0pczMuEqaBY10j75NZVz3GVhjg6QLMk6
	 htQiKTliix7fDUogU7taS9iBO1sI/ojhTr8GZAz07OwXPvPj3EXDIXJe5GqP/vVB08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Tt93V3X8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962E3606A322
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Tt93V3X8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526791F00936;
	Wed, 16 Dec 2026 00:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381455;
	bh=QTeY8reeQJ4EFl7t1500K4AwcbkiDbDbE7Ual+5s8h8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Tt93V3X8fzqVotuswpP6hjxTt9t6FMqnXmMXRtv+HkXy0bH/qEvrq8jBdnFdddeXX
	 F9RHF4FotBpQZZeqUUIKo/mhSw0wtEyHv63Qo3LxqB86mA4Ttw89WtHYvlwPCL8PIm
	 d8tidA7Py1NciUdcJv0NS95Yb0fTZkEPR1hV5tEw=
Date: Tue, 15 Dec 2026 16:37:34 -0800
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-6-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-6-c58829b0625c@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-keep-hpage_resv_unmapped-when-forking.patch removed from -mm tree
Message-Id: <20261216003735.526791F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-keep-hpage_resv_unmapped-when-forking.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
Date: Tue, 08 Dec 2026 15:49:58 +0100

If a COW fault of the owner of a MAP_PRIVATE hugetlb reservation fails to
allocate a folio, the owner keeps the folio, and unmap_ref_private()
unmaps it from all other private VMAs that map it.

We mark these VMAs with HPAGE_RESV_UNMAPPED, such that future faults in
them fail instead of looking like the data was lost.

However, when a process whose VMA has HPAGE_RESV_UNMAPPED set forks,
hugetlb_dup_vma_private() clears vm_private_data of the child's VMA,
including HPAGE_RESV_UNMAPPED.

Consequently, faults in the grandchild of the original process can map a
page cache folio or a new zeroed folio without any signal, silently
losing the data.

Reproduced by forking a child after writing to a folio in a private
mapping, exhausting the pool such that the COW fault of the owner fails,
and letting the child fork a grandchild after freeing up the pool again:
the child gets SIGBUS when accessing the folio, but the grandchild reads
zeroes.

Let's fix it by keeping HPAGE_RESV_UNMAPPED when clearing the private
data of the child's VMA.

This has low urgency, as it requires a failed COW fault due to an
exhausted pool, followed by a fork(). No need to CC stable.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-6-c58829b0625c@kernel.org
Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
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

 mm/hugetlb.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-keep-hpage_resv_unmapped-when-forking
+++ a/mm/hugetlb.c
@@ -1218,7 +1218,7 @@ void hugetlb_dup_vma_private(struct vm_a
 {
 	VM_WARN_ON_ONCE_VMA(!vma_is_hugetlb(vma), vma);
 	/*
-	 * Clear vm_private_data
+	 * Clear vm_private_data, except for HPAGE_RESV_UNMAPPED
 	 * - For shared mappings this is a per-vma semaphore that may be
 	 *   allocated in a subsequent call to hugetlb_vm_op_open.
 	 *   Before clearing, make sure pointer is not associated with vma
@@ -1227,7 +1227,10 @@ void hugetlb_dup_vma_private(struct vm_a
 	 *   been called to allocate a new structure.
 	 * - For MAP_PRIVATE mappings, this is the reserve map which does
 	 *   not apply to children.  Faults generated by the children are
-	 *   not guaranteed to succeed, even if read-only.
+	 *   not guaranteed to succeed, even if read-only.  But keep
+	 *   HPAGE_RESV_UNMAPPED: if the reservation owner unmapped folios
+	 *   from this VMA when its COW fault failed, faults in children must
+	 *   fail as well.
 	 */
 	if (vma->vm_flags & VM_MAYSHARE) {
 		struct hugetlb_vma_lock *vma_lock = vma->vm_private_data;
@@ -1235,7 +1238,11 @@ void hugetlb_dup_vma_private(struct vm_a
 		if (vma_lock && vma_lock->vma != vma)
 			vma->vm_private_data = NULL;
 	} else {
+		const bool unmapped = is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED);
+
 		vma->vm_private_data = NULL;
+		if (unmapped)
+			set_vma_resv_flags(vma, HPAGE_RESV_UNMAPPED);
 	}
 }
 
_

Patches currently in -mm which might be from david@kernel.org are


