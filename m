Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065537;
	b=kUpCgJLGJpujprFBY2gZXVGzGOpRuOrdx0iLWgMviVby4ixH+IwmfNMIy4+NKsFn5Qsl
	 1BMKVY5lvsB6bXLqQzlOFlX1u3gXNvFreypv9st3zt5v9l7+DOS/F319q/qZtSh3YPpLJ
	 +1y0jinvxlMKmewRglqqLcjHMqykU4fq2tBmpUdwOQupPH9FWcctL2lsNxPPLqiZa2z3Y
	 cARCySR030MfUB/9gEU/eBd/qdZ2EjsH6uNDqEl08zlq4WdE2PHZwsS/XthnB6DfVTEjT
	 u4zdn337zTmuDftibAh7i3Amuk4KkCMCbVnNktrU9Aeljch/zPqz8pAcjwa+lnFK6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065537;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=H2AYiyreiAw0Zqo/Q1HqbY0bFwXTS8yxoVkj9s6ZClg=;
	b=G95mKmFMKH/6yGsNk239v5hsG+FttOBPFlBL65vwJcUdZPogDPKmISIyl/m4t5eLc3/n
	 RWQCJ8uBhJkICJR3aKX6k/3YuuW9lkYnVwu21u7LsYA3BUNOIFxMInsE9moukkKbETCSE
	 cGRl/CJbzsTJP713+wuvKnxgzuT5KzsqML93eHi2sp3eRE899E3oYon/KF32SMGWoisai
	 7/DAXHMDl+4UhwqxPagym26VK7fPMHR7rKdiMZECJGIxIaTniGmRp3KPvuEchdjHtydQs
	 e0vWj4G25XI7o/rot7gwA9/m/U8jTLls/kc1c/rCV3EEc26KA77F0gkwuoGi3TsQnaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=x3yXBwS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B588A606A31A;
	Sat, 12 Dec 2026 08:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=x3yXBwS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789901F00936;
	Sat, 12 Dec 2026 08:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065537;
	bh=H2AYiyreiAw0Zqo/Q1HqbY0bFwXTS8yxoVkj9s6ZClg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=x3yXBwS6FjvbUeWGnpCdztVytdzr0ZxbDJf1/mm9lUrWhpX5pa1jF08TUS1SzeW0p
	 wCeFcHsrS4qobSWoHX6inVEI1/WLd39VkGypPma9/WwqfMJsALV6gVWVxKElOXClWJ
	 XW8L1PrYpFBtymbeSjG/Ydhca3svO3clFqbEH9KU=
Date: Sat, 12 Dec 2026 00:52:17 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vbabka@kernel.org,surenb@google.com,stable@vger.kernel.org,
	shakeel.butt@linux.dev,ryan.roberts@arm.com,rppt@kernel.org,riel@surriel.com,
	pfalcato@suse.de,nico.pache@linux.dev,mhocko@suse.com,
	matthew.brost@intel.com,ljs@kernel.org,liam@infradead.org,
	lance.yang@linux.dev,kas@kernel.org,joshua.hahnjy@gmail.com,jannh@google.com,
	hannes@cmpxchg.org,gourry@gourry.net,dev.jain@arm.com,david@kernel.org,
	chris@chrisdown.name,byungchul@sk.com,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,apopple@nvidia.com,usama.arif@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125115014.4014507-4-usama.arif@linux.dev>
References: <20261125115014.4014507-4-usama.arif@linux.dev>
Subject: [merged mm-stable] fs-proc-task_mmu-account-device-private-pmds-as-present-in-smaps.patch removed from -mm tree
Message-Id: <20261212085217.789901F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/proc/task_mmu: account device-private PMDs as present in smaps
has been removed from the -mm tree.  Its filename was
     fs-proc-task_mmu-account-device-private-pmds-as-present-in-smaps.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Usama Arif <usama.arif@linux.dev>
Subject: fs/proc/task_mmu: account device-private PMDs as present in smaps
Date: Wed, 25 Nov 2026 03:49:59 -0800

Device-private PMDs represent mapped pages, but smaps_pmd_entry()
passes present=false to smaps_account(). That treats them like migration
entries: mapcounts are ignored, PSS is charged in full, and exclusive
mappings are accounted as shared.

Match smaps_pte_entry() and mark device-private PMDs as present so
smaps_account() uses mapcounts for PSS and private/shared accounting.

Link: https://patch.msgid.link/20261125115014.4014507-4-usama.arif@linux.dev
Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Jann Horn <jannh@google.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Chris Down <chris@chrisdown.name>
Cc: <stable@vger.kernel.org>

 fs/proc/task_mmu.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/fs/proc/task_mmu.c~fs-proc-task_mmu-account-device-private-pmds-as-present-in-smaps
+++ a/fs/proc/task_mmu.c
@@ -1034,8 +1034,11 @@ static void smaps_pmd_entry(pmd_t *pmd,
 	} else if (unlikely(thp_migration_supported())) {
 		const softleaf_t entry = softleaf_from_pmd(pmdval);
 
-		if (softleaf_has_pfn(entry))
+		if (softleaf_has_pfn(entry)) {
+			if (softleaf_is_device_private(entry))
+				present = true;
 			page = softleaf_to_page(entry);
+		}
 	}
 	if (IS_ERR_OR_NULL(page))
 		return;
_

Patches currently in -mm which might be from usama.arif@linux.dev are


