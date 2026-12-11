Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028910;
	b=xPWoI1W4P1Ap09eiA0lEgvnQmIuC9BtUKX9xxFKQzF+IUGnU1xIZWdDSwWgfEEGOX0xK
	 bPgGqcenJbyIH29yWekEhqELMd3GHx1QvMV9kSPNcR1pgHzENojNeKZssiM/qlMagi99u
	 m5Q+LQK0rkdLebAJmwWxm1LLQAAG5pv/hzWxCzePKb1IcoawpTV560mo3xXXyVW0WBGY8
	 MOuwYWdgzNRcz2ErxKLkLKxlBvCephZbhv+313w5zD7oUzKJSaH+kk3Y5t1hu4rSaNGfg
	 /UQ1mISv32fokGWr89c/p2p5rInosdCho86nJ3D9jPgihsisBKV5RpnD1KkhoENry5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028910;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xGM5ab4YvWBtwBhjqD75ViWj0ilJZe6/e+L2NdSXfYc=;
	b=EU7hzm8wi7fEEKv7Ri+4UjgjA9LOeqveRNzRCvH3jweXgnTIfW8/nf/N39zQArPIxI3i
	 xGEjpJmm2HK3kTypLOi1TaboFTMw4HV4kyfzMz3/i9cgFwNA98e530BU0jM8StFlm0Aep
	 XRGyd7kjJqFCBMPpax8q50htaOhTjur9LjYbJ95PQwKhaGlJ21Un7pwAVNifq7wiurSzg
	 aYiitfSjDuKyzMR72caAJtroOqc3hWkiZvX4Z9vgsOisMvQGTy2wD9wJggkCfxWtpmpMd
	 kNluoCVihxtSedD75TK27Q8m+jzByLUa5V2kJx2xC/jqHI+CUiJ3HaPEW7zKD0qR9ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Fpagcin4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA7C606A325
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 22:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Fpagcin4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DED51F01562;
	Fri, 11 Dec 2026 22:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797028910;
	bh=xGM5ab4YvWBtwBhjqD75ViWj0ilJZe6/e+L2NdSXfYc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Fpagcin4M5c874dW8ltb92Sb+qpGNynVfcEFIdsHLaxUCpakg4WX0V/I0Vr1JvYZM
	 6BAtuYs+D0LSD6+5FrpeW3FN5w1KtrXtYOYfQv4CtNn35f8XThp4OoYRWQO7R6IEtg
	 lwTmJDw+p8NriObuNK1FVtqElTL2AFd2ksdGwQFo=
Date: Fri, 11 Dec 2026 14:41:49 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-8-songmuchun@bytedance.com>
References: <20261211094320.1731184-8-songmuchun@bytedance.com>
Subject: + maintainers-add-vmemmap-optimization-reviewers.patch added to mm-unstable branch
Message-Id: <20261211224150.3DED51F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: MAINTAINERS: add vmemmap optimization reviewers
has been added to the -mm mm-unstable branch.  Its filename is
     maintainers-add-vmemmap-optimization-reviewers.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/maintainers-add-vmemmap-optimization-reviewers.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: MAINTAINERS: add vmemmap optimization reviewers
Date: Fri, 11 Dec 2026 17:43:20 +0800

Lance Yang and Qi Zheng have consistently and actively reviewed a
substantial portion of the vmemmap optimization work and have agreed to
help review future changes.

Add them as reviewers to MEMORY MANAGEMENT - MEMORY MAP, and annotate
their entries to make the intended vmemmap optimization scope explicit.

Link: https://patch.msgid.link/20261211094320.1731184-8-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Lance Yang <lance.yang@linux.dev>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>

 MAINTAINERS |    2 ++
 1 file changed, 2 insertions(+)

--- a/MAINTAINERS~maintainers-add-vmemmap-optimization-reviewers
+++ a/MAINTAINERS
@@ -17616,6 +17616,8 @@ MEMORY MANAGEMENT - MEMORY MAP
 M:	Muchun Song <muchun.song@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	David Hildenbrand <david@kernel.org>
+R:	Lance Yang <lance.yang@linux.dev> (VMEMMAP OPTIMIZATION)
+R:	Qi Zheng <qi.zheng@linux.dev> (VMEMMAP OPTIMIZATION)
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message.patch
mm-hugetlb_vmemmap-fold-vmemmap_should_optimize-into-its-callers.patch
mm-hugetlb_vmemmap-drop-the-redundant-hstate-argument.patch
mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch
mm-hugetlb_vmemmap-drop-obsolete-restore-refcount-warning.patch
mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check.patch
mm-memory-failure-fix-races-when-handling-free-hugetlb-folios.patch
mm-move-max_folio_vmemmap_align-to-mmzoneh.patch
xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch
mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch
mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized.patch
mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch
mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch
mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch
mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch
powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch
powerpc-mm-reuse-generic-hvo-vmemmap-population.patch
mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch
mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch
mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch
mm-vmemmap-optimization-move-folio-vmemmap-remapping-helpers.patch
mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch
mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch
maintainers-add-vmemmap-optimization-reviewers.patch

