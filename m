Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065622;
	b=5iKQnF6ciSO/xsNHNcAHhrAbpnh0qFiokeORWM1qtCKeNAJljlzXvyosZuAUTLQI4QFu
	 xVlPGKeylFTf5VaL4aGfM/SKSnhrUeqmCQZn49mvtoA+XicIIzos97keLnA2hfBgfqjnA
	 1KEOiLyN7Kq6blqrJA+2Kbs4UqrHLYV0rIJUUWsCk5E4b2eZnv8y8iGTe+5SAPmKwOeNo
	 Q0bf2y0oBDkgTQVeJBEbTtUV0Q/5yjNE1Ekse3kpNym1Dt4D4MlpYNOQZc1WGUQ9ByjT8
	 d5I1mREbVqBbfSogOAy2FXcxFJvibEn3k5S4rJm6W90N85zBOP45uMWZvcu6LAWN2NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065622;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=1y7haDBF1l+3b3U4nYKvRYzxH0QySEgUlgtfBIuaoxE=;
	b=Y42VwH0qL67EOjqZrG5M7TbOEGIWB7jbVvu+q/Wqp1+DuWxd2gQw1hA7UIxNG+BEeKrK
	 duMRxRn6rA5JizrLFKxICuvONPT/O1FGFkd9+vs4KtPvM0kDZrInMIQw1bdKO+Fn13VaG
	 MLYTTukXAxfKxv1S01ygznZf2g/1d/Cx41xSdWAJEZqUaigTNIxFWPDpONQG7RoEBysOq
	 CNqCtfwrnEnHQIf+5Y6jl0WtPzYl0pj0ZkTViBI9Ckrhk7IvG3PzJjbja+MrNnS+hLJox
	 C8R+NVur7e3LFOGUKTuu1SpkHiItrkqTV9xATHCx+DZhLA8sk95i8huSNjW/H0JrSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eOfxD5kk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B25B606A68B
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eOfxD5kk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7BD1F01564;
	Sat, 12 Dec 2026 08:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065622;
	bh=1y7haDBF1l+3b3U4nYKvRYzxH0QySEgUlgtfBIuaoxE=;
	h=Date:To:From:Subject;
	b=eOfxD5kk63PV0S7RqRR3dOPkFzpp1n3meQOeRsFEIKyek5MKuV2aNutgUy0TBIb3a
	 STbw6iVMgxD5k/OjYdycMmhCdac3aFGVnUvXkv4y77r0aUc9+OrqBI1IKMX810+sjg
	 FjKT4OyKzZ6AcZNSQMdXlw30r7d2XDkW+tCRIsMM=
Date: Sat, 12 Dec 2026 00:53:41 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,linmiaohe@huawei.com,david@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch removed from -mm tree
Message-Id: <20261212085342.1F7BD1F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/memory-failure: don't leave a filtered HugeTLB page poisoned
has been removed from the -mm tree.  Its filename was
     mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/memory-failure: don't leave a filtered HugeTLB page poisoned
Date: Sat, 05 Dec 2026 14:50:00 -0800

When hwpoison_filter() rejects an error in a HugeTLB page,
memory_failure() returns -EOPNOTSUPP but leaves the page marked as
poisoned.

The filter rejects a page when a tester has used the hwpoison-inject
module's corrupt-filter-* debugfs files to limit a memory failure test to
one filesystem, one memcg or pages with certain flags, and the page is not
one of those.  Nothing else registers a filter, so only such tests are
affected.  Found by reading the code.

Depending on where the error was, the folio stays poisoned, or a tail page
still has PG_hwpoison set when the folio is later freed to the page
allocator.  free_pages_prepare() only refuses a PG_hwpoison page at order
0, so that page goes onto the free lists.  When it is later allocated, a
kernel with page checking enabled (CONFIG_DEBUG_VM, init_on_alloc,
init_on_free) quietly discards the allocated block and retries, so the
memory is lost.  Other kernels hand the page out with PG_hwpoison set.

The filter paths undo hugetlb_update_hwpoison() with
folio_clear_hugetlb_hwpoison().  That function is for a folio which is
being freed to the page allocator: it moves PG_hwpoison to the raw error
pages, and it does nothing if the folio's vmemmap is optimized or
HPG_raw_hwp_unreliable is set.  Add hugetlb_undo_hwpoison(), which removes
what hugetlb_update_hwpoison() added, and use it at both places.

A/B testing result: the same hwpoison filter rejected injections into four
distinct HugeTLB folios on adjacent A and B kernels.  On A, injections
into the head of both a free and a mapped folio left KPF_HWPOISON set.  On
B, the head flag was clear after those injections.  Tail injections did
not leave the head flag set on A, so the observed A failure concerns the
head cases.

Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/memory-failure.c |   23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

--- a/mm/memory-failure.c~mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned
+++ a/mm/memory-failure.c
@@ -2003,6 +2003,25 @@ static int hugetlb_update_hwpoison(struc
 	return ret;
 }
 
+/*
+ * hwpoison_filter() rejected the error which hugetlb_update_hwpoison() just
+ * recorded.  The folio was not poisoned before that, so clear all of its
+ * HWPoison state.  The error was not counted in num_poisoned_pages.
+ */
+static void hugetlb_undo_hwpoison(struct folio *folio)
+{
+	struct raw_hwp_page *p, *next;
+	struct llist_node *head;
+
+	lockdep_assert_held(&mf_mutex);
+
+	head = llist_del_all(raw_hwp_list_head(folio));
+	llist_for_each_entry_safe(p, next, head, node)
+		kfree(p);
+	folio_clear_hugetlb_raw_hwp_unreliable(folio);
+	folio_clear_hwpoison(folio);
+}
+
 static unsigned long folio_free_raw_hwp(struct folio *folio, bool move_flag)
 {
 	/*
@@ -2076,7 +2095,7 @@ static int get_huge_page_for_hwpoison(un
 	 * and reuse.
 	 */
 	if (ret == MF_HUGETLB_FREED && hwpoison_filter(page)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		hugetlb_undo_hwpoison(folio);
 		ret = MF_HUGETLB_FILTERED;
 		goto out_unlock;
 	}
@@ -2164,7 +2183,7 @@ retry:
 	folio_lock(folio);
 
 	if (hwpoison_filter(p)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		hugetlb_undo_hwpoison(folio);
 		if (migratable_cleared)
 			folio_set_hugetlb_migratable(folio);
 		folio_unlock(folio);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

