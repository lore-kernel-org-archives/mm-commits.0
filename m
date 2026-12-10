Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942337;
	b=bxSEieY/U5PNJgZxk1V2ha9FXPNBNVfNw3fRPGlkryDpm3tLknRc4DsOu7vn+mlUugxr
	 taVlkYDaYA4VhDtPrOkZokSkA7Dr18Jxkb6CPWgcoxyxJEzX+ZTK5bh9+rQlXKHiJ25IV
	 9A/j2tR3pp94uDc/2ggFkFpnre5Lu1vrYTbnO/ymxGDi1xP7sHsbed66acVKsFxWrgD9f
	 JEARKiuJ6AYDBH88KmQX/LcQw6YQmNNBfEtN6uwdcJ6GkEZbDCbBuGTVp6RCsZBF45oms
	 3IlcRr7j2/tsFmMiPDNqnWP7BVWtf9ub6qPsxm1bKGt/PaxGir9EdSpggrzlgbwyg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942337;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=oGgmu0LOWJwX7tvHAIsuDOLmL1YKI/JSvFx9QkEosuU=;
	b=C2kBLV0KxxIjWS8/C9gogME+lzxXjuT6ccV5j9WReqggtGMJMVx1iFPrUQXcWktC7DYR
	 TayajEfQE4QgLiYTn6xti1p/mvtr/B0FIFAVJreOEdY7BD+7FL1CLSTqVzxSpVm5vKyVH
	 MuJRvah+bxmgXBwsbhCcMXqJy78KIrBo7JMAOIVM/det8LTbs438RQonILe60duDEWh7r
	 BRwp7cfbi0D8wFLdCtVNpY4uMxxppc5zWXQpg4GpDBAtLmYrXYjYrxWAbDizN6kbQPUJ6
	 NDcnfqnoKHvl95yQ2WpfNB28V7pYj/m6D8Kh5eNkZZj4WMMamsvTG6onsTb2Dhe3wWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oIM7y8HH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DD4606A31A;
	Thu, 10 Dec 2026 22:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oIM7y8HH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70EE01F0092B;
	Thu, 10 Dec 2026 22:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942337;
	bh=oGgmu0LOWJwX7tvHAIsuDOLmL1YKI/JSvFx9QkEosuU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=oIM7y8HH1MnUjcE8z/LPb1I4spjPZUA+21erYy8tfqFgE99eTyLQ9hXehK3leSZid
	 68kYIbePCKFaHkid8ZzNcL9cWL8tgDn7GlCwzEGxctByfs8pb1R9fT3INQIcNEVLxW
	 lepSu1aGZsBU5RNNLOAVWSHLQmML9fNO5NIm8fyw=
Date: Thu, 10 Dec 2026 14:38:57 -0800
To: mm-commits@vger.kernel.org,vivek.kasireddy@intel.com,
	stable@vger.kernel.org,osalvador@suse.de,muchun.song@linux.dev,
	kraxel@redhat.com,jgg@ziepe.ca,gourry@gourry.net,david@kernel.org,
	airlied@redhat.com,ackerleytng@google.com,4ncienth@gmail.com,
	lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261112-for-alloc_hugetlb-1109-v3-1-7a144510a373@kylinos.cn>
References: <20261112-for-alloc_hugetlb-1109-v3-1-7a144510a373@kylinos.cn>
Subject: [merged mm-stable] mm-hugetlb-charge-hugetlb-cgroup-and-memcg-in-alloc_hugetlb_folio_reserve.patch removed from -mm tree
Message-Id: <20261210223857.70EE01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: charge hugetlb cgroup and memcg in alloc_hugetlb_folio_reserve()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-charge-hugetlb-cgroup-and-memcg-in-alloc_hugetlb_folio_reserve.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: mm/hugetlb: charge hugetlb cgroup and memcg in alloc_hugetlb_folio_reserve()
Date: Thu, 12 Nov 2026 10:15:33 +0800

