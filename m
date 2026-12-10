Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942527;
	b=E8LtT9FhItCrbuWnNtwo0FMXBx8LIld/QGUcxIuUqBVzrYr+X9g4BIH94FMwqLr8kz9p
	 dfM0ab6k0yJyI5oF/89KDTGyW75RWBJJdFPR/BJcLYv8fxrVp9mnE45ZK1M4PFgYpMVmw
	 xzyrLre+2/Xzeb7NKFHxk8RTqbGQwuiZwFU0lVW/lBR3XSLUjgilutod1+D8x2Oso2jn5
	 BSzGeBdjwUbvzs/0Oh99EnNto+5YBDMbjmWXq8pOxPizm2kxCJ/E9+BtVP8W9HAtcOkI1
	 mHspCBIo0bES5Lw4udeyTxPyritNAkQxH4YIe6WP0oyVksqmreDgpB/uGPCsRVxpU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942527;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=NUxWO4goSo3q8Mdoy1W5Q55WwcnmWvDtDBFnaI0SSjQ=;
	b=GK0KK0qu3wS4vJxOMq50Ve6NgoXpEgt7f/01Rg7aMNZWtpvbgPTqMvddWOzeMGL0NFWO
	 hv5SKRaPV6zhQm2QFeE/uTdRdGbvAqNjEOcF0QX1NsIaruXO8yIUFyKM0EmL8cf0wul+Z
	 SGTdIwfUKRUIiWgZ51TGoL/shYCmQ7XqiUxw8fowC39qAV9hEQlq/C+c+K9n47JiXk3/R
	 CRibHAzmzmfkOunFuHZvB01FfdW07Zpg4h+qyA5of8TnBkG6aqTqFjgb4hfpFEAcTt3xF
	 L29Iaqpaz1mQNkkHtJpFU7E4OR03OxM1u5jpt5if77gwYcxwIrenuA1wJeRSh8wJ1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wuQSLkS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008B3606A330;
	Thu, 10 Dec 2026 22:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wuQSLkS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6361F00A04;
	Thu, 10 Dec 2026 22:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942526;
	bh=NUxWO4goSo3q8Mdoy1W5Q55WwcnmWvDtDBFnaI0SSjQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wuQSLkS+GD0FnERaP3zB47rvNl5esKujf4/c972l2FWqibwkF7uVueP9vj0C8gyZ8
	 XJw6+j+gEEPTAroI5NaDbYJ4ZkkshaH5oi7YocimTd12UT7Ou86ojIM05BeL3pxCYe
	 lwwmN7pFZD0F3Y+gzOfb4I3rsO3GHesaO7e0kOW4=
Date: Thu, 10 Dec 2026 14:42:06 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vbabka@kernel.org,usama.arif@linux.dev,usama.anjum@arm.com,surenb@google.com,
	stable@vger.kernel.org,sfr@canb.auug.org.au,ryan.roberts@arm.com,
	rppt@kernel.org,pfalcato@suse.de,peterx@redhat.com,osalvador@suse.de,
	nico.pache@linux.dev,muchun.song@linux.dev,mirq-linux@rere.qmqm.pl,
	miko.lenczewski@arm.com,mhocko@suse.com,matthew.brost@intel.com,
	ljs@kernel.org,liam@infradead.org,leitao@debian.org,lance.yang@linux.dev,
	kas@kernel.org,jthoughton@google.com,joshua.hahnjy@gmail.com,
	jannh@google.com,gourry@gourry.net,dev.jain@arm.com,david@kernel.org,
	byungchul@sk.com,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	balbirs@nvidia.com,avagin@gmail.com,arnd@arndb.de,apopple@nvidia.com,
	aarcange@redhat.com,tz2294@columbia.edu,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261117-uffd-state-fixes-v3-2-b617009d1a4a@columbia.edu>
References: <20261117-uffd-state-fixes-v3-2-b617009d1a4a@columbia.edu>
Subject: [merged mm-stable] userfaultfd-refuse-uffdio_move-into-a-non-present-huge-destination-pmd.patch removed from -mm tree
Message-Id: <20261210224206.BE6361F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: userfaultfd: refuse UFFDIO_MOVE into a non-present huge destination PMD
has been removed from the -mm tree.  Its filename was
     userfaultfd-refuse-uffdio_move-into-a-non-present-huge-destination-pmd.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Tal Zussman <tz2294@columbia.edu>
Subject: userfaultfd: refuse UFFDIO_MOVE into a non-present huge destination PMD
Date: Tue, 17 Nov 2026 23:28:42 -0500

move_pages() refuses to move into a destination PMD that already maps a
THP, but checks for that with pmd_trans_huge(), which is only true for a
present THP. A device-private THP or a THP under migration is a PMD
softleaf entry and is not refused.

The destination PMD is then treated as if it pointed to a PTE table. It
is not empty, so pte_alloc() leaves it alone, and move_pages_ptes()
fails to map a PTE table from it and returns -EAGAIN. move_pages()
retries on -EAGAIN, with both VMA read locks held. If the source is a
THP, it is split first for nothing.

For a THP under migration, the loop ends once the migration finishes.
A device-private THP can remain in device memory indefinitely, so the
caller of UFFDIO_MOVE hangs until it receives a fatal signal, and
anything in the mm that needs to write-lock one of the VMAs blocks along
with it. This requires a driver that migrates THPs to device memory.

To fix it, check the destination with pmd_is_huge(), which is true for
a present THP and for a PMD softleaf entry. UFFDIO_MOVE now fails with
-EEXIST in these cases, as it already does for a present THP.

Link: https://patch.msgid.link/20261117-uffd-state-fixes-v3-2-b617009d1a4a@columbia.edu
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: James Houghton <jthoughton@google.com>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Michał Mirosław <mirq-linux@rere.qmqm.pl>
Cc: Andrei Vagin <avagin@gmail.com>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Stephen Rothwell <sfr@canb.auug.org.au>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mikołaj Lenczewski <miko.lenczewski@arm.com>
Cc: Breno Leitao <leitao@debian.org>
Cc: <stable@vger.kernel.org>

 mm/userfaultfd.c |   11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-refuse-uffdio_move-into-a-non-present-huge-destination-pmd
+++ a/mm/userfaultfd.c
@@ -2036,12 +2036,13 @@ static ssize_t move_pages(struct userfau
 
 		dst_pmdval = pmdp_get_lockless(dst_pmd);
 		/*
-		 * If the dst_pmd is mapped as THP don't override it and just
-		 * be strict. If dst_pmd changes into TPH after this check, the
-		 * move_pages_huge_pmd() will detect the change and retry
-		 * while move_pages_pte() will detect the change and fail.
+		 * If the dst_pmd is a huge leaf, present or not, don't
+		 * override it and just be strict. If dst_pmd changes into a
+		 * leaf after this check, move_pages_huge_pmd() will detect the
+		 * change and retry while move_pages_ptes() will fail to map
+		 * the PTE table and the next iteration will see the leaf.
 		 */
-		if (unlikely(pmd_trans_huge(dst_pmdval))) {
+		if (unlikely(pmd_is_huge(dst_pmdval))) {
 			err = -EEXIST;
 			break;
 		}
_

Patches currently in -mm which might be from tz2294@columbia.edu are


