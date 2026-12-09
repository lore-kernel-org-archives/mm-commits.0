Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795086;
	b=l3EFdros9Ittkx+ncEk4dicLt7YfzN1Es5D0GpuMDiUE9koYrvxYLQG38tkbnGLFMB53
	 KoVwTlDcvKOYp+BHgK11y0oXHn9aPz7aKzba6kXdMapEQga6FqIgCRYt1+oU5RbQYEwfA
	 AxIw6pl7/GHG2/tUnBosEFh3oakBLYTjoHm2UxW46JLnRBpN+cBf3UXdlTJcFzAJ8g0ca
	 01A6/8Rn9XxYhIgI5cK6hRtI6Wr86O1wAlEo2PPIWygV91IgeazDfpD1QXhV8Am6ItDnr
	 RIO30AZNSvz1P6Z1HFfFZ+LBghum+XiCozHvZnEaEG5nfP3gDXFPnKqidBzusYU1mVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795086;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BCJj1Jg+nFWm98KHp+pT+OhUqEu/iyBd5eJZL2jpnuk=;
	b=r/WNRO+3uqn/pxFObxrAbDPBInwiAzSNYu5gN3enJYUcBPNu4TtVClBSTG6khLmhzKFa
	 k5i/mMUWTiAMT7/CvS/UypfIra79wK0uPuXKIqaidJuL/SO3ax4USCZ9BbRZgBNzk+BN6
	 q2Vrkzemcd7cKvaN4eAtgmdyWyOkd30xJEae0vJHxg0GBZWM6/aU//6IKJoHouCpJSs8z
	 jA05Isyn/nzlMFwI/zYau1veDfehP0cjIKOz9APiij959E+5NccuuJK1DyVwzO/u69jsd
	 YDiQtOET2tqMI41kttTRcIpkVCeQhEWxQlgAW6idM+3TPTQYnBmpnPb+OADUZNeMRiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PythHdq2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7604A606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PythHdq2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 403CD1F0092B;
	Wed,  9 Dec 2026 05:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795086;
	bh=BCJj1Jg+nFWm98KHp+pT+OhUqEu/iyBd5eJZL2jpnuk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=PythHdq2nlvV9Y5rwYaYf93hUQuC5dFu/nMxIC71vDI885sSkACnb1v+70sgXAd/9
	 RiXfQJXFN8onD+zoxYiu4xSCL2MhWqi9c6zkI+gGGn+7kb56wBRfrVUwYKRYTXhEWN
	 d8qezgwLOMTA92cvd7Y0rMp6pGX/naDjjXGy/fmg=
Date: Tue, 08 Dec 2026 21:44:45 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sarthak.sharma@arm.com,
	pfalcato@suse.de,osalvador@suse.de,muchun.song@linux.dev,ljs@kernel.org,
	liam@infradead.org,jannh@google.com,david@kernel.org,azpijr@gmail.com,
	akpm@linux-foundation.org,josef@toxicpanda.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105-b4-mremap-pre-split-v3-4-f8789de76849@toxicpanda.com>
References: <20261105-b4-mremap-pre-split-v3-4-f8789de76849@toxicpanda.com>
Subject: [merged mm-stable] mm-mremap-restore-vma_account_bit-if-the-unmap-fails.patch removed from -mm tree
Message-Id: <20261209054446.403CD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mremap: restore VMA_ACCOUNT_BIT if the unmap fails
has been removed from the -mm tree.  Its filename was
     mm-mremap-restore-vma_account_bit-if-the-unmap-fails.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Josef Bacik <josef@toxicpanda.com>
Subject: mm/mremap: restore VMA_ACCOUNT_BIT if the unmap fails
Date: Thu, 05 Nov 2026 14:02:06 +0000

If the unmap at the end of an mremap() move fails, the source VMA stays
without VMA_ACCOUNT_BIT.  Neither munmap() nor exit_mmap() uncharges it
then, so the charge for all of its pages stays in vm_committed_as after
the process is gone.

unmap_source_vma() clears the flag on the whole source VMA before the
unmap and sets it again on the remaining parts afterwards, but its error
path returns without doing so.

This was reproduced with fault injection: each failure on an anonymous
mapping left Committed_AS higher by the size of the whole VMA after
everything was unmapped.

Fix by setting the flag again on everything in the range of the original
VMA, on both paths, with a new helper.  A failed unmap may have split the
VMA already, so the helper walks the range.

Link: https://patch.msgid.link/20261105-b4-mremap-pre-split-v3-4-f8789de76849@toxicpanda.com
Fixes: 51df7bcb6151 ("mm/mremap: account memory on do_munmap() failure")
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

 mm/mremap.c |   41 +++++++++++++++++++----------------------
 1 file changed, 19 insertions(+), 22 deletions(-)

--- a/mm/mremap.c~mm-mremap-restore-vma_account_bit-if-the-unmap-fails
+++ a/mm/mremap.c
@@ -1174,6 +1174,19 @@ static unsigned long prep_move_vma(struc
 	return 0;
 }
 
+/* Set VMA_ACCOUNT_BIT on all VMAs in the range [start, end). */
+static void vma_range_set_account(struct vma_iterator *vmi,
+				  unsigned long start, unsigned long end)
+{
+	struct vm_area_struct *vma;
+
+	vma_iter_set(vmi, start);
+	for_each_vma_range(*vmi, vma, end) {
+		vma_start_write(vma);
+		vma_set_flags(vma, VMA_ACCOUNT_BIT);
+	}
+}
+
 /*
  * Unmap source VMA for VMA move, turning it from a copy to a move, being
  * careful to ensure we do not underflow memory account while doing so if an
@@ -1231,8 +1244,10 @@ static void unmap_source_vma(struct vma_
 	vrm->vmi_needs_invalidate = true;
 	if (err) {
 		/* OOM: unable to split vma, just get accounts right */
-		if (accountable_move)
+		if (accountable_move) {
 			vm_acct_memory(len >> PAGE_SHIFT);
+			vma_range_set_account(&vmi, vm_start, vm_end);
+		}
 		return;
 	}
 
@@ -1256,28 +1271,10 @@ static void unmap_source_vma(struct vma_
 	 * | A |     | B |
 	 * |---|     |---|
 	 *
-	 * The VMI is still pointing at addr, so vma_prev() will give us A, and
-	 * a subsequent or lone vma_next() will give as B.
-	 *
-	 * do_vmi_munmap() will have restored the VMI back to addr.
+	 * So reinstate the flag on whatever is left of the range.
 	 */
-	if (accountable_move) {
-		unsigned long end = addr + len;
-
-		if (vm_start < addr) {
-			struct vm_area_struct *prev = vma_prev(&vmi);
-
-			vma_start_write(prev);
-			vma_set_flags(prev, VMA_ACCOUNT_BIT);
-		}
-
-		if (vm_end > end) {
-			struct vm_area_struct *next = vma_next(&vmi);
-
-			vma_start_write(next);
-			vma_set_flags(next, VMA_ACCOUNT_BIT);
-		}
-	}
+	if (accountable_move)
+		vma_range_set_account(&vmi, vm_start, vm_end);
 }
 
 /*
_

Patches currently in -mm which might be from josef@toxicpanda.com are

mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks.patch

