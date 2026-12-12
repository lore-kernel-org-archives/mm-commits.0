Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065539;
	b=PYW7awk1sQhMgg8nIIU7AhHMe4XQ1f50d0LwgwsQO/cVdi0+e/xTkNfcxE4HQC7L/wul
	 +Xcptazgj/YF+4GceiG3qRPiJNeqVtaZgFH0PyMGwxdzIMunFfcZI5bW/N8pf0wLK01+v
	 ZTsM34M2TgDC1le5CTd6vB4lqjTkQyTac4B2I3kiYVOiVnm/TzJfxOyesN1PS5wFF5pqV
	 778im0zGdBDU6/Q4L4As4ep4bJF+tjc4pwwYVxZXYTVwezwh8lGZFmUI5dGIbA9bks8ah
	 RkguL+FomB/+04XfERMnMbgjbjVSzuoyXczIDTbLawrMNSE53hi8I+KqCZWNrUiVZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065539;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=U8L2eGIZEPSIWMfR3YLijKgRxLzvOE5Pu39kXfF3ixU=;
	b=Kl8+Xc+tBKGAmcW11qDcoqgStoKRdsaQXkM5rpyz8kSrsXHSqb49R6rYhtm4/4vVJCMp
	 TWm4zMTnllF3ZEsuOCsDtsGTJ96tZJXyVCLDrQ3Csz2Nna5UWh+EDAtehSJTTILELfesq
	 eJqtHb3wwR+/KJV2Mk4/K6HbLaCe+liIhcW7w6RE9gtZE7TJFF6O++8zVWdbaKMG62Rgi
	 4+aCWiUKYqEHbzGp0Cbj9riA7dZ+Aj6BObRjJkBk9bp++uJg2usZM7ph0qyBgtcROiVLw
	 NdXOHygQnRGdDdLz2arUSkJPrYyN6nPr3xPci+NVxBxZxtzg2hXsTkNryfXB8RPRFig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ca1TlRXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30B3606A31A;
	Sat, 12 Dec 2026 08:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ca1TlRXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07A71F00936;
	Sat, 12 Dec 2026 08:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065538;
	bh=U8L2eGIZEPSIWMfR3YLijKgRxLzvOE5Pu39kXfF3ixU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Ca1TlRXGfcMDlT7iCClkiw/qwFU5I8OPv77mXg3PtK2iwHI/zIEJjM3q4g9+MlHG5
	 8p26ejZu1R6FEjS8bDI6zMZ8+4c3l28kJYJociBCouYf28JWOQrPh489lLgWVZU/0w
	 IG1EqqjDtDd1/Di596lOo9Zr2wwY0eCgdFU8RwC8=
Date: Sat, 12 Dec 2026 00:52:18 -0800
To: mm-commits@vger.kernel.org,zhangpeng362@huawei.com,yi.zhang@huawei.com,
	willy@infradead.org,wangkefeng.wang@huawei.com,tytso@mit.edu,
	stable@vger.kernel.org,ojaswin@linux.ibm.com,mcgrof@kernel.org,
	mason@kernel.org,libaokun1@huawei.com,john.garry@linux.dev,jack@suse.cz,
	huang.ying.caritas@gmail.com,hare@suse.de,brauner@kernel.org,
	david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129-filemap_fixes-v1-1-1546675e3c97@kernel.org>
References: <20261129-filemap_fixes-v1-1-1546675e3c97@kernel.org>
Subject: [merged mm-stable] mm-filemap-avoid-retrying-faults-on-uffd-wp-markers.patch removed from -mm tree
Message-Id: <20261212085218.C07A71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/filemap: avoid retrying faults on uffd-wp markers
has been removed from the -mm tree.  Its filename was
     mm-filemap-avoid-retrying-faults-on-uffd-wp-markers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/filemap: avoid retrying faults on uffd-wp markers
Date: Sun, 29 Nov 2026 10:05:09 +0100

Patch series "mm/filemap: two smaller fixes".

Two fairly small pagecache-related fixes.

I was surprised to learn under which circumstances ext4 can change the
maximum folio order of a file, but I guess we just have to support that.
I have a related khugepaged fix coming up.


This patch (of 2):

