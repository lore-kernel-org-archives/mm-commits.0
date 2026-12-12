Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065554;
	b=HWN3YIqdTglRXn9pu3PjMjwjRyZ27yfJ5uT/VNDcp3/XIgp0lbGqU1kturyBrlOf19V7
	 DNteacmXHB7RjASH48tcT3LRIJj99RyttjaiHZ1UROG6EZJzpygx711FHjSzQe7dgVHYE
	 lUOYnSS5fLWN/E6aRZdLowIUCf8VKkI9F8/+HqUjWhzGN5/ZRxpgN4MX0oFFKh/NRTueW
	 Z+cfV2iUICIiBY02HTiW28Pj5TjeDRda3gJJOhjvzfr2q0Zn7xj7e2EWFF2l+O1fUMas6
	 D6Yl246f+kWl4P5NgJjLqc4B1uacF+c05J4Enm+IWnkcIB205UFqfTSqFwFxGlLC8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065554;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=HeDvgz6VNH8W+W0SzH5WR3Gjhn7ar8SO4fxUFCDRWFI=;
	b=QliADgXJvoS3m8kowwo+KJWfEnzyGFhjRX4hwCbZqM6wRpAYZx49iKQjabpSbrI3tYCh
	 +5ZZtyGcn6GInZTGOs1iBfwWZxhrnnUDhCaXTPgfAr8gR+dugwH4naRF3ZmQVjwVZdtef
	 X+ENLSExsNqUS8ZMfURcCUIXj1ICLNKg4K/5jstG2XLNJjOheXfKYOHefqZ1BIBep3mQ8
	 GZ1Jnb8kV8cXgE0Rqesiafdaj3Lyc7Z/dNxLpaM3XeBcK2zQN+ZMT17FN7Cb3sm82bhq6
	 A+qRY5xRFK5EDlV3m/xsGLC6pcoca6lpbImTUAip3lwddFjouoGmBE8bEOouIgO9Gpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Mb3U3uDk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D21606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Mb3U3uDk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648CD1F01562;
	Sat, 12 Dec 2026 08:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065554;
	bh=HeDvgz6VNH8W+W0SzH5WR3Gjhn7ar8SO4fxUFCDRWFI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Mb3U3uDkII4RzpeYd4jE7M95yFMdzBTybX5Ghl5iggzRET44F9O3j6/SS1XgcL70f
	 18yQe/MSOFHuVnCCeQzuFgC2uKnRB21i8LHNI+VzMGsks/mIn73ZN63Mo3leoXub4U
	 7rGt3u2Z9tbMnk+OcoHm3xlSrZVS8SCTqRXeH+vU=
Date: Sat, 12 Dec 2026 00:52:33 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,usama.anjum@arm.com,
	surenb@google.com,skhan@linuxfoundation.org,sfr@canb.auug.org.au,
	rppt@kernel.org,rientjes@google.com,riel@redhat.com,rdunlap@infradead.org,
	pfalcato@suse.de,mirq-linux@rere.qmqm.pl,mhocko@suse.com,ljs@kernel.org,
	liam@infradead.org,jannh@google.com,jaharkes@cs.cmu.edu,hughd@google.com,
	hannes@cmpxchg.org,david@readahead.eu,david@kernel.org,corbet@lwn.net,
	avagin@gmail.com,arnd@arndb.de,alexs@kernel.org,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127-mlock-madvise-mprotect-ai-fixes-v1-3-e46b2b1eb435@kernel.org>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-3-e46b2b1eb435@kernel.org>
Subject: [merged mm-stable] mm-mprotect-fix-unpaired-notifier-start-at-address-0.patch removed from -mm tree
Message-Id: <20261212085234.648CD1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mprotect: fix unpaired notifier start at address 0
has been removed from the -mm tree.  Its filename was
     mm-mprotect-fix-unpaired-notifier-start-at-address-0.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mprotect: fix unpaired notifier start at address 0
Date: Fri, 27 Nov 2026 19:45:42 +0000

A protection change on a VMA that starts at address 0 can leave an MMU
notifier invalidation open forever.

Waiters for its end, such as kvm_swap_active_memslots() and
mmu_interval_read_begin(), then sleep uninterruptibly and never wake up.

Fix by using a boolean value to track this instead of the start address of
the range.

[ljs@kernel.org: commit msg tweak]
Link: https://patch.msgid.link/20261127-mlock-madvise-mprotect-ai-fixes-v1-3-e46b2b1eb435@kernel.org
Fixes: a5338093bfb4 ("mm: move mmu notifier call from change_protection to change_pmd_range")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Jan Harkes <jaharkes@cs.cmu.edu>
Cc: David Rheinsberg <david@readahead.eu>
Cc: Hugh Dickins <hughd@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Jann Horn <jannh@google.com>
Cc: Alex Shi <alexs@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Rientjes <rientjes@google.com>
Cc: Rik van Riel <riel@redhat.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Michał Mirosław <mirq-linux@rere.qmqm.pl>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Stephen Rothwell <sfr@canb.auug.org.au>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Andrei Vagin <avagin@gmail.com>

 mm/mprotect.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/mm/mprotect.c~mm-mprotect-fix-unpaired-notifier-start-at-address-0
+++ a/mm/mprotect.c
@@ -553,8 +553,7 @@ static inline long change_pud_range(stru
 	pud_t *pudp, pud;
 	unsigned long next;
 	long pages = 0, ret;
-
-	range.start = 0;
+	bool notified = false;
 
 	pudp = pud_offset(p4d, addr);
 	do {
@@ -570,7 +569,8 @@ again:
 		if (pud_none(pud))
 			continue;
 
-		if (!range.start) {
+		if (!notified) {
+			notified = true;
 			mmu_notifier_range_init(&range,
 						MMU_NOTIFY_PROTECTION_VMA, 0,
 						vma->vm_mm, addr, end);
@@ -598,7 +598,7 @@ again:
 					  cp_flags);
 	} while (pudp++, addr = next, addr != end);
 
-	if (range.start)
+	if (notified)
 		mmu_notifier_invalidate_range_end(&range);
 
 	return pages;
_

Patches currently in -mm which might be from mason@kernel.org are

mm-cachestat-count-each-page-only-once.patch
mm-cachestat-restart-the-walk-after-each-entry.patch
percpu-queue-the-balance-work-on-an-unbound-workqueue.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch
mm-mglru-count-all-generations-as-evictable.patch
mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch
mm-mglru-report-root-reclaim-to-memorypressure_level.patch
mm-hugetlb-fix-truncated-copy-result-in-uffdio_copy.patch
hugetlbfs-fix-deadlock-between-hole-punching-and-memory-failure.patch
hugetlbfs-recheck-the-vma-range-after-the-lock-wait.patch
mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch
hugetlbfs-seal-shm_hugetlb-files-against-growth.patch
mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch
mm-hugetlb_cgroup-track-in-use-folios-per-cgroup.patch
mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch
mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch
mm-make-mm_count-an-atomic_long_t.patch

