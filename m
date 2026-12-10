Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942529;
	b=gnAyK1suyA69szoZzRYgOzJj5fSWdTKW+9tKc3DKZHcKoJDO+jUVCWl6rN0UNxU5G1Wg
	 wpi/TjmerYWOkl4dK6enG5X6nGQI4isg6S3c3BBPaGpzwk02kKbVGomWmUe+Kd+F+n1El
	 dWmlAto0AlolztTeE6CHR5oMxEWrX3oAPYX8qC7gCpUkG4TJA6reM5Zo2vVi/CtKpf0tE
	 xZ2Ct+ujlokLc0Rg1RoCdy1FoDuMvtcRSZNWIIZdWrM9O8jHeRH0ni5tK3O8kzX2EDdO9
	 W2z6soRFR7TZJvYNPXYLSYjeJUwtpWQHtKyR34mQOj2ZeydnIzbk0DZk74mRy5GixwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942529;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1ovY/t8Ygq2sWA8jWLN1yvgGHZuQnqVk3F0MrwtMbmY=;
	b=H26cLewH2PWIJ+mYwAm3vS8CfUg/x8VFF4hRe+4UNGwBZZWicFVi4Vk+ySQVhxAK8EQV
	 MXz7shRwFUp96LdeCMVSS/Lt9zoIu4WgxW6WTJu6Q2rLARduh7n5msqreqZbUlf7nUwHa
	 CBXjRdBjCT3/4cyGAOfN61Ecig9xaZHK+WVeTNf9Of9pBsxcxkaDzD92k+TwQcT4ZzxeC
	 m3SQTAPr93Nu82hlKgJGzkw9lFKijrecphwe8w8tCDb6YmdBkYzxsdAkWe1Pg6kuWUvqo
	 nkhE/QuJVQ+5BP0rAMtoGZhgmHimrEC8Zz5gywmpkHw2fI4HJpwZ/zreLB1WWOTl5Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Pw0R5QLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9BE606A330
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Pw0R5QLb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2824C1F0092B;
	Thu, 10 Dec 2026 22:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942529;
	bh=1ovY/t8Ygq2sWA8jWLN1yvgGHZuQnqVk3F0MrwtMbmY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Pw0R5QLbIjljvhzDdXR0dq/sTX8vrUhow51bOzC4TA+3dSHO0Et9+bvf2RJpvj1Mc
	 8a+xVSo6kmVGO7/s6wPypGRelQxPSJf4DQ7cozQMnG8CJNf64WOtDh0FuB06DJ7otJ
	 kRck5CrXivZ3bcDQm1OyTUBDS+IF6pu8JPY5o2AY=
Date: Thu, 10 Dec 2026 14:42:08 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vbabka@kernel.org,usama.arif@linux.dev,usama.anjum@arm.com,surenb@google.com,
	sfr@canb.auug.org.au,ryan.roberts@arm.com,rppt@kernel.org,pfalcato@suse.de,
	peterx@redhat.com,osalvador@suse.de,nico.pache@linux.dev,
	muchun.song@linux.dev,mirq-linux@rere.qmqm.pl,miko.lenczewski@arm.com,
	mhocko@suse.com,matthew.brost@intel.com,ljs@kernel.org,liam@infradead.org,
	leitao@debian.org,lance.yang@linux.dev,kas@kernel.org,jthoughton@google.com,
	joshua.hahnjy@gmail.com,jannh@google.com,gourry@gourry.net,dev.jain@arm.com,
	david@kernel.org,byungchul@sk.com,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,balbirs@nvidia.com,avagin@gmail.com,arnd@arndb.de,
	apopple@nvidia.com,aarcange@redhat.com,tz2294@columbia.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261117-uffd-state-fixes-v3-5-b617009d1a4a@columbia.edu>
References: <20261117-uffd-state-fixes-v3-5-b617009d1a4a@columbia.edu>
Subject: [merged mm-stable] fs-proc-task_mmu-write-protect-device-private-thps-in-pagemap_scan.patch removed from -mm tree
Message-Id: <20261210224209.2824C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/proc/task_mmu: write-protect device-private THPs in PAGEMAP_SCAN
has been removed from the -mm tree.  Its filename was
     fs-proc-task_mmu-write-protect-device-private-thps-in-pagemap_scan.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Tal Zussman <tz2294@columbia.edu>
Subject: fs/proc/task_mmu: write-protect device-private THPs in PAGEMAP_SCAN
Date: Tue, 17 Nov 2026 23:28:45 -0500

PAGEMAP_SCAN with PM_SCAN_WP_MATCHING write-protects a huge PMD through
make_uffd_wp_pmd(), which handles a present THP and a migration entry
but does nothing for a device-private THP. The PMD never gets the uffd
bit.

pagemap_thp_category() reports a non-present PMD without the uffd bit as
written. A user tracking writes with async uffd-wp therefore sees every
page of a device-private THP as written on every scan, whether it was
written to or not. This requires a driver that migrates THPs to device
memory.

A device-private PMD must be write-protected like any other huge PMD. To
fix it, pass any valid PMD softleaf entry to set_uffd_wp_softleaf_pmd(),
not only a migration entry. It downgrades a writable entry and sets the
uffd bit. When the THP migrates back, set_pmd_migration_entry() carries
the uffd bit over to the migration entry, so the write protection is
kept.

Link: https://patch.msgid.link/20261117-uffd-state-fixes-v3-5-b617009d1a4a@columbia.edu
Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: James Houghton <jthoughton@google.com>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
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

 fs/proc/task_mmu.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/proc/task_mmu.c~fs-proc-task_mmu-write-protect-device-private-thps-in-pagemap_scan
+++ a/fs/proc/task_mmu.c
@@ -2514,7 +2514,7 @@ static void make_uffd_wp_pmd(struct vm_a
 		old = pmdp_invalidate_ad(vma, addr, pmdp);
 		pmd = pmd_mkuffd(old);
 		set_pmd_at(vma->vm_mm, addr, pmdp, pmd);
-	} else if (pmd_is_migration_entry(pmd)) {
+	} else if (pmd_is_valid_softleaf(pmd)) {
 		pmd = set_uffd_wp_softleaf_pmd(pmd);
 		set_pmd_at(vma->vm_mm, addr, pmdp, pmd);
 	}
_

Patches currently in -mm which might be from tz2294@columbia.edu are


