Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065512;
	b=mVi3yNp1sIaZvGEMvxuKzgVqO5rKj5gurDWXdvfdouaectZKUQra8altY/KgsWofcX6g
	 Xd4iYL+AttWxHufbvtYrpZjdq9/pqCVz30HyMRe96DC/gSPbg6fLd+XqGbK8Wuv+tLRH9
	 bERVsarEAs1V1QXKSTzH35HF+uP+9G/3siWxCbokeqR/DVJbK9Jq3APjhRrq+HebW1QwH
	 gHIHEYp8Vo9Lb64kxKp7wxl2addBSYaOl+vHvzpCnJ0iOUFLSPxGj9YTgqotigbbF4UX4
	 XFYqsFn+bPuFcrecPfGwwU8DWWQ+lmjGlc3dEqbmveiiiMnodJk89q/AF3tEVuOHp9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065512;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=UHZuQfs5EngN50uA5wbpeLSE95VzTNx/haI8qnjoGgU=;
	b=uKyCyKid8IZ/pJzkfM4TZgdCrJvcIN+IGMWS5JcAeVCSrVmjYPEjHPNHqkb7UBF4hGbQ
	 r/HQkCwTexQtOynosv4P+0F/ZZgbZtUvj4FE/JL0zjkwSE8QtcNejFTVr7P8Jm2exMPqv
	 q/9+twjatbdkMIav2ka3yU/tCzLcjM2L5J0EKj6Tguh7GdL8hXPB9fgNu9B110r6jCem/
	 kTaZScNFuMtNGaCJ6OSOoH4L3IpwA72EKH0v2brUXXuw75m+aTOxaH/EeruIxaaRH37QN
	 J7TnLZfHUtT72HvUC0LSq8h6/Nql7MrHdLumxlyHkM0Lc0ZWzcJEH7wsMwoaBMlRdnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Z1Nqgrmu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2994A606A329
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Z1Nqgrmu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92901F00936;
	Sat, 12 Dec 2026 08:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065511;
	bh=UHZuQfs5EngN50uA5wbpeLSE95VzTNx/haI8qnjoGgU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Z1Nqgrmugn4vbuEP7VSKzUZ4HrENtPNy7ljK0i0YCrYggoCHZN/9T4UblugMKivhi
	 MWx/q5+NcA5TS8c6fHTXV8kR2LPltDRX3k3K7cwvAFojClclJvipD8yjsaUbyYCG6x
	 HuRj9Nmqj8ByP8pXVQqx7NqSORnbT04Qth4JDQ/0=
Date: Sat, 12 Dec 2026 00:51:51 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-2-sj@kernel.org>
References: <20261129191416.92575-2-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-vaddr-advance-migration-attempt-in-folio-level-for-filter-out.patch removed from -mm tree
Message-Id: <20261212085151.A92901F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/vaddr: advance migration attempt in folio level for filter out
has been removed from the -mm tree.  Its filename was
     mm-damon-vaddr-advance-migration-attempt-in-folio-level-for-filter-out.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/vaddr: advance migration attempt in folio level for filter out
Date: Sun, 29 Nov 2026 11:14:09 -0800

Patch series "mm/damon: various improvements/cleanups for code, tests and
comments".

Refactor code, optimize code speed, add missing feature supports, and
update comments on various areas of DAMON.

Optimize the efficiency of vaddr damos_migrate action under filter
failures with patch 1.  Use damos->last_applied on damos_migrate action
in vaddr and support sz_filter_passed for damos_migrate action in vaddr,
respectively with patch 2 and 3.  Drop a redundant and racy quota goal
target value validation in sysfs, in favor of that in the core layer,
with patch 4.  Drop unused variables and imports from selftests with
patch 5 and 6.  Update source file intro comments to call DAMON just
DAMON, via patch 7.

Issues for patches 1 and 3 were found by Sashiko.  Those are
mild inefficiency and unsupported features, though.  Hence not Cc-ing
stable.


This patch (of 7):

damos_va_migrate_pmd_entry() finds folios to migrate under the given
pmd, using a loop for the pmd address range.  The loop advances in page
size if a given folio is excluded by DAMOS ops filters.  DAMOS ops
filters work in folio granularity.  Hence it is more efficient and makes
sense to advance in the folio size.

Advance the loop in folio size for the ops filter out decision.  For
that, do the folio size based loop advancement offset update before
applying DAMOS ops filters.

Link: https://lore.kernel.org/20261129191416.92575-1-sj@kernel.org
Link: https://patch.msgid.link/20261129191416.92575-2-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-67c34df7-6dfb-4e18-9ce0-0d26915e5785
Reviewed-by: Enze Li <lienze@kylinos.cn>

 mm/damon/vaddr.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/damon/vaddr.c~mm-damon-vaddr-advance-migration-attempt-in-folio-level-for-filter-out
+++ a/mm/damon/vaddr.c
@@ -883,12 +883,12 @@ huge_out:
 		folio = vm_normal_folio(walk->vma, addr, ptent);
 		if (!folio)
 			continue;
+		page_idx = folio_page_idx(folio, pte_page(ptent));
+		nr = folio_nr_pages(folio) - page_idx;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
-		page_idx = folio_page_idx(folio, pte_page(ptent));
-		nr = folio_nr_pages(folio) - page_idx;
 	}
 	pte_unmap_unlock(start_pte, ptl);
 	return 0;
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

