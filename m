Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381474;
	b=2XSn0wWsbTu3TfG/UgWIXuQsEsfVWPAixPgL12nz7aHqBOCXt+Q17YSSkEFedprBfOp8
	 fDz4eGxpUX6wAo2T9+qNF82gue0F1P1wr5iMf3QH2e7rMuXkrbQTjtA+zD75OP/IM80YR
	 4WPDknmABvINc9SoenJX99DkObxQnZB0msRzKDOZCmJyjCq38z5/BoPHJtVncalVTcQPY
	 dTJq5Cv0N8bVQN0mWB0AtpQDY2a8d3rnuunYnaAh3WJgOO82cjvEk7BZlGQZTINvp8I8K
	 wcZKXQksESqfyiSjO89JoMCNedYUoBLbTVAlzwNVPGuTjMkSdLfFVDf0RMYn8a8fHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381474;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=t2YQ3wcqLj8QxYZsCV0n0O/vfH0kMXq4UKEOgdlav0A=;
	b=q+HX84wy0J8iLjPjuE9X/BQU7gU3zw2vI9eam3WQiwDZJkVjHxiP3g+w1jttVrROO9Z7
	 syAdIiJ76hDEshVZECiyB233jQyU0E8CQxRqan6GjeQNj+Qks50I59u6bnzTmPd+ADfwf
	 42H6HqzPfG5GRxhqsDq8zOXNHPolT+1WImAv8jXK725TUhsAQnlq6aRDa0HyoZrdXEuN5
	 vCzQzBhOs40aStPKOg3dgueEJGTpdi7ru1g6wCglZMnAw40TvAzjWOoSO0wu7jHcFrhQm
	 C+QJWHz71l3rQcVJbqzdSwLMct7NII+4Az388aLgA2GEhOfv+5vufEu5xDDp8fCjDGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aPhPdHTR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D57606A321
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aPhPdHTR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E439F1F00936;
	Wed, 16 Dec 2026 00:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381474;
	bh=t2YQ3wcqLj8QxYZsCV0n0O/vfH0kMXq4UKEOgdlav0A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aPhPdHTRa5KTA7q0rqtY/++sw+sqpJNc3Nw0W0ZplR+q2zhyJ+irFyndSMzCdrLyb
	 VofugknRdQmQ9nDZUFnB2yrSIQsAU9GgPCccxYJy0Gm3aILVUFAQlECjhka8++2dzU
	 D6WX0AObQN5sKmLoZMZQM3EQ6XnrFpcufe5PrbDA=
Date: Tue, 15 Dec 2026 16:37:53 -0800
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
In-Reply-To: <20261208-hugetlb_fixes_2-v3-17-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-17-c58829b0625c@kernel.org>
Subject: [merged mm-stable] hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit.patch removed from -mm tree
Message-Id: <20261216003753.E439F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: don't overflow the end of the unmap range on 32-bit
has been removed from the -mm tree.  Its filename was
     hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: hugetlbfs: don't overflow the end of the unmap range on 32-bit
Date: Tue, 08 Dec 2026 15:50:09 +0100

When truncating a file or punching a hole, hugetlb_vmdelete_list() uses
vma_offset_end() to translate the end of the range in the file to an
address in the VMA, limited to the end of the VMA.

However, the end of the range can lie far beyond the end of the VMA, and
on 32-bit, calculating the address can overflow before we limit it.

Consequently, we might unmap only part of the VMA, or nothing at all. For
example, when punching a hole covering the first 4.5 GiB of a file that
is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
hugetlb_unmap_file_folio() later unmaps the page cache folios, but
anonymous folios in private mappings, and for example poison markers,
stay in the hole.

Let's fix it by checking whether the range ends beyond the VMA before
calculating the address, which also simplifies the code.

This has low urgency, as it requires 32-bit and punching a hole that
extends 4 GiB or more past the start of a mapping. No need to CC stable.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-17-c58829b0625c@kernel.org
Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to take a range to delete")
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
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>

 fs/hugetlbfs/inode.c |   17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit
+++ a/fs/hugetlbfs/inode.c
@@ -346,10 +346,10 @@ static bool hugetlb_vma_maps_pfn(struct
 }
 
 /*
- * Can vma_offset_start/vma_offset_end overflow on 32-bit arches?
- * No, because the interval tree returns us only those vmas
- * which overlap the truncated area starting at pgoff,
- * and no vma on a 32-bit arch can span beyond the 4GB.
+ * The interval tree returns only VMAs that overlap the range starting at
+ * start, so vma_offset_start() stays within the VMA on 32-bit.
+ * The end can lie far beyond the VMA.  vma_offset_end() must check the
+ * page offset before converting it to an address.
  */
 static unsigned long vma_offset_start(struct vm_area_struct *vma, pgoff_t start)
 {
@@ -363,15 +363,12 @@ static unsigned long vma_offset_start(st
 
 static unsigned long vma_offset_end(struct vm_area_struct *vma, pgoff_t end)
 {
-	unsigned long t_end;
+	const pgoff_t nr_pages = end - vma->vm_pgoff;
 
-	if (!end)
+	if (!end || nr_pages >= vma_pages(vma))
 		return vma->vm_end;
 
-	t_end = ((end - vma->vm_pgoff) << PAGE_SHIFT) + vma->vm_start;
-	if (t_end > vma->vm_end)
-		t_end = vma->vm_end;
-	return t_end;
+	return vma->vm_start + (nr_pages << PAGE_SHIFT);
 }
 
 /*
_

Patches currently in -mm which might be from david@kernel.org are


