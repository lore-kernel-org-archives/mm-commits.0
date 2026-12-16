Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381582;
	b=JCnWVP3riNvyFjAlMbv4MxHcG03wehHzdlJpVnqWE64+IEKmkx/dSJxPQZzjvFsfh57D
	 pyaY/R2s5psfBDHgUg4bXhhNKoNGBkVO1jz6AZjN1n3bMHwy2DT3LoIplPRWI3q8c8PnA
	 bvKuJXDhOVDY3yKHDEKV+JkJZ3w3QQhFpuYpQ2HN5QpozHBcgxQZzp9/vjoTdZ7ulF1gx
	 zNoKufEAUg/pB7P970lOrnOSmwarUqxrt/EJRneNS8aWTKU+b+BUe2v/FMWzAkNdF/0Jn
	 hoeFtIobqWz/leZ+15lN3QHZLtn9rmEB4yJQVc/6gUQMgXJQB3+eUaMtP4A2020vOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381582;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=DpBSbwYO+cdKpLrKIKAL/9tq0cjP/WSKavedtR/996I=;
	b=bbdQEZSaCYrN1rvRXEbrTo+b+9q7Mi6NxLJvI1NIIdca7x9DjqJAB2zVPa4NEJJe/l1Z
	 8owpsmKKPa27mWmMSUyG1zVU1qSeobZ5Z5rOvvZm+8H+8glX7GfPNSuV21RqoN29KqxsK
	 kgFghcT/+ZmaOOl/iAilXhx+5o86KGozqkhH3P9qEM11JLJDu0CzNrqEKhTV6t5Fcp3ip
	 kCKMcePgNC2yTI4KrQUjlG+VSoMAwyVZeKPjYApdlLetE6joWtoW2KswoaELRqxwUscx0
	 V7GW7LjRp2A6Q+NLsE0j+yKtmj0zTzsjpXwlmvOPh3eQS9I8FH3PudWVTtywA5i73LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1u2JUKBr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15557606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1u2JUKBr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2CBF1F00936;
	Wed, 16 Dec 2026 00:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381581;
	bh=DpBSbwYO+cdKpLrKIKAL/9tq0cjP/WSKavedtR/996I=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1u2JUKBrW18cGLkSPYsSaqDx3uNb9/fE4j83csd8aMyN1FU6obh39iPSpYNwHa8a3
	 9NdQSkZAaBaqtI7tbcHNGVo/U7yX8pNnfPstjxOW6o5FZ+7ip46hS2XsgzDh4Ue0SD
	 c63Tgb46CohA/o3A5X94wl5IVogB0n9Rsrtdp25Q=
Date: Tue, 15 Dec 2026 16:39:41 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205032627.4745-5-songmuchun@bytedance.com>
References: <20261205032627.4745-5-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch removed from -mm tree
Message-Id: <20261216003941.D2CBF1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/sparse-vmemmap: support PMD mappings spanning sections
has been removed from the -mm tree.  Its filename was
     mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/sparse-vmemmap: support PMD mappings spanning sections
Date: Sat, 05 Dec 2026 11:26:24 +0800

Some architectures can use a PMD-sized vmemmap mapping that covers the
vmemmap space for more than one sparsemem section.  When such a mapping
is created for one section, a later HVO-capable section covered by the
same PMD can find the PMD mapping already populated.

That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
for this section.  So mark the section as not HVO-enabled.

An existing PMD mapping can be reused only if it came from ordinary
vmemmap population for a neighboring section in the same PMD-sized
vmemmap range.  If the naturally aligned HVO-capable compound page spans
that whole range, the mapping must have been left behind by an earlier
removal path, so warn and fail instead.

Link: https://patch.msgid.link/20261205032627.4745-5-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Pavithra <pavrampu@linux.ibm.com>

 mm/sparse-vmemmap.c |   19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

--- a/mm/sparse-vmemmap.c~mm-sparse-vmemmap-support-pmd-mappings-spanning-sections
+++ a/mm/sparse-vmemmap.c
@@ -465,7 +465,7 @@ int __meminit vmemmap_populate_hugepages
 
 	for (addr = start; addr < end; addr = next) {
 		unsigned long pfn = page_to_pfn((struct page *)addr);
-		const struct mem_section *ms = __pfn_to_section(pfn);
+		struct mem_section *ms = __pfn_to_section(pfn);
 
 		pgd = pgd_offset_k(addr);
 		p4d = vmemmap_pgd_populate(pgd, addr, node);
@@ -498,8 +498,23 @@ int __meminit vmemmap_populate_hugepages
 				return -ENOMEM;
 			}
 		} else if (vmemmap_check_pmd(pmd, node, addr, next)) {
-			if (WARN_ON_ONCE(section_vmemmap_optimizable(ms)))
+			unsigned long nr_pages = 1UL << section_compound_order(ms);
+
+			/*
+			 * A naturally aligned HVO compound page covering a full
+			 * PMD-sized vmemmap range cannot share that range with
+			 * a neighboring section. An existing PMD mapping is
+			 * therefore unexpected.
+			 */
+			if (WARN_ON_ONCE(nr_pages >= PMD_SIZE / sizeof(struct page)))
 				return -EOPNOTSUPP;
+
+			/*
+			 * A PMD mapping from a neighboring section may also cover
+			 * this section. Reuse its ordinary vmemmap backing and
+			 * disable HVO.
+			 */
+			section_set_compound_order(ms, 0);
 			continue;
 		}
 		if (vmemmap_populate_basepages(addr, next, node, altmap))
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

