Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324391;
	b=Wa7/Zsg7JoHwJ+mq+uLKtuP0X/JaZi5++fnxLHrida2s1QqEqd52LTa+ha7THKSNzxDO
	 lEp6BARP2Z7/HCL7HIhiQMjf5Ljrz7ctFJ2PrCqFSDgxlGR1IDJ2f+2pYxo6iTjvpuHnP
	 I52CgO2u9739xxXwWvuHxou6T0md+E3mXWOEraBuHUptWgFnry+cpyDgzEWzd+EZdWLAp
	 opbNzxt2lMGRDWrdYNjEqTuJheNy2q6OkhTlq6XawSiTD0U2UzHsL4TNlON+hOosnmhtc
	 EPwj1EVpSqB8EpScmbq5+wzmQIi3BXimaPoKk5Fe/rXLfGDV6JIJdHqoYRtTlnMwdxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324391;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0gUAi0TZp9g8tpJPb1jevkJCwM7tjwAuRs9yo7kvQ/g=;
	b=rdITBKUHBYiOx49so6Bol+yjFx4vRRFFWYD9ZhQ6ASjeHvZv6pgVwimJrvOfD5qdX72Y
	 kp7xl8pHbQHepGJwWJeJXVZYIsrmLUeKRv36kLjdwAJZMptesXQ+LB2XrPAoY1H2lQcB4
	 /rZ5L3MDynOQ1Fzh1yzEkNjIsPQhTIVINmYYlUW4ccbu5lFQga9XgfHDUioRAIx9Ncd6P
	 7kX4JFF87VhMbIPbGOq6rTcJh3+cBdz+NSIwV/1kCrVNQU7VqtVuwaeHKmXRg8nhfBJGS
	 0OLQ9qlAsrvj8UzijMGFkL5gN9qf9Fq2wKlK8vWay5jTOki0uguoRUun15MMBc1BYcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="L/FcUoU9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2052C606A32D
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 18:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=L/FcUoU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F30D1F00893;
	Thu,  3 Dec 2026 18:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796324390;
	bh=0gUAi0TZp9g8tpJPb1jevkJCwM7tjwAuRs9yo7kvQ/g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=L/FcUoU9ngPnUNqh33E/62HsLdhIT9M3cOgtWhV15E4ax3JeNLbXnSdXDdFFN0in5
	 +SAsWmNqYrTIidbv0UZ6qFue/HTP2o8ykxXt9vVYLAWvzC+1U3G6dCd3Um7OPkDBP/
	 JRNHPGFXlD81mD6H4JPf8polmWXUq9pnEckcWerI=
Date: Thu, 03 Dec 2026 10:59:50 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125-hugetlb_fixes_2-v1-4-db27fd2f71a8@kernel.org>
References: <20261125-hugetlb_fixes_2-v1-4-db27fd2f71a8@kernel.org>
Subject: [to-be-updated] mm-memfd-mark-new-hugetlb-folios-migratable.patch removed from -mm tree
Message-Id: <20261203185950.9F30D1F00893@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/memfd: mark new hugetlb folios migratable
has been removed from the -mm tree.  Its filename was
     mm-memfd-mark-new-hugetlb-folios-migratable.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/memfd: mark new hugetlb folios migratable
Date: Wed, 25 Nov 2026 23:33:02 +0100

memfd_alloc_folio() adds a new hugetlb folio to the page cache, but
never sets it migratable, unlike hugetlb_no_page() and
hugetlbfs_fallocate().

Later faults will find it as an existing folio and never set the
migratable flag.

Such a folio can never be isolated for migration, even once it is no
longer pinned, which breaks memory offlining, alloc_contig_range() and
memory failure handling.

Let's fix it by setting the new folio migratable after adding it to the
page cache, like hugetlbfs_fallocate() already does.

This has low urgency.

Link: https://patch.msgid.link/20261125-hugetlb_fixes_2-v1-4-db27fd2f71a8@kernel.org
Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Jinmeng Zhou <jinmengzhou22@gmail.com>
Cc: Hongfu Li <lihongfu@kylinos.cn>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Mel Gorman <mel@csn.ul.ie>
Cc: Dave McCracken <dave.mccracken@oracle.com>
Cc: Andy Whitcroft <apw@shadowen.org>
Cc: Adam Litke <agl@us.ibm.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: James Houghton <jthoughton@google.com>
Cc: Yang Shi <shy828301@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Gregory Price <gourry@gourry.net>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Wanpeng Li <liwanp@linux.vnet.ibm.com>
Cc: Andi Kleen <ak@linux.intel.com>
Cc: Kenneth W Chen <kenneth.w.chen@intel.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Joern Engel <joern@logfs.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.vnet.ibm.com>
Cc: KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Sasha Levin <sasha.levin@oracle.com>
Cc: Guillaume Morin <guillaume@morinfr.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Chris Mason <mason@kernel.org>
Cc: luojiajun <luojiajun3@huawei.com>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: Daehyeon Ko <4ncienth@gmail.com>
Cc: Ackerley Tng <ackerleytng@google.com>
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: <stable@vger.kernel.org>

 mm/memfd.c |    1 +
 1 file changed, 1 insertion(+)

--- a/mm/memfd.c~mm-memfd-mark-new-hugetlb-folios-migratable
+++ a/mm/memfd.c
@@ -152,6 +152,7 @@ struct folio *memfd_alloc_folio(struct f
 			}
 
 			hugetlb_set_folio_subpool(folio, subpool_inode(inode));
+			folio_set_hugetlb_migratable(folio);
 			folio_unlock(folio);
 			filemap_invalidate_unlock_shared(memfd->f_mapping);
 			mutex_unlock(&hugetlb_fault_mutex_table[hash]);
_

Patches currently in -mm which might be from david@kernel.org are

mm-mprotect-dont-skip-uffd-marker-install-when-racing-with-pte-table-reclaim.patch
mm-userfaultfd-prevent-poison-marker-loss.patch
mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch
mm-hugetlb-preserve-reservations-when-shrinking-on-highmem.patch
mm-hugetlb-account-temporary-folios-separately.patch
mm-hugetlb-account-temporary-folios-separately-fix.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation-fix.patch
mm-memfd-recheck-the-page-cache-before-allocating-a-hugetlb-folio.patch
mm-hugetlb-count-again-if-the-reserve-map-shrank.patch
mm-hugetlb-account-restored-reservations-before-freeing-folios.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush.patch
mm-userfaultfd-reject-dax-mappings.patch
mm-filemap-avoid-retrying-faults-on-uffd-wp-markers.patch
mm-hugetlb-free-surplus-folios-of-other-nodes-on-free.patch
hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
fs-proc-task_mmu-dont-clear-vm_softdirty-on-hugetlb-vmas.patch
rfc-mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch
a.patch