filemap_fault_recheck_pte_none() avoids unnecessary major faults in
mlocked mappings by checking whether an apparently empty PTE was only
temporarily cleared. If the PTE is no longer empty, it returns
VM_FAULT_NOPAGE to retry the fault before populating the page cache.

However, filemap_fault() can also be reached with an uffd-wp marker in
vmf->orig_pte. If the page is absent from the page cache, the recheck
treats the nonempty marker as a reason to retry, but the marker remains
unchanged.

Consequently, the fault repeats indefinitely.

This can be reproduced by mapping a fresh sparse regular file, applying
mlock2(MLOCK_ONFAULT), registering for async uffd-wp and write-protecting
the unpopulated mapping. A read from the mapping then fails to complete.

Let's fix it by checking pte_present() instead, allowing marker faults to
populate the page cache while still detecting temporarily cleared
mappings, including NUMA hinting PTEs, and by renaming the helper
accordingly.

This has low urgency, as it requires the unusual combination of
MLOCK_ONFAULT and async uffd-wp.

Link: https://lore.kernel.org/20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org
Link: https://patch.msgid.link/20261129-filemap_fixes-v1-1-1546675e3c97@kernel.org
Fixes: 58f327f2ce80 ("filemap: avoid unnecessary major faults in filemap_fault()")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Ying Huang <huang.ying.caritas@gmail.com>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: ZhangPeng <zhangpeng362@huawei.com>
Cc: Hannes Reinecke <hare@suse.de>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>
Cc: John Garry <john.garry@linux.dev>
Cc: Zhang Yi <yi.zhang@huawei.com>
Cc: Baokun Li <libaokun1@huawei.com>
Cc: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>
Cc: Chris Mason <mason@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/filemap.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/mm/filemap.c~mm-filemap-avoid-retrying-faults-on-uffd-wp-markers
+++ a/mm/filemap.c
@@ -3511,7 +3511,7 @@ static struct file *do_async_mmap_readah
 	return fpin;
 }
 
-static vm_fault_t filemap_fault_recheck_pte_none(struct vm_fault *vmf)
+static vm_fault_t filemap_fault_recheck_pte_present(struct vm_fault *vmf)
 {
 	struct vm_area_struct *vma = vmf->vma;
 	vm_fault_t ret = 0;
@@ -3542,11 +3542,11 @@ static vm_fault_t filemap_fault_recheck_
 	if (unlikely(!ptep))
 		return VM_FAULT_NOPAGE;
 
-	if (unlikely(!pte_none(ptep_get_lockless(ptep)))) {
+	if (unlikely(pte_present(ptep_get_lockless(ptep)))) {
 		ret = VM_FAULT_NOPAGE;
 	} else {
 		spin_lock(vmf->ptl);
-		if (unlikely(!pte_none(ptep_get(ptep))))
+		if (unlikely(pte_present(ptep_get(ptep))))
 			ret = VM_FAULT_NOPAGE;
 		spin_unlock(vmf->ptl);
 	}
@@ -3611,7 +3611,7 @@ vm_fault_t filemap_fault(struct vm_fault
 			mapping_locked = true;
 		}
 	} else {
-		ret = filemap_fault_recheck_pte_none(vmf);
+		ret = filemap_fault_recheck_pte_present(vmf);
 		if (unlikely(ret))
 			return ret;
 
_

Patches currently in -mm which might be from david@kernel.org are

mm-hugetlb-restore-the-reservation-if-vma_needs_reservation-fails.patch
mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation.patch
mm-hugetlb-return-the-reservation-to-the-subpool-on-error.patch
mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages.patch
mm-hugetlb-keep-hpage_resv_unmapped-when-forking.patch
mm-hugetlb-always-mark-new-page-cache-folios-migratable.patch
mm-memfd-mark-new-hugetlb-folios-migratable.patch
mm-hugetlb-free-surplus-folios-of-other-nodes-on-free.patch
mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch
fs-proc-task_mmu-dont-clear-vm_softdirty-on-hugetlb-vmas.patch
hugetlbfs-fix-integer-overflow-when-punching-holes.patch
hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch
hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit.patch
mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch
hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch
mm-rmap-dont-fail-unmapping-hugetlb-folios-from-private-vmas.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

