Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381445;
	b=vuWl4sUii/Ym5bcnnUP/S8A4MZw9Xzm4vcd0eUIJNbguSSzD53wqiMrZhh+Riqu9ZY9z
	 daRBTZsgduefukbzU6h/Y71aI23S5NUJWPto9BGF3OdFwmBiRsKX/o9BbZQs16VH7H4O6
	 0mTJ9N9J/wQ6T+41eYxZZd6dpGaiK95CvSoHD5kdQjZWNoajNYQ7AD4Gjq/AdK3EtC0lF
	 rXGobgZihJKIlV4jIfSYUAiQGji3qPfsQEE3YgyStDeufEESGGQ9WU6k33afW1Ux5GsR8
	 +3mUlcNtLnQ5GuiBMQYB2NzOw2lM6KRKp2jSnfOl+vvAep22qNofstpad/ABkSt59fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381445;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=d77NVBxBOFEsoBmklEE4HrwHwmjptrO4DBnQ8LiAMJ0=;
	b=HszLxrFkyJStj1PUvbTVXZRTtiiYuvbpvYrzcfCb4MEMJHd4ZHD76VDFhJRmCIX6OTUB
	 7TdFKH9luz9YD58mqVpui0ZdgobFYN2t0X3Zyl5yuN6q5WLE8u6UsXNH2fwsyVLbAeVVv
	 s0mn6ZlH9nKD2krAmO4EsoZskFIuCPShNLyWIt+5vmffJTpf3PqfOf8fiBYrPsKi6mbsV
	 i0OMTz7T1lPhpM5fyVMhYlcTZhKjsg1AsiUH5bqVwF6vMinnqSJvNH1bZkTDYB0VHBTFN
	 DLxj0Hlx92BHKWAwojnLWzfJyPU9+9zbwSvBXlO9xRJLqDMpQfRTLo9veY3cZ+IZ+GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uCFGZKqA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB08606A31D;
	Wed, 16 Dec 2026 00:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uCFGZKqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA34F1F00936;
	Wed, 16 Dec 2026 00:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381445;
	bh=d77NVBxBOFEsoBmklEE4HrwHwmjptrO4DBnQ8LiAMJ0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uCFGZKqAzpUgeCj0fbBrsuAyNSLMv2gj2ci9ZOb6+s2HsoHlNWSHWZqgp193D0i/g
	 1phTZzP6PQlUEh/DXTVgVZWkd/FqNuj2/gwQcH5A4nppqHoMQuyp/CnFirtjbAgOfl
	 oKiNjcYFw9HCWkvc64Q2mTuv28yN464XOeEOVurA=
Date: Tue, 15 Dec 2026 16:37:24 -0800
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-2-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-2-c58829b0625c@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-restore-the-reservation-if-vma_needs_reservation-fails.patch removed from -mm tree
Message-Id: <20261216003724.EA34F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: restore the reservation if vma_needs_reservation() fails
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-restore-the-reservation-if-vma_needs_reservation-fails.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: restore the reservation if vma_needs_reservation() fails
Date: Tue, 08 Dec 2026 15:49:54 +0100

Patch series "mm/hugetlb: various fixes (2)", v3.

This is a bunch of hugetlb fixes, which I didn't want to send separately
to not cause a mess on the list.  Most of them are from Sashiko reports,
and some found while working on them.  Chris reported quite some as well.

I was able to reproduce and test most of them.


This patch (of 32):

When we fault in a folio in a shared hugetlb mapping at an index that is
not reserved yet, for example because the mapping was created with
MAP_NORESERVE, alloc_hugetlb_folio() is responsible for performing the
hugetlb reservation for the folio's index in the reserve map.

If something goes wrong before adding the folio to the page cache,
restore_reserve_on_error() will call vma_needs_reservation(), which can
fail to allocate a file_region in corner cases.

In that case, we will leave the reserve map unchanged and free the folio
without HPG_restore_reserve. Consequently, nothing backs the reservation.
The same happens on a min_size= mount if alloc_hugetlb_folio() took the
reservation from the subpool minimum: the folio then has
HPG_restore_reserve, but we clear it when vma_needs_reservation() fails.

When we later try again to allocate+populate the page cache, we will
consume the reservation for that index in the reserve map, although we
never accounted for a reservation. This will underflow resv_huge_pages
and the subpool usage.

Reproduced both cases with fault-injection, failing the file_region
allocation in restore_reserve_on_error() when the first UFFDIO_COPY
attempt into a MAP_SHARED|MAP_NORESERVE mapping fails:

(1) memfd, after the retry:

	HugePages_Rsvd: 0 -> 18446744073709551615

(2) hugetlbfs mount with min_size=, after unmounting:

	HugePages_Rsvd: 0 -> 18446744073709551615

Let's fix it by setting or keeping HPG_restore_reserve for folios in
shared mappings in this unlikely error case, such that free_huge_folio()
will restore the reservation.

Restructure the code to make it at least a little bit easier to
understand.

This has low urgency, as the file_region allocation is very unlikely to
fail.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-2-c58829b0625c@kernel.org
Fixes: 846be08578ed ("mm/hugetlb: expand restore_reserve_on_error functionality")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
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
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-restore-the-reservation-if-vma_needs_reservation-fails
+++ a/mm/hugetlb.c
@@ -2731,21 +2731,27 @@ void restore_reserve_on_error(struct hst
 {
 	long rc = vma_needs_reservation(h, vma, address);
 
-	if (folio_test_hugetlb_restore_reserve(folio)) {
-		if (unlikely(rc < 0))
-			/*
-			 * Rare out of memory condition in reserve map
-			 * manipulation.  Clear hugetlb_restore_reserve so
-			 * that global reserve count will not be incremented
-			 * by free_huge_folio.  This will make it appear
-			 * as though the reservation for this folio was
-			 * consumed.  This may prevent the task from
-			 * faulting in the folio at a later time.  This
-			 * is better than inconsistent global huge page
-			 * accounting of reserve counts.
-			 */
+	if (unlikely(rc < 0)) {
+		/*
+		 * Rare out of memory condition in reserve map manipulation.
+		 *
+		 * In shared mappings, the reserve map has the reservation for
+		 * this index, so let folio freeing code restore it.
+		 *
+		 * Otherwise, don't restore the reservation, making it appear
+		 * as though it was consumed. This may prevent the task from
+		 * faulting in the folio at a later time, but is better than
+		 * inconsistent global huge page accounting of reserve counts.
+		 */
+		if (vma->vm_flags & VM_MAYSHARE)
+			folio_set_hugetlb_restore_reserve(folio);
+		else
 			folio_clear_hugetlb_restore_reserve(folio);
-		else if (rc)
+		return;
+	}
+
+	if (folio_test_hugetlb_restore_reserve(folio)) {
+		if (rc)
 			(void)vma_add_reservation(h, vma, address);
 		else
 			vma_end_reservation(h, vma, address);
@@ -2770,11 +2776,6 @@ void restore_reserve_on_error(struct hst
 				 * on a subsequent allocation.
 				 */
 				folio_set_hugetlb_restore_reserve(folio);
-		} else if (rc < 0) {
-			/*
-			 * Region cache allocation can fail even if an entry exists.
-			 * Leave the flag and reserve map unchanged.
-			 */
 		} else {
 			/*
 			 * No reservation present, do nothing
_

Patches currently in -mm which might be from david@kernel.org are


