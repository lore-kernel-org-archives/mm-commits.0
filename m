Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381453;
	b=vzyjcUwNjOZF1I9olgfqtJyf2ensuoD4Bc8Lkf701kaWLuvtegzsGvItdbGNtHQCf5lD
	 NIQpJry8EmrAOuPIfdDukHHDlv5kbfrUnMLUed87EJ3Hr2vCA4bzU8ECmfcuFCg5ovp54
	 3WMH+Ebp7Z0l5AOYbLF0s30VhyYO2Nxh9dWRk2B50p5hTWxxL1S5BdAba7CEPSeH3CTCC
	 aD60ZTdzdjuRrEHcKktM6wexShRGgOorXebsV5s5EXijkllZAS8Hzwj5GfGWqwq51uTC6
	 IL7qdmhU/MiPJiNPOXn/bg+H9DrrOWOy6f9kCm5TWJ+wic+wfizphgLbn96REWKsdIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381453;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Kxi9SfIwsxyng5BIt/TdIeUh/dglIYvmRSf+JBfzQLs=;
	b=ijjTZEffHWeL+1jxMh2F599GcHX4+0ZC5o6uk3t4PDgkJELEhgMf6t/K/SgoCthcemA9
	 +9nRLztKmfzevirKjG/N6bEhDmj8VQBsGlQwSleraFvJfwsXUD83LtZ0VULhEoERrSsbK
	 JSJD8CmdX4FFFj4asEznePC7e6ZGHRBrwL2qfRlSoAX/ZFNzN8apMph2uW7Q03/zfxgGN
	 FROuUdS+eAzjw+tc13DsAUIRI6IdDCWr0buewtLKmG8eIshQwmn91p0DlO/zxzu6Ys5+D
	 FxXDbsFrJDWkWJb15Oks4mgTZq2r9dk4w1moUc4K7CQSg9LauzfZ6EGDZsx7Cc1V+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Sbwcm/UD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27F2606A31D;
	Wed, 16 Dec 2026 00:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Sbwcm/UD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FDC71F00936;
	Wed, 16 Dec 2026 00:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381453;
	bh=Kxi9SfIwsxyng5BIt/TdIeUh/dglIYvmRSf+JBfzQLs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Sbwcm/UD6C1iLLIdS/sxBw6o3IS+7pMTxw6BHYjaVeOlGqRZpupijKAgM/OBl8m+g
	 99FMjKkOg6suoXcDc7QROkwlCAuKoCp91Kc9S9WloLd09lOzvht6kTZk7Mp4G96Fc/
	 IBNW0572tsxwQSB3yeoT8LUTJbs67vrTu9cynwAY=
Date: Tue, 15 Dec 2026 16:37:33 -0800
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-5-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-5-c58829b0625c@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages.patch removed from -mm tree
Message-Id: <20261216003733.8FDC71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: report reservations that we actually added from hugetlb_reserve_pages()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: report reservations that we actually added from hugetlb_reserve_pages()
Date: Tue, 08 Dec 2026 15:49:57 +0100

memfd_alloc_folio() uses hugetlb_reserve_pages() to reserve the index
of the folio it is about to allocate. If allocating the folio or adding
it to the page cache fails, it undoes that reservation, but only if
hugetlb_reserve_pages() reported that it actually performed the
reservation.

If the index was already reserved, for example through an mmap() of the
same file, memfd_alloc_folio() must not undo that reservation.

However, if hugetlb_reserve_pages() races with another reservation for
the same index, region_add_limited() can reserve fewer pages than
region_chg() counted. hugetlb_reserve_pages() will then hand back the
surplus charges, but still report the number of pages that region_chg()
counted.

Consequently, after racing with hugetlbfs_file_mmap() reserving the same
index, memfd_alloc_folio() will undo the reservation of the mmap() caller
on error, and a later fault at that index can fail with SIGBUS.

Reproduced by artificially delaying hugetlb_reserve_pages() after
region_chg() during IOMMU_IOAS_MAP_FILE of a hugetlb memfd, while another
process mmap()s the memfd, and failing the page cache insertion with
fault injection. Once all unreserved huge pages are in use, the mmap()
caller gets SIGBUS on fault.

Let's fix it by only reporting the reservations that we actually added.
Other callers are not affected, as they only care about error vs.
success, not the actual number of reserved pages.

This has low urgency, as it requires an allocation failure after racing
with an mmap() of the same file.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-5-c58829b0625c@kernel.org
Fixes: 717cf9357325 ("mm/memfd: reserve hugetlb folios before allocation")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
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
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages
+++ a/mm/hugetlb.c
@@ -6868,9 +6868,9 @@ next:
 /*
  * Update the reservation map for the range [from, to].
  *
- * Returns the number of entries that would be added to the reservation map
- * associated with the range [from, to].  This number is greater or equal to
- * zero. -EINVAL or -ENOMEM is returned in case of any errors.
+ * Returns the number of huge pages that we reserved in the range [from, to],
+ * or a negative error code.  On a later error, callers must only undo
+ * these reservations, not reservations that already existed in the range.
  */
 
 long hugetlb_reserve_pages(struct inode *inode,
@@ -7013,6 +7013,11 @@ retry:
 			rsv_adjust = hugepage_subpool_put_pages(spool,
 								chg - add);
 			hugetlb_acct_memory(h, -rsv_adjust);
+			/*
+			 * Only report the reservations that we added, such that
+			 * callers will not undo the racing reservations.
+			 */
+			chg = add;
 		} else if (h_cg) {
 			/*
 			 * The file_regions will hold their own reference to
_

Patches currently in -mm which might be from david@kernel.org are


