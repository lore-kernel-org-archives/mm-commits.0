Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381491;
	b=wgvigJkeqb3jmwIjDDJyTMbYTq/htxx7RGr8MsmM9ONI8GGe7FNwR7ow6Aywg+xQPXam
	 kdqenH3xBgzXEu57Ovc3NWGUeCgi2YDY7JkJeDAR08qF7tZ/UDpHCywD4+sVuGP2RP0aK
	 24dS/Oba1xqHwK9gT/myawBbEOzLIKxfQ80FriUUhXzyQuTKJ6bxigKKuQYuc77Vs5ZgQ
	 UDlirpJwA2/51uFXYVplZdiChdkGdIjNHWz3eKEv9MvYVEAjT6K3zMIR0+5jXJbPRfplD
	 gwNzbhHsllr8Jygt4Y/IGq8BlxGnHFbB+gFbZw9kBFcM1TVPZGHOmjMHqT/2CdfRuRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381491;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=p6Q6bXnbK+peh+fih9ADDychUNZ94H4P66fAEPR1KKQ=;
	b=1FbQzS1IY1pw6ei+qk3832UGAHeecwPQKbGntlQiZVOIhfhodKRQIUC01BZ0TdPn3HVd
	 /KHarvjkSJDOqhPkAZQ8FmUDW8KIiXAQVVcrkDgjzur7qWycIpNk+Xknocf0ZKnZmsZk4
	 4xNFDfU7fGSn/pw+ehVyD7FWEjDKLo0Ev9ghnOg+tbWz183JZfxsbD8Y3FpEMGBanptlf
	 NwwOd82qh2tea5tHOw7QcEy03RGMYbJDhHHmiMU9+BXDv1xQfLaxKXWwqbrIHfI5vJYp+
	 TTF68VL7BwjYVRoYqtp1qo5bSHw82SepumAAiQIzYnBIZ7qdJVUhTo0JDM8ImBuy8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yVsEBx91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E6F606A324;
	Wed, 16 Dec 2026 00:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yVsEBx91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97A41F00936;
	Wed, 16 Dec 2026 00:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381491;
	bh=p6Q6bXnbK+peh+fih9ADDychUNZ94H4P66fAEPR1KKQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yVsEBx91PTLphFM9HWD78br82bvFo5iOzrfn9R1AOCcaf09bgUBAqOUvLFs2+2VNs
	 yefnKQb+lwNpw39d0p4ITdud/IxtTafk0MudYnr0cYeviyD6BOAQu+2T0hSp93thfs
	 JsnHKG2FvGUsgZWw4wm04Pos07sMqphIxgWkxVpQ=
Date: Tue, 15 Dec 2026 16:38:10 -0800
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing.patch removed from -mm tree
Message-Id: <20261216003810.D97A41F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: don't unshare PMDs without PMD table sharing
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: don't unshare PMDs without PMD table sharing
Date: Tue, 08 Dec 2026 15:50:19 +0100

When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
between vma_prepare() and vma_complete(), and hugetlb_split() unshares
PMD tables in the PUD_SIZE interval surrounding the split address. When
we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
unshares PMD tables in all PUD_SIZE intervals that the VMA fully covers.

However, on ARM and PA-RISC, vma_prepare() takes flush_dcache_mmap_lock(),
which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
mmu_notifier_invalidate_range_start(), which might sleep. On s390, user
space can make ALIGN(vma->vm_start, PUD_SIZE) in hugetlb_unshare_all_pmds()
overflow to 0.

None of these architectures supports PMD table sharing, so there is
nothing to unshare in the first place.

Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
might sleep in atomic context, and registering a hugetlb VMA in the
topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
time with locks held. It doesn't make any sense to try unsharing.

Let's fix it by returning early from hugetlb_unshare_pmds() if PMD table
sharing is not supported.

This has medium urgency, as unprivileged user space can stall the system
for a long time on s390x.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org
Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA split, not before")
Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing mode")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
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
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/hugetlb.c~mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing
+++ a/mm/hugetlb.c
@@ -7680,6 +7680,9 @@ static void hugetlb_unshare_pmds(struct
 	spinlock_t *ptl;
 	pte_t *ptep;
 
+	if (!IS_ENABLED(CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING))
+		return;
+
 	if (!(vma->vm_flags & VM_MAYSHARE))
 		return;
 
_

Patches currently in -mm which might be from david@kernel.org are


