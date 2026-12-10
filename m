Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942341;
	b=bY0P0Zj6XOjg1ffQPeERKh8j9v/amGW+u2AlKC+f8+DJVjlcCNcnRc1lpkf8wjKlMmdE
	 nH8KdGB8vdYnUc+TMrUj2ulu/s1mblZ7tnHMpHkQpzIhEQ7z9vs9sO6Fy+LJI44cz1FMw
	 kIdKrYK2OtPq0GoZjdYaVKfTUqhJda0pSJDlUThn9v4/rS9JV3IIOtacJMx2sgoV6TFvd
	 YzNvLAYLo0x0yY14aV7RNwQAlKozYe40hYLm2kdE+yuSWo0tY/8+4vRqofzNZq+A5IJVb
	 S+iRfF1irOQf85ORijEk1A1ebNW3IRmPWmXVDz5EuVdlGHawoiskFGivjzua5bC7b5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942341;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fEGf0oV+dh7os/XY4eOBN3p6iZvW+E3OgzD+bvvbjC8=;
	b=KBkeqDZSlDPulmQyca6da9y10eqGhROkwD2T74RFALb5Pr/hL7Rkq3u1vw7Gdb2ILEHf
	 W7uvhw018smJv2XuPMR4zXIMDS/9gYfr/thUgMSXmdvO3kdVHLbgxJANCO1SkROTJ1YbY
	 9DLXPK1sff9lEx88QUhLPlh+i+fbywK0xmZFiKn921ByDPmM4yMUdtn0sgilTmy4o8rxm
	 QficqHr6t7lXnv7cGbm7+4UYGZ6xu6WeGeLVSoE2HytjlUPw1B4hXDLDMLQz3L56108lB
	 NpHas6VKBptT+dW2MEtPpvF6taBCMS6e6B3Wb5rN+oeejmyg55mR70o9GPtZ+J8p62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wHPxN92t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E87606A31A;
	Thu, 10 Dec 2026 22:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wHPxN92t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A50F1F0092B;
	Thu, 10 Dec 2026 22:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942341;
	bh=fEGf0oV+dh7os/XY4eOBN3p6iZvW+E3OgzD+bvvbjC8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wHPxN92t/azqXiTHoYZEKeXGZAKqzZH85tVEosK4lhySJ+0xi+U8Luv2Umx5jGcsl
	 5S1Hafc7+cPz/Tk6TYNVwBcJWO3r0ggbUvj0gve89T4g1WJgaQpzZXWUMBbrtUn4Wp
	 YZ01DsemsSVAxcmzBE3aLNmyZOgzcv+GHy6aEAKQ=
Date: Thu, 10 Dec 2026 14:39:01 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,tz2294@columbia.edu,
	surenb@google.com,stable@vger.kernel.org,shuah@kernel.org,rppt@kernel.org,
	mhocko@suse.com,liam@infradead.org,jannh@google.com,david@kernel.org,
	ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113-disallow-uffd-guard-install-v2-1-9d0063c70542@kernel.org>
References: <20261113-disallow-uffd-guard-install-v2-1-9d0063c70542@kernel.org>
Subject: [merged mm-stable] mm-madvise-zap-markers-from-guard-regions.patch removed from -mm tree
Message-Id: <20261210223901.7A50F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/madvise: zap markers from guard regions
has been removed from the -mm tree.  Its filename was
     mm-madvise-zap-markers-from-guard-regions.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm/madvise: zap markers from guard regions
Date: Fri, 13 Nov 2026 21:04:45 +0000

In order to establish guard regions, guard markers are installed in the
page tables of a mapped VMA.

However, problems arise when one tries to combine this with registering a
VMA for userfaultfd, as such operations may themselves need to install page
table markers such as uffd-wp.

When the installation is attempted the guard marker prevents these markers
being applied, which can lead to unexpected results (especially if the
guard regions are later removed.)

This is especially problematic because guard region installation causes the
regions to be zapped first, meaning that the removal of userfaultfd-tracked
ranges will not be logged in this case.

Additionally, the uffd-wp page table marker will be propagated regardless
for file-backed mappings as the zap being performed does not clear these
markers.

This is problematic, as it can cause repeated failure to install guard
markers resulting in an infinite loop.

Therefore, update guard region installation to invoke the zap with the
ZAP_FLAG_DROP_MARKER flag applied.

Both before and after this change, uffd remove events will not trigger on
guard region installation, nor will write protect state be propagated after
guard region removal.

This makes sense as conceptually, guard regions mark a part of a VMA as
effectively unmapped at the page table level, and removing the markers is
like mapping the VMA again, over which operation uffd markers would in any
case be lost.

