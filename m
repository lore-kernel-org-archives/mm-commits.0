Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065575;
	b=AXlL0tzYGmIFK77gfxTI+J1izfwNKuDQISVW6RpF3vsggVa2lDMK/v0sXzbM90A5XLPJ
	 p3tV+zyElUytBA142fbR+Tjz4TC9zSltfAvBoqdJ7vlJgy39ue0XunlYB+CSd36vY6ho9
	 7JNIWOtdemRpCYtkpQEP/d7lSsqh/WQ+fQV0Zz+eBGi6ROwCBbKLNRQB2c/mruDy/9KH6
	 2Mq2QbM/xCct6ytVoO0TzoZglobFhNpw0ELoyjVurvTfjtFrQ8Rp5lHxsMMiFvqD4RYZD
	 qYH6+HbDiywsHjznkyhKQlFxrIYWWoTL5HlL34sacIEhVY4Lc0uixRRij4Y7w9Gy74g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065575;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zkDaRBepG0+N0m3KKneRbH5tvU+7MmIte22TWPcBs2U=;
	b=4UwaB3QDZHF6tNI+zW+SNObZcObg7hBFUZirXlQqws3CSekXn1BRVuCgr6Oq3bHkv3tm
	 tqMwVE/w3F7+LFMOlneqek9iVaGqYADTfg0L6wO15zBcvhipwq0g/0D5PJVZuWJ7X9/GT
	 I3komaTfIvYqmhpnRFP1bTnzlHhBbK2rSXIB84uyK2ePz1UG5Ra6+g6HUjD0XEEtEeK8i
	 khDb3qIeTmZ2F49/T8OZuU3r2F3c/LSK0HiD2uTf06da5xx0EHTvJipcef76DU5lyoPhR
	 pMbJwYItotiR3yO9HR5cJhRbW7zJQy58zhXEu2BPHV3UD6OOPfSM8J9E54jHZkl5BZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YNIQMF9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F111606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YNIQMF9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05F8D1F00936;
	Sat, 12 Dec 2026 08:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065575;
	bh=zkDaRBepG0+N0m3KKneRbH5tvU+7MmIte22TWPcBs2U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=YNIQMF9mmP6R7QpQwER79XTwJLz4saOklikdxkfU0dHVNUDvb29SLYXNN2WJiriKQ
	 PaivGq9vKVoGguW+nMcryrGTyV44cmQKxIP42K10cwQAJNttDtN7o94jSr2Unmqurb
	 BmlrZy123NaCWHlZk5uAyNxRZJWU91s2UwoE/67o=
Date: Sat, 12 Dec 2026 00:52:54 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,nobody@kernel.org,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201095840.3034368-7-songmuchun@bytedance.com>
References: <20261201095840.3034368-7-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check.patch removed from -mm tree
Message-Id: <20261212085255.05F8D1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmemmap-optimization: centralize the vmemmap optimization support check
has been removed from the -mm tree.  Its filename was
     mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/vmemmap-optimization: centralize the vmemmap optimization support check
Date: Tue, 01 Dec 2026 17:58:40 +0800

Whether vmemmap optimization is supported depends on both the configuration
and struct page having a power-of-two size. Open-coding this condition
in several places makes the support contract easy to duplicate.

Express this contract once in vmemmap_optimization_supported(). Make the
existing checks use it.

No functional change intended.

Link: https://patch.msgid.link/20261201095840.3034368-7-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: nobody <nobody@kernel.org>

 include/linux/page-flags.h           |   10 ++++++----
 include/linux/vmemmap-optimization.h |   14 +++-----------
 2 files changed, 9 insertions(+), 15 deletions(-)

--- a/include/linux/page-flags.h~mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check
+++ a/include/linux/page-flags.h
@@ -193,6 +193,11 @@ enum pageflags {
 #define PAGEFLAGS_MASK		((1UL << NR_PAGEFLAGS) - 1)
 
 #ifndef __GENERATING_BOUNDS_H
+static __always_inline bool vmemmap_optimization_supported(void)
+{
+	return IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION) &&
+	       is_power_of_2(sizeof(struct page));
+}
 
 /*
  * For tail pages, if the size of struct page is power-of-2 ->compound_info
@@ -210,10 +215,7 @@ static __always_inline bool compound_inf
 	 * but it requires validating that struct pages are naturally aligned
 	 * for all orders up to the MAX_FOLIO_ORDER, which can be tricky.
 	 */
-	if (!IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION))
-		return false;
-
-	return is_power_of_2(sizeof(struct page));
+	return vmemmap_optimization_supported();
 }
 
 static __always_inline unsigned long _compound_head(const struct page *page)
--- a/include/linux/vmemmap-optimization.h~mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check
+++ a/include/linux/vmemmap-optimization.h
@@ -21,9 +21,7 @@
  * HVO which is only active if the size of struct page is a power of 2.
  */
 #define MAX_FOLIO_VMEMMAP_ALIGN					\
-	(IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION) &&		\
-	 is_power_of_2(sizeof(struct page)) ?			\
-	 MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
+	(vmemmap_optimization_supported() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
 
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
@@ -33,10 +31,7 @@
 
 static inline bool vmemmap_optimizable_order(unsigned int order)
 {
-	if (!IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION))
-		return false;
-
-	if (!is_power_of_2(sizeof(struct page)))
+	if (!vmemmap_optimization_supported())
 		return false;
 
 	return order >= VMEMMAP_OPTIMIZATION_MIN_ORDER;
@@ -115,10 +110,7 @@ static inline bool vmemmap_optimizable_p
 {
 	const unsigned long nr_pages = 1UL << order;
 
-	if (!IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION))
-		return false;
-
-	if (!is_power_of_2(sizeof(struct page)))
+	if (!vmemmap_optimization_supported())
 		return false;
 
 	return (pfn & (nr_pages - 1)) >= VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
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

