Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794948;
	b=qFrU7itIeMehhkAUHw/9k7jyAHNAxmV8APotM2PMOCo3ZrXahepK8+q04YMrFdNgXhNa
	 8H68sibDe6ql0v2IX7n9V68pSwOaUk7wmgZHlGO7diiMcFhWPf44UzUau4k0gJQ2iDlG+
	 ZJbj3cfyn8zqGnhiU9O9ScRs+G/H6PIQv78/yiT1LwPPWvnWgOPJPkUIiryDnCyI+utb5
	 MXoB4CBqqsQFRXmmjraACpK8mKmoDu6VCX8snWBWxoveyuLD2/Srx9wHvncC31qjnf9KC
	 wX4D2AvYFTywAJmDTONDEn2ognEDPwLpkbepqhvU+OgP0pBjOZizx3ZXMm0eTut+8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794948;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aTcJ8UdyuFzGqDxIIjMB6VmN9zb0OKZT6lzGmvy1v18=;
	b=3dO6cCr5mf1ar7XlbolK7aBEPAJ3ixnGKDOj0G+HeZobEp6lT0MbJlLyJ7gANBymt1Pw
	 DEJCMtJLg+7oFFsC6zmaK4l0S/EHDcVuv3/1SPBOH2j2boZA7DYQYV4H8tD7MJUBsKyL5
	 L+0VrGwAUw0TbT2KO4I/bz/nTIwhQf1YATqoFyGwCMjPUEJe9savcT/Jd+J1cZp6dGrE5
	 10xd2hcHNnSIx16uOzmRVt8jGtnb+cDGzBbv44lqFja/K+mtnHqqDoxFuQQwESFA7EtwQ
	 WnKo3WLcLOqi+LwT3nmcUBJQjnyXIKV41LunQx6GjasMlH2wta0YOh/pPc5EDEcwyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u1ZO2DSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1903606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u1ZO2DSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9E11F0092B;
	Wed,  9 Dec 2026 05:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794948;
	bh=aTcJ8UdyuFzGqDxIIjMB6VmN9zb0OKZT6lzGmvy1v18=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=u1ZO2DSFF3HCDEys5hRHbSb7FZCfYEkjeE05nEa3J0iZwjSQlIFCB9uuJMyhsfAAA
	 cNZUX0TJ3wYgwAesTc+yVILY1cpOaTksNc7EC3WoxF20EJNYfvaBKZjh1XD/Wql25S
	 //HcM9IwiK9gn6r0xIh40z+OwfL+7LZ96FyZLgMc=
Date: Tue, 08 Dec 2026 21:42:28 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	harry@kernel.org,hannes@cmpxchg.org,tz2294@columbia.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261014-memcg-unused-page-helpers-v1-1-240b37c53831@columbia.edu>
References: <20261014-memcg-unused-page-helpers-v1-1-240b37c53831@columbia.edu>
Subject: [merged mm-stable] mm-memcontrol-remove-mod_memcg_page_state.patch removed from -mm tree
Message-Id: <20261209054228.9B9E11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: memcontrol: remove mod_memcg_page_state()
has been removed from the -mm tree.  Its filename was
     mm-memcontrol-remove-mod_memcg_page_state.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Tal Zussman <tz2294@columbia.edu>
Subject: mm: memcontrol: remove mod_memcg_page_state()
Date: Wed, 14 Oct 2026 13:08:20 -0400

Patch series "mm: memcontrol: remove two unused helpers", v1.

They were happily unused until I decided to disturb their peace.


This patch (of 2):

The last caller was removed in commit c466412c73c3 ("mm: memcontrol:
switch to native NR_VMALLOC vmstat counter"). Remove it.

Link: https://lore.kernel.org/20261014-memcg-unused-page-helpers-v1-0-240b37c53831@columbia.edu
Link: https://patch.msgid.link/20261014-memcg-unused-page-helpers-v1-1-240b37c53831@columbia.edu
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>

 include/linux/memcontrol.h |   20 --------------------
 1 file changed, 20 deletions(-)

--- a/include/linux/memcontrol.h~mm-memcontrol-remove-mod_memcg_page_state
+++ a/include/linux/memcontrol.h
@@ -964,21 +964,6 @@ void mem_cgroup_print_oom_group(struct m
 void mod_memcg_state(struct mem_cgroup *memcg,
 		     enum memcg_stat_item idx, int val);
 
-static inline void mod_memcg_page_state(const struct page *page,
-					enum memcg_stat_item idx, int val)
-{
-	struct mem_cgroup *memcg;
-
-	if (mem_cgroup_disabled())
-		return;
-
-	rcu_read_lock();
-	memcg = folio_memcg(page_folio(page));
-	if (memcg)
-		mod_memcg_state(memcg, idx, val);
-	rcu_read_unlock();
-}
-
 unsigned long memcg_events(const struct mem_cgroup *memcg, int event);
 unsigned long memcg_page_state(const struct mem_cgroup *memcg, int idx);
 unsigned long memcg_page_state_output(const struct mem_cgroup *memcg, int item);
@@ -1419,11 +1404,6 @@ static inline void mod_memcg_state(struc
 {
 }
 
-static inline void mod_memcg_page_state(const struct page *page,
-					enum memcg_stat_item idx, int val)
-{
-}
-
 static inline unsigned long memcg_page_state(const struct mem_cgroup *memcg, int idx)
 {
 	return 0;
_

Patches currently in -mm which might be from tz2294@columbia.edu are

userfaultfd-use-anonymous-memory-for-uffdio_zeropage-on-private-file-mappings.patch
userfaultfd-refuse-uffdio_move-into-a-non-present-huge-destination-pmd.patch
fs-proc-task_mmu-downgrade-writable-migration-entries-in-pagemap_scan-write-protect.patch
fs-proc-task_mmu-write-protect-device-private-thps-in-pagemap_scan.patch
mm-huge_memory-build-the-moved-huge-zero-pmd-from-the-destination-vma.patch
mm-mremap-resolve-uffd-state-when-the-context-is-dropped-not-during-the-move.patch
mm-userfaultfd-check-the-hugetlb-alignment-of-every-vma-in-the-pre-scan.patch