A survey of open source users indicates nobody is relying on installing
guard regions in uffd-armed VMAs. Software including glibc, android,
tcmalloc and CRIU were checked.

This change means that any already established guard regions are removed on
zap. These will be overwritten with the newly installed guard markers on
success.

However, if this fails for some reason (fatal signal likely the only
reasonable cause), guard regions may remain removed, and concurrent faults
may succeed in the interim in the range.

Since the installation failing guarantees nothing about the range being
installed into, and since success overwrites with guard markers, this isn't
an issue.

Since MADV_DONTNEED does something similar, abstract the zapping to
zap_range() and call it from both places.

Link: https://patch.msgid.link/20261113-disallow-uffd-guard-install-v2-1-9d0063c70542@kernel.org
Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Tal Zussman <tz2294@columbia.edu>
Closes: https://lore.kernel.org/all/20261111-uffd-state-fixes-v1-9-00713d368976@columbia.edu/
Closes: https://lore.kernel.org/all/20261111-uffd-state-fixes-v1-10-00713d368976@columbia.edu/
Closes: https://lore.kernel.org/all/20261111-uffd-state-fixes-v1-11-00713d368976@columbia.edu/
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Tal Zussman <tz2294@columbia.edu>
Tested-by: Tal Zussman <tz2294@columbia.edu>
  Link: https://lore.kernel.org/8092de9e-3146-4fe7-a235-01ea8efab08c@columbia.edu
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/madvise.c |   28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

--- a/mm/madvise.c~mm-madvise-zap-markers-from-guard-regions
+++ a/mm/madvise.c
@@ -853,6 +853,19 @@ static int madvise_free_single_vma(struc
 	return 0;
 }
 
+static void zap_range(struct madvise_behavior *madv_behavior,
+		zap_flags_t flags)
+{
+	const struct madvise_behavior_range *range = &madv_behavior->range;
+	struct zap_details details = {
+		.reclaim_pt = true,
+		.zap_flags = flags,
+	};
+
+	zap_vma_range_batched(madv_behavior->tlb, madv_behavior->vma,
+			      range->start, range->end - range->start, &details);
+}
+
 /*
  * Application no longer needs these pages.  If the pages are dirty,
  * it's OK to just throw them away.  The app will be more careful about
@@ -875,13 +888,7 @@ static int madvise_free_single_vma(struc
 static long madvise_dontneed_single_vma(struct madvise_behavior *madv_behavior)
 
 {
-	struct madvise_behavior_range *range = &madv_behavior->range;
-	struct zap_details details = {
-		.reclaim_pt = true,
-	};
-
-	zap_vma_range_batched(madv_behavior->tlb, madv_behavior->vma,
-			      range->start, range->end - range->start, &details);
+	zap_range(madv_behavior, 0);
 	return 0;
 }
 
@@ -1220,9 +1227,11 @@ static long madvise_guard_install(struct
 
 		/*
 		 * OK some of the range have non-guard pages mapped, zap
-		 * them. This leaves existing guard pages in place.
+		 * them. This also drops any PTE markers in the range,
+		 * including existing guard markers, which we reinstall on
+		 * the next attempt.
 		 */
-		zap_vma_range(vma, range->start, range->end - range->start);
+		zap_range(madv_behavior, ZAP_FLAG_DROP_MARKER);
 	}
 
 	/*
@@ -1848,6 +1857,7 @@ static bool madvise_batch_tlb_flush(int
 	case MADV_DONTNEED:
 	case MADV_DONTNEED_LOCKED:
 	case MADV_FREE:
+	case MADV_GUARD_INSTALL:
 		return true;
 	default:
 		return false;
_

Patches currently in -mm which might be from ljs@kernel.org are

coda-never-point-a-files-f_mapping-at-a-containers-mapping.patch
fs-proc-task_mmu-write-protect-only-with-ptrace-attach.patch
mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch
mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch
percpu-fix-contig-hints-that-are-too-low.patch
percpu-search-the-whole-reserved-chunk.patch
mm-filemap-convert-fault-and-readahead-logic-to-use-vma_flags_t.patch
mm-madvise-convert-madvise_vma_behavior-to-use-vma_flags_t.patch
mm-convert-miscellaneous-vma-flag-tests-to-use-vma_flags_t.patch
fs-proc-task_mmu-convert-vma-flag-tests-to-use-vma_flags_t.patch
fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch
uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch
perf-convert-vma-flag-tests-to-use-vma_flags_t.patch
apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch
ima-convert-vma-flag-tests-to-use-vma_flags_t.patch
ipe-convert-vma-flag-tests-to-use-vma_flags_t.patch

