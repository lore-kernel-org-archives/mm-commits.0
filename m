Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795083;
	b=q5JRhof+GlUilKqvrX7/DpKvha/S1bd9VSvnert+OAgt4/eWsiwBuqMxH+QXeF2Blmhq
	 hZsHsw7F8cD1/GYbI3IFqzXB45Tx0ySEZX4teQ+6wfU1gclktowcHnmIUCiejeMVRncDt
	 DyZXZTftLRaEtdcU8Vu2zmL5aXrdxrN/tbnQtXtWEyomedsn0H97T5ougoEZlyWfaB2oO
	 wh5Q22uXGTe5R5IhSvV/p3iyv1rs+tazTdpdosIYpIGUFusL9wogOddg0AVR2urxYkbSq
	 vn+O6z+JKiYVyXJ5aMEHAox6B5Na8/qWv710QVME77sDH5ZZP9NsWCkCiLPPIqNqKvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795083;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+p313Ent2RR6hOmnjbTJgoRwIDcmWP5y/haKGVEhH6U=;
	b=raM/HLCPGYhzZyLSyyqGCXuU2JXqOyyJJfX7R9f4RFOsWYM/MD5OPAvomf0xrKt17dgy
	 8JSp0T5/lP5TTMG01L8gGpb/KFUfTcNdpi+ScxLQMV69OdfajCheGTSHyT0H6z3QLbaF7
	 stDKsiZj+CMkLOdTUXU91BY85uXqKk2wmafMJc9t/oWGNvU/EH4KF94fxAJJ3natEzyvO
	 0ilenpXEB15r3HFW8a7MCCxfF6uskAGHVQu81FRZRcK1qHA3O+ppEvKENAE4FzMlussa0
	 bZbjyxV5++KDkI73wYNDLjnvVpwTaTeSkto73Qg5t/MgQDgHNuiczQ608gSwQp44RiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=z+suh7rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DE0606A320;
	Wed,  9 Dec 2026 05:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=z+suh7rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAE121F00936;
	Wed,  9 Dec 2026 05:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795082;
	bh=+p313Ent2RR6hOmnjbTJgoRwIDcmWP5y/haKGVEhH6U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=z+suh7rx+jw1AbXWpy6D2U+BCkXyDy4Eye4kRtFISKT6J+8G8wIkuOX3UiKriWSYr
	 AeU503Ro01iYvI5K8joiWrRkmdYVN74GPRFaNCKHhy60MRldvsD95VMTB7xABLw62m
	 jw8Eo0e4DTNgAhs1lrIA1VFb2KhNyBoaP8uS+Nqg=
Date: Tue, 08 Dec 2026 21:44:42 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,stable@vger.kernel.org,
	sarthak.sharma@arm.com,pfalcato@suse.de,osalvador@suse.de,
	muchun.song@linux.dev,ljs@kernel.org,liam@infradead.org,jannh@google.com,
	david@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org,
	josef@toxicpanda.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105-b4-mremap-pre-split-v3-1-f8789de76849@toxicpanda.com>
References: <20261105-b4-mremap-pre-split-v3-1-f8789de76849@toxicpanda.com>
Subject: [merged mm-stable] mm-mremap-fix-hugetlb-reservation-leak-on-partial-move.patch removed from -mm tree
Message-Id: <20261209054442.AAE121F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mremap: fix hugetlb reservation leak on partial move
has been removed from the -mm tree.  Its filename was
     mm-mremap-fix-hugetlb-reservation-leak-on-partial-move.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Josef Bacik <josef@toxicpanda.com>
Subject: mm/mremap: fix hugetlb reservation leak on partial move
Date: Thu, 05 Nov 2026 14:02:03 +0000

Patch series "mm/mremap: fix accounting on a partial move", v3.

This fixes a hugetlb reservation leak and two Committed_AS bugs in
mremap().

If you move part of a private hugetlb mapping we take the reservation map
away from the whole old VMA before the part that's moving is split off, so
the parts that stay never give their reservations back.  The first patch
splits hugetlb VMAs ahead of the move, the way Lorenzo did for the mlock()
+ MREMAP_DONTUNMAP case, and it's tagged for stable.  The second is a
selftest for it.

The next two fix the accounting for when the unmap at the end of a move
fails, we either charged memory that was never accounted or lost track of
the charge for the whole VMA.  There's also a test for an old size of 0,
which nothing covered.

Everything that isn't hugetlb still splits at the end of the move.


