Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108098;
	b=Xja8GuYYA1jzTErjjTqRySpvvuBxH/4Abl6qdS9Xid3GflQ3HZ2owayRp/wwfvmZPcV0
	 sGBcuJQ9RttQve4CbCklCVTWIg6uZMXQol1g/l4TzPcP7wIc9ipgKrJj7Morh3op5GkyL
	 LvXh1zHnMB+QscXIM3ntv96W/TPbEtChUajNSu7i0vsWNacFFR0EE38LTU45NWI66HXWY
	 n1Rj1fGdYRMvtafW2WzI0jttDuw5/jLz+t2nxVNEnv5kgzaP8OiNxF5iQkj/olqLQuuMp
	 zuGXrGt27NK3OpUayunXX9yreodHTa4mB02egqTVHfrH+fggkZvVGrOZMNtcXf/Snkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108098;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=GCt1u2+U82wmRJZl6sk8ot3Bx4uzpDksNQGb8LfPRbQ=;
	b=TLzJaWcY1Tx+xGBUjZMEhoiWYI/4D7p853PUKh/tiKG8l08g/1hmXCPz1R4jKAVfsm5r
	 H02f/YWJqfGdCIONA0cShVzA21sQjZvFsb+w3O3QhSZGLAIN5KVwa8K7SFWxtjP13q7no
	 NgDoAI+RUT3oBVkOskT5RKQ89fILPF1HnnzkbqXQPGvxWco8I85wQLsa0drISuMR+lnDa
	 qXsNJ8Z2hMMdmunNF+bI+0vByK1BSphwpB17tXH6skKtF1DN/b10suwFth3o7GXLcM/sr
	 ClK9Gq9vuXmIJ4uC0pFpqpe8v/mT4Ff5UIssWLPF637/descM1TDstab9vRaWg4aaaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yMgMKIEX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C97606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 20:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yMgMKIEX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4271F01562;
	Sat, 12 Dec 2026 20:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797108097;
	bh=GCt1u2+U82wmRJZl6sk8ot3Bx4uzpDksNQGb8LfPRbQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yMgMKIEXtJtmvzv2gvUuJj9w/e/XTjnCcOY15eM3Abc78vZIgZp3PdJR3JeXiSJ/k
	 k/H+vsol/o6JUhRn7VRhhjiQdSLg3un7VfcqKEyEct0aQjv1RvZ0C0sG8929c6ttui
	 c0znCRTNRQrAKN1+3gfWATNitm/NuQy4nPGnp/i4=
Date: Sat, 12 Dec 2026 12:41:36 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205050238.35554-1-songmuchun@bytedance.com>
References: <20261205050238.35554-1-songmuchun@bytedance.com>
Subject: [folded-merged] powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch removed from -mm tree
Message-Id: <20261212204137.7F4271F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix
has been removed from the -mm tree.  Its filename was
     powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch

This patch was dropped because it was folded into powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix
Date: Sat,  5 Dec 2026 13:02:38 +0800

Removing the PowerPC radix override makes vmemmap_set_pmd() use
virt_to_phys().  With CONFIG_DEBUG_VIRTUAL, that checks pfn_valid() before
sparsemem has necessarily published the backing section's memmap and can
emit repeated warnings during early population.

Use __pa(), matching vmemmap_pte_populate() and the removed override.

Link: https://patch.msgid.link/20261205050238.35554-1-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Pavithra <pavrampu@linux.ibm.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Chris Down <chris@chrisdown.name>

 mm/sparse-vmemmap.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/sparse-vmemmap.c~powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix
+++ a/mm/sparse-vmemmap.c
@@ -440,7 +440,7 @@ int __meminit vmemmap_populate_basepages
 void __weak __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
 				      unsigned long addr, unsigned long next)
 {
-	WARN_ON_ONCE(!pmd_set_huge(pmd, virt_to_phys(p), PAGE_KERNEL));
+	WARN_ON_ONCE(!pmd_set_huge(pmd, __pa(p), PAGE_KERNEL));
 }
 
 int __weak __meminit vmemmap_check_pmd(pmd_t *pmd, int node,
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch
mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch
mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch
mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch
powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch
powerpc-mm-reuse-generic-hvo-vmemmap-population.patch
mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch
mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch
mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch
mm-vmemmap-optimization-move-folio-vmemmap-remapping-helpers.patch
mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch
mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch
maintainers-add-vmemmap-optimization-reviewers.patch

