Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942417;
	b=lP4oq4MNoeJeyWjyCFkjXMfm3jhRTm+WeLCmDD57hyBxeUesunX4kAAoidFtQ8iQCF7Q
	 8c1X0QAbT42hhnqk3zY+jh42Tr7fFEEyVLVGtmSNQ4LWjvP1jct+VUUs4qosjl/AvVdM9
	 yLnbxADgFQzSdWUo9P/DzaFpmntgSXDe/KPZ2jwYSXnGlhz8uSFF6G4Ch+VTGVb9vgR/f
	 H8pT9k2fKYHQUYkYXpnJTswoEUoNjuM1Uer8j8C7f7vEquUpcNZqX3KQdxetrlZGm4mzZ
	 BCOhyjz2SjvOl57kf/NlvTrtX5rl/WTkJ9bqIIYCSLx5RuHNtx2QGRROyekLixITbTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942417;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WPYMCbBB5CNl+w6TKgk1unQ4CBE/b8quftF9aZKkVvA=;
	b=vPkijuAY7AFm68DwPclVzF9UJbb2zmo0rXcM/yG5AJnRENbSYGhp+IxDI1mlZSnwaUEd
	 dl3/KDB+bpUnWjzxaGqzKF7knv80XM55fuAKPfQwzHQWdqBXT+yIWMxFs//OOlNAvwreZ
	 p6m24vkzD/GKHB/Hl3HpHhpjzUNUmUIUGI9nahAqgY0XQOEE1nVw+XRtBZdH1CPqnd/mp
	 0zQL+IVVlacTFAyW/y1sEm/cDD/69VP6yn4opem3z1OzO6l8GoGtYHkNm/yse4stD20Sk
	 Hm7DAW4VUXweNPq5apmDB8qFBFtcExAleXxixd7sq+R4WtneLWbz/9RVfNIdDqpOrQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DrG+ShhW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E066606A327;
	Thu, 10 Dec 2026 22:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DrG+ShhW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB03F1F0092B;
	Thu, 10 Dec 2026 22:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942417;
	bh=WPYMCbBB5CNl+w6TKgk1unQ4CBE/b8quftF9aZKkVvA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DrG+ShhWfYkc6eyvrnPuN6/t5UAbXP2IjcaSahG3v/A6P/P6KkuZk+XzBDRiu8Tgc
	 7hN+t0TbGAuuvkXH5LESaZlQXIB0U0UJzq5pktKxv5iRZk68dBUvtqrGXorLEPFGpm
	 AfSKnoKJWKAnLH7S5JvhrmjaVDC/avDvsxatjI9g=
Date: Thu, 10 Dec 2026 14:40:16 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,qi.zheng@linux.dev,kasong@tencent.com,
	david@fromorbit.com,chris@chrisdown.name,azpijr@gmail.com,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261122031143.3639941-1-songmuchun@bytedance.com>
References: <20261122031143.3639941-1-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-list_lru-fix-potential-infinite-loop-on-xa-node-allocation-failure.patch removed from -mm tree
Message-Id: <20261210224016.DB03F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/list_lru: fix potential infinite loop on xa node allocation failure
has been removed from the -mm tree.  Its filename was
     mm-list_lru-fix-potential-infinite-loop-on-xa-node-allocation-failure.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/list_lru: fix potential infinite loop on xa node allocation failure
Date: Sun, 22 Nov 2026 11:11:43 +0800

__memcg_list_lru_alloc() populates missing list_lru_memcg entries
top-down, from the farthest unpopulated ancestor down to @memcg.  When
storing the entry for an ancestor (pos != memcg) needs a new xa_node,
xas_store() sets XA_ERROR(-ENOMEM) and leaves @pos unpopulated.

If the following xas_nomem() also fails to allocate, the inner loop exits
with the error still set, but the outer loop ignores it and reruns on the
same unpopulated ancestor: xas_set() then resets the state to XAS_RESTART
and retries the store.

A one-off failure is recovered on that retry, but as long as the
allocation keeps failing, e.g.  under sustained memory pressure, the loop
makes no progress and, with no schedule point, becomes an RCU stall / hard
lockup when the caller holds mapping->i_pages.xa_lock with IRQs disabled.

Stop the outer walk when xas_error() is set so the existing cleanup frees
@mlru and the error is propagated to the caller.

Link: https://patch.msgid.link/20261122031143.3639941-1-songmuchun@bytedance.com
Fixes: 28e98022b31e ("mm/list_lru: simplify reparenting and initial allocation")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-21c1dba9-8d6f-4368-b38b-9a57cacb056f
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
  Link: https://lore.kernel.org/awPVQ3aJxojMSEhb@chrisdown.name
Cc: Dave Chinner <david@fromorbit.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/list_lru.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/list_lru.c~mm-list_lru-fix-potential-infinite-loop-on-xa-node-allocation-failure
+++ a/mm/list_lru.c
@@ -626,7 +626,7 @@ static int __memcg_list_lru_alloc(struct
 			}
 			xas_unlock_irqrestore(&xas, flags);
 		} while (xas_nomem(&xas, gfp));
-	} while (pos != memcg && !css_is_dying(&pos->css));
+	} while (pos != memcg && !css_is_dying(&pos->css) && !xas_error(&xas));
 
 	if (unlikely(mlru))
 		kfree(mlru);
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

