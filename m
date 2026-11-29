Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795921362;
	b=Mr4di9GrAgnjQ9ghtP8oETO+HruCGFe4eIsRlyO80U4LmltLeaCKapF5MU0tCEfsbvOH
	 ya+FhS/gGmNR9Oo1FOT/RqxTYT0RQaXXIcicPK0Fxuv7AhJB1XTKrMJct2aDYBKsqB70x
	 a4Uq81kvyvFo+HIqxHthMlqFCvKIhK/QaYWK8fncfwfGxCzaba4bTmewAbRwt7gjRMqAM
	 3wstgFepHJEr6a+5p1ymUbATd1mVVYkb/74+ZOYvjxDsyIStsGGdhfv1nqlqxmUGzWaoT
	 Mz9j9kpzmIhfY2rZkhzDR/5vLDotKfXlzo1yC3le7RQBBV58e7LXACbAMb2HChwNeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795921362;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=wrdvpTJMTGCAhEZVKUCDSrsMaN09kJ4N8HPVoUDnQV8=;
	b=Q3SsTzqSzlXCRQZEAR67ZTJlxip6Il6pCMFq3L1rjgDY/n+9dlKwG7dt7vrBqn9PzHGH
	 XrRfGOwU3GliqMnisaioTXJ8o789IWphGId6eVdkwiUAAEeUkaUo/TueuVB3ZM1djbH2W
	 SINnGn+pW+Q8rgtmGWOQes84E6VzFsX433BvqMdFWwgbQ9HYNeV9fIZqbFMv3Bwp31Cue
	 TmeqYAdEp6pQOQguvPzKE4udLJShihi+lqcumaUxdgMlRLCS/53bVpmHLIb+GlWD2zO4u
	 SofvX3fDTG4gQqKD/UhnQb+o2LgI5bVIm6hzR+ab/CfU1T4BTCm1iX4PX7Pt68WQpiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ahw4jDiO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F550606A31C
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 03:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ahw4jDiO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C211F000C1;
	Sun, 29 Nov 2026 03:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795921362;
	bh=wrdvpTJMTGCAhEZVKUCDSrsMaN09kJ4N8HPVoUDnQV8=;
	h=Date:To:From:Subject;
	b=ahw4jDiOf8TOFpA4yonN+muLW6APC9LkRGMcZVfsNCg4CeOS+ypWSfO+gtj7ATa3r
	 WmwF4HWJqmJ1tWPOxRc3t+iQCm1kQaNq5tUsjKr0BH2n450pnFXnzKxL5zCawkpY4Q
	 Xm2fBtiMrCxz/Z5NTV7OQuts/lvMI3Lb8mw93YPU=
Date: Sat, 28 Nov 2026 19:02:41 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,viro@zeniv.linux.org.uk,
	tom.leiming@gmail.com,tj@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,qi.zheng@linux.dev,muchun.song@linux.dev,
	mhocko@kernel.org,ljs@kernel.org,jack@suse.cz,hch@lst.de,hannes@cmpxchg.org,
	gthelen@google.com,greg@kroah.com,david@kernel.org,chris@chrisdown.name,
	brauner@kernel.org,axboe@kernel.dk,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch added to mm-new branch
Message-Id: <20261129030242.00C211F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix
has been added to the -mm mm-new branch.  Its filename is
     mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix
Date: Sat Nov 28 07:00:09 PM PST 2026

update memcg_struct_check(), per Chris DOwn

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Down <chris@chrisdown.name>
Cc: Al Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner (Amutable) <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Greg Kroah-Hartman <greg@kroah.com>
Cc: Greg Thelen <gthelen@google.com>
Cc: Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Ming Lei <tom.leiming@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>

 mm/memcontrol.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/memcontrol.c~mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix
+++ a/mm/memcontrol.c
@@ -5929,6 +5929,8 @@ static void __init memcg_struct_check(vo
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
 				      peaks_lock);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
+				      wb_wait_skip);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
 				      events_file);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
 				      events_local_file);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mm-vma-drop-mm-asynchronously-in-vma_start_read-fix.patch
mm-vma-drop-mm-asynchronously-in-vma_start_read-fix-2.patch
kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test-fix.patch
selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests-fix.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix-2.patch
mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats-fix.patch
mm-prevent-pre-content-bypass-through-mremap-and-remap_file_pages.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-0.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-1.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-2.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-3.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-4.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-5.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-6.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache-fix-7.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
ocfs2-unregister-the-jbd2-shrinker-before-journal-shutdown.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-asn1_encoder-fix-encoding-of-zero-oid-components.patch
scripts-bloat-o-meter-describe-output-fields-in-help-text-fix.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