This patch (of 5):

Moving a part of a private hugetlb mapping with mremap() leaks the huge
page reservations of the parts that stay.  They are not returned when the
mapping is unmapped, when the process exits or when the pool is resized.

fixup_hugetlb_reservations() takes the reservation map away from the old
VMA while that VMA still spans its whole range, because the moved part is
only split off by the unmap at the end of the move.  hugetlb_vm_op_close()
then finds no map in the parts that remain and returns nothing for them:

    mmap() of 4 pages, MAP_PRIVATE | MAP_HUGETLB    HugePages_Rsvd: 4
    mremap() of the second page to a new address    HugePages_Rsvd: 4
    munmap() of all of it                           HugePages_Rsvd: 3

The source is unmapped in this case, so the number of VMAs ends up where
it did before and the check against sysctl_max_map_count stays as it is.

Fix by splitting a hugetlb VMA in prep_move_vma() before a part of it is
moved, as commit 597e4b9ab48a ("mm/mremap: fix locked_vm leak by splitting
VMA for MREMAP_DONTUNMAP") does for an mlock()'d VMA.  A backport needs
that commit, which is tagged for stable itself.

Link: https://lore.kernel.org/20261105-b4-mremap-pre-split-v3-0-f8789de76849@toxicpanda.com
Link: https://patch.msgid.link/20261105-b4-mremap-pre-split-v3-1-f8789de76849@toxicpanda.com
Fixes: 550a7d60bd5e ("mm, hugepages: add mremap() support for hugepage backed vma")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  https://lore.kernel.org/20261105185943.3d6f4b34fbdbba8599bc7360@linux-foundation.org
Cc: Liam R. Howlett <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: <stable@vger.kernel.org>

 mm/mremap.c |   27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

--- a/mm/mremap.c~mm-mremap-fix-hugetlb-reservation-leak-on-partial-move
+++ a/mm/mremap.c
@@ -1023,7 +1023,7 @@ static void vrm_stat_account(struct vma_
 }
 
 static bool __check_map_count_against_split(struct mm_struct *mm,
-					    bool pre_split,
+					    bool source_stays,
 					    bool before_unmaps)
 {
 	const int sys_map_count = get_sysctl_max_map_count();
@@ -1077,14 +1077,14 @@ static bool __check_map_count_against_sp
 	 */
 	map_count += 2;
 
-	/* If pre-split, the -1 observed above doesn't apply. */
-	if (pre_split)
+	/* If the split off source stays, the -1 observed above doesn't apply. */
+	if (source_stays)
 		map_count++;
 
 	return map_count <= sys_map_count;
 }
 
-static bool needs_pre_split(struct vma_remap_struct *vrm)
+static bool split_source_stays(struct vma_remap_struct *vrm)
 {
 	/*
 	 * An MREMAP_DONTUNMAP of a mlock()'d VMA needs to unlock the
@@ -1094,11 +1094,23 @@ static bool needs_pre_split(struct vma_r
 		vma_test(vrm->vma, VMA_LOCKED_BIT);
 }
 
+static bool needs_pre_split(struct vma_remap_struct *vrm)
+{
+	/*
+	 * fixup_hugetlb_reservations() takes the reservations away from the
+	 * source VMA.  The parts of it that do not move have to keep theirs.
+	 */
+	if (vma_is_hugetlb(vrm->vma))
+		return true;
+
+	return split_source_stays(vrm);
+}
+
 /* Do we violate the map count limit if we split VMAs when moving the VMA? */
 static bool check_map_count_against_split(struct vma_remap_struct *vrm)
 {
 	return __check_map_count_against_split(current->mm,
-		needs_pre_split(vrm), /*before_unmaps=*/false);
+		split_source_stays(vrm), /*before_unmaps=*/false);
 }
 
 /* Do we violate the map count limit if we split VMAs prior to early unmaps? */
@@ -1147,10 +1159,7 @@ static unsigned long prep_move_vma(struc
 	if (err)
 		return err;
 
-	/*
-	 * To account mlock()'d pages correctly in the MREMAP_DONTUNMAP
-	 * case perform any split ahead of time for an mlock()'d VMA.
-	 */
+	/* Perform any split ahead of time if the source VMA has to be distinct. */
 	if (needs_pre_split(vrm)) {
 		VMA_ITERATOR(vmi, vma->vm_mm, old_addr);
 
_

Patches currently in -mm which might be from josef@toxicpanda.com are

mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks.patch

