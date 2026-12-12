Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065630;
	b=nH6E8DAK0SbK/EwI6tEWocc46PricCS3x4KZDJybd3ye2uXCrZERD2pM+wK5Feski800
	 cHOu5jSv4orhqiXeoLjZYbM3H2SfLs/LN3t3FedUVAiuHdSEm3gncXBMK29Eb7T8CdzSx
	 INljnpNMoFzDW2CviKPteJzc5ezNFRaWW6ZhOmX8oYsio6VoAOlg7P6BjYX3isEdpvQ+Q
	 3/sB8YW1mPTJwblhD3cKDq4oEanfSax3lGe1FpHDo3QbIcOrj9QNuJvkF+OfREXso4CfC
	 ETwTbsD+EAlpPVr4/a8PHGrL+kKpTvZFM489hm0M4JjgsNp6SQ2OLyPBg7p2oPGgFvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065630;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uC1VPO5EH3hxw3umrtz5MO4ujdxSv+8ydOpsoxbLSwY=;
	b=QIuiykm7C4frdUnIiN0v8JRWIFLP0BPPkBu2YWkhpD7IblfUJX+xq1rRSdtbQan8FV4A
	 F88AKc8iS4eyB1lpqlyMXUrD2l5sarInw6nOZtDCpVuyvFLI3Qt3mwBFBlZqpvWsoml47
	 ehGn7fPCfm3RyswMByDn8bYDO85CcEhlDeksUCgLtXgEP1Cv9E1Knfg4FcDxOeC2O9Sse
	 zGWd3s/yYFfSjw66bXTL3zG3tq4rl83IkMoANS+Ze5HUS4dDW3BrcI9HqdO9DQs0+aX5+
	 0LOHtnGT8ETnpGSIEKSOBV4JE8Vnnf80xG9Uk0g7gJArbNfDSIVSpKzdQzw3qgXCt7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=M6XX3q6D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B95E606A336
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=M6XX3q6D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE72B1F01562;
	Sat, 12 Dec 2026 08:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065629;
	bh=uC1VPO5EH3hxw3umrtz5MO4ujdxSv+8ydOpsoxbLSwY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=M6XX3q6DWDp/MwfaDSjTH0qnHtjSiMxKcTjojFd3riYC0eMOZTO5+vEEjiiLVwx2j
	 TQntjeYlk03U9ugLMBvJLEpiN3N9sMzmmua4Hj9KNJKo4aiVea0rBFEHsShHZVssBc
	 SFFMYr1PAsaqkwhP1rOD9vACANA9wrOmsJnSc+kw=
Date: Sat, 12 Dec 2026 00:53:49 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sstabellini@kernel.org,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,
	oleksandr_tyshchenko@epam.com,mhocko@suse.com,liam@infradead.org,
	lance.yang@linux.dev,jgross@suse.com,david@kernel.org,azpijr@gmail.com,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208034431.2106799-3-songmuchun@bytedance.com>
References: <20261208034431.2106799-3-songmuchun@bytedance.com>
Subject: [merged mm-stable] xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch removed from -mm tree
Message-Id: <20261212085349.AE72B1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: xen/grant-table: reject compound pages in xen_page_foreign
has been removed from the -mm tree.  Its filename was
     xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: xen/grant-table: reject compound pages in xen_page_foreign
Date: Tue, 08 Dec 2026 11:44:29 +0800

PG_foreign is only meaningful for non-compound pages, but its test
accessor reads the aliased owner bit without enforcing that constraint.

Make xen_page_foreign() reject compound pages before interpreting
page->private as grant metadata. Genuine grant-mapped foreign pages are
base pages, so this preserves valid uses and allows PG_owner_priv_1 to be
reused safely for compound-page state.

Link: https://patch.msgid.link/20261208034431.2106799-3-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Juergen Gross <jgross@suse.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>

 include/xen/grant_table.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/xen/grant_table.h~xen-grant-table-reject-compound-pages-in-xen_page_foreign
+++ a/include/xen/grant_table.h
@@ -294,7 +294,7 @@ struct xen_page_foreign {
 
 static inline struct xen_page_foreign *xen_page_foreign(struct page *page)
 {
-	if (!PageForeign(page))
+	if (PageCompound(page) || !PageForeign(page))
 		return NULL;
 #if BITS_PER_LONG < 64
 	return (struct xen_page_foreign *)page->private;
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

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