alloc_hugetlb_folio_reserve() hands out a folio from the hugetlb pool and
consumes a global reservation, but unlike the fault path it never charged
the folio to the hugetlb cgroup or to the memcg.  Folios allocated for
memfd_pin_folios() through memfd_alloc_folio() were therefore silently
bypassing the accounting: they are never charged to the hugetlb cgroup
usage counter (hugetlb.<size>.current or hugetlb.<size>.usage_in_bytes),
so the limits (hugetlb.<size>.max or hugetlb.<size>.limit_in_bytes) are
bypassed.  In cgroup v2, with memory_hugetlb_accounting enabled, these
folios are also not accounted in memory.current and are not bounded by
memory.max.

Charge the folios to both the hugetlb cgroup and the memcg, just like
hugetlb_alloc_folio() does.

Test with a process that creates a hugetlb memfd and pins pages through
UDMABUF_CREATE. The counters were read while the folio was still pinned:

Before this patch:
$ echo $$ > /sys/fs/cgroup/test/cgroup.procs
$ ./memfd-alloc-folio 1 &
$ cat /sys/fs/cgroup/test/hugetlb.2MB.current
0
$ cat /sys/fs/cgroup/test/memory.current
1351680
$

After this patch:
$ echo $$ > /sys/fs/cgroup/test/cgroup.procs
$ ./memfd-alloc-folio 1 &
$ cat /sys/fs/cgroup/test/hugetlb.2MB.current
2097152
$ cat /sys/fs/cgroup/test/memory.current
3313664
$

memfd_pin_folios() can now fail because the memcg charge fails. Two
tasks allocating concurrently against the same memory.max may see a
spurious failure. That failure frees the folio, returns the global
reservation, and undoes the hugetlb cgroup charge, so no accounting is
left behind.

Link: https://patch.msgid.link/20261112-for-alloc_hugetlb-1109-v3-1-7a144510a373@kylinos.cn
Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Ackerley Tng <ackerleytng@google.com>
Cc: Daehyeon Ko <4ncienth@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   33 ++++++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-charge-hugetlb-cgroup-and-memcg-in-alloc_hugetlb_folio_reserve
+++ a/mm/hugetlb.c
@@ -2230,12 +2230,19 @@ struct folio *alloc_buddy_hugetlb_folio(
 struct folio *alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
 		nodemask_t *nmask, gfp_t gfp_mask)
 {
+	struct hugetlb_cgroup *h_cg = NULL;
+	size_t nr_pages = pages_per_huge_page(h);
 	struct folio *folio;
+	int idx = hstate_index(h);
+	int ret;
+
+	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, &h_cg))
+		return NULL;
 
 	spin_lock_irq(&hugetlb_lock);
 	if (!h->resv_huge_pages) {
 		spin_unlock_irq(&hugetlb_lock);
-		return NULL;
+		goto err_uncharge_hugetlb_cgroup;
 	}
 
 	folio = dequeue_hugetlb_folio_nodemask(h, gfp_mask, preferred_nid,
@@ -2243,11 +2250,31 @@ struct folio *alloc_hugetlb_folio_reserv
 	if (folio) {
 		folio_set_hugetlb_restore_reserve(folio);
 		h->resv_huge_pages--;
-	}
+		hugetlb_cgroup_commit_charge(idx, nr_pages, h_cg, folio);
 
+		spin_unlock_irq(&hugetlb_lock);
+
+		ret = mem_cgroup_charge_hugetlb(folio, current->mm,
+						gfp_mask | __GFP_RETRY_MAYFAIL);
+		if (ret == -ENOMEM) {
+			folio_put(folio);
+			/*
+			 * Skip uncharging hugetlb_cgroup since the charges
+			 * were committed to the folio and freeing the folio
+			 * would have cleared those up.
+			 */
+			return NULL;
+		}
+
+		mod_hugetlb_memcg_state(folio, nr_pages);
+
+		return folio;
+	}
 	spin_unlock_irq(&hugetlb_lock);
 
-	return folio;
+err_uncharge_hugetlb_cgroup:
+	hugetlb_cgroup_uncharge_cgroup(idx, nr_pages, h_cg);
+	return NULL;
 }
 
 /* folio migration callback function */
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

