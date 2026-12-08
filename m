Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754035;
	b=JWEXSvXgslA4WR4RCvkhlgL7bf6NBUE6qNYACurU96v9l3t6UnUdFYTFD/fZgw6aOjNu
	 6Lf+O+pc6gqRAYD5kssxzZgfdIhWRQZODH8RnHz0L3RVJpfpdIL+i4Cxrdm7kkKb8Zfvo
	 z7jJpDEcPkhdaFLi8Mg80RpzNij06kbz/QYUkD4RheBNrHuR43wt3aMt5NxCI/aW8Q6ww
	 nSpiWbnxotSNQ2lAoV2UfGHXMwczv97xt31tYUOFTe8bJmk01xOPKsULSS3n9wEn2hUR/
	 sZvXCYRKvsdYDuJNtzv4SoF7mRDukJQJBbK0tOXwp+zpOJaku0Tx/gN7xKKz29wy1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754035;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TktfFziDurEA/p2Fh7mF1rmvtaWkI1uu1V72t6HlSzA=;
	b=rj3u6NOEJwO2T+M60iGcUkYyP7lkNZsYxKlR7IYXsMDxLkNpFFsQwrSVkfNdJrc8wSwC
	 vZtfDiLL1tSxL2cXydmymnbJFW8PKr1lUUDe9qsQgvbw7g9mTjTXznPMrnPRloZ5zT2OW
	 9KzqZKk9AM8nEwcdikIwtIymZJZQPK69razsqnRFdSTLRDEQy/WjOfU0pnuLo4pV/TNba
	 7k/CjiTg65fviminZUK0VMgWIgBZ4g+suHFEiI4+DMihT5hN/tbgl0GoWSFEf8beDWZcv
	 xXaYZcJPCOBVbeNWVvGhKWKQ3mtMpwWTtfS6BjqVZn3yFeLVpqJK0u7bNOW3lfdLuQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NseBo2+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E82606A32F
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NseBo2+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8DB1F0092B;
	Tue,  8 Dec 2026 18:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754035;
	bh=TktfFziDurEA/p2Fh7mF1rmvtaWkI1uu1V72t6HlSzA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NseBo2+3WU0ptQqsiTP4qTHqWBJbYMf9X2jhJDkxAQYdtMnsj51oFPBfK+MY1AMCm
	 ZHO2do/z8o6Cm4+qQq/m7XPZJblN+UyVrd+c6zKSckgNQamTuXRhP6pGC2534O3HGK
	 izirzTWPhWeQo407IylOvX9xyueDOpcdJ3LINvq0=
Date: Tue, 08 Dec 2026 10:20:35 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch removed from -mm tree
Message-Id: <20261208182035.8C8DB1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
Date: Thu, 03 Dec 2026 12:37:34 +0100

With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
huge pages. If it ends up not reserving anything, it sets
hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
the hugetlb CMA area exists.

However, if the architecture does not support hugetlb CMA,
hugetlb_cma_reserve() only warns and returns, but leaves
hugetlb_cma_size as set by the command line.

Consequently, we skip the boot-time allocation of gigantic huge pages,
which matters on architectures where gigantic huge pages are allocated at
boot, like powerpc with the hash MMU in an LPAR, where the firmware
provides 16G pages. Further, we disable demotion of small huge pages and
don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
at all.

This only affects architectures with gigantic huge pages but without
hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
an LPAR.

The fix is trivial, so let's just reset hugetlb_cma_size like we do on
the other paths that don't reserve anything.

This has low urgency, as it requires passing hugetlb_cma= on one of these
architectures. No need to CC stable.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org
Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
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

 mm/hugetlb_cma.c |    1 +
 1 file changed, 1 insertion(+)

--- a/mm/hugetlb_cma.c~mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it
+++ a/mm/hugetlb_cma.c
@@ -249,6 +249,7 @@ void __init hugetlb_cma_reserve(void)
 	order = arch_hugetlb_cma_order();
 	if (!order) {
 		pr_warn("hugetlb_cma: the option isn't supported by current arch\n");
+		hugetlb_cma_size = 0;
 		return;
 	}
 
_

Patches currently in -mm which might be from david@kernel.org are

mm-mprotect-dont-skip-uffd-marker-install-when-racing-with-pte-table-reclaim.patch
mm-userfaultfd-prevent-poison-marker-loss.patch
mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch
mm-hugetlb-preserve-reservations-when-shrinking-on-highmem.patch
mm-hugetlb-account-temporary-folios-separately.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch
mm-memfd-recheck-the-page-cache-before-allocating-a-hugetlb-folio.patch
mm-hugetlb-count-again-if-the-reserve-map-shrank.patch
mm-hugetlb-account-restored-reservations-before-freeing-folios.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush.patch
mm-userfaultfd-reject-dax-mappings.patch
mm-filemap-avoid-retrying-faults-on-uffd-wp-markers.patch
fs-proc-task_mmu-dont-clear-vm_softdirty-on-hugetlb-vmas.patch
hugetlbfs-fix-integer-overflow-when-punching-holes.patch
hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch
hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit.patch
hugetlbfs-dont-skip-private-vmas-when-unmapping-on-truncation.patch
mm-hugetlb-serialize-private-faults-with-truncation.patch
mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch
hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch
mm-rmap-dont-fail-unmapping-hugetlb-folios-from-private-vmas.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

