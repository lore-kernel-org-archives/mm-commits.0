Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355639;
	b=1FCwLgQ51vLTs16TssaBGwhMXEQ/HKBakpX925AmkWv7XgEsDXnzMQn4/G/eC6eWMX+u
	 4okiroD/dnnR0mUVNd4fMy0FO0vSfCYvnZn280KQQp2VRf5RwGsJPxN0/gcZSgAND6Frr
	 acwUu4KhbL3dJ+ExlZr9Ld8tJ+KkKitJE/PmyWFB6gl9NNIjgr4T3nXOUoidsI2qTdgb6
	 9mPJS+qzSovZRqw4YW5wA5+//I7PrTwUE1nHAzCmtWFNyiv7+JH5pi5TNAperh+8osnh9
	 JHmERLvTKBoMlfumH+jQ5RO8zq3v9AE+VQE4Rp/vMoyKBj2bBwCWVsNjh9SX/ZEOlcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355639;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=g5y/gBrkTQ1vPeUC6qUuwMNmETKfH1C50dE8SjL4rLA=;
	b=Oay1ugVNLKZYMtnEzEJbv3z54NiQIkbI6TP09GPQBG/enVx4uwMQdyHlB31PsZLcfCbR
	 uAY9WnUo5XUuwfhqayeWi6tBT2IM4finQw9yFNJ+BF1s6rXsvpvWiavZBfxA3nyuwUS3A
	 drogx1tSlRYvnZoKSUWh4beMUaxdJAOViTQyPPf2z7tO8zwEyeBn0b+f5w3n8I8LqJIpx
	 tmFBzYmG879xUS53bIxNm4XNK2QRMUzhRzGl9Z+5MhnWInzg3dqtJKTpQHy3yL3lzcsxe
	 yZ9lFrR2QC4W71QWPvweQr+anHZjYqWhBZmSYvYqpbUVkMIT1UFFP6aix77oecyhr4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cZHyFyB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A16606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 17:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cZHyFyB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC1F1F00936;
	Tue, 15 Dec 2026 17:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797355638;
	bh=g5y/gBrkTQ1vPeUC6qUuwMNmETKfH1C50dE8SjL4rLA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=cZHyFyB+BekUTS6hhUi6Y/+ZArAXNJG3ol293z4fTL3TRsZICigMXt7cX5gqM0zKu
	 FKIzsdmvQY2oedeuaNksKf0aIJWWWSPpxnen8HMCF35yzXAaUmMyzMEY6/slGXvj7m
	 ctw72MwZEDmwYkRp78+PACQjpCpeuyTulGDiIXq0=
Date: Tue, 15 Dec 2026 09:27:17 -0800
To: mm-commits@vger.kernel.org,rientjes@google.com,paulmck@kernel.org,
	mason@kernel.org,ljs@kernel.org,hannes@cmpxchg.org,david@kernel.org,
	bgardon@google.com,mhocko@suse.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214134257.37706-1-mhocko@kernel.org>
References: <20261214134257.37706-1-mhocko@kernel.org>
Subject: [obsolete] mm-oom-move-mmf_oom_skip-after-page-table-releasing-in-exit_mmap.patch removed from -mm tree
Message-Id: <20261215172718.2EC1F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
has been removed from the -mm tree.  Its filename was
     mm-oom-move-mmf_oom_skip-after-page-table-releasing-in-exit_mmap.patch

This patch was dropped because it is obsolete

------------------------------------------------------
From: Michal Hocko <mhocko@suse.com>
Subject: mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
Date: Mon, 14 Dec 2026 14:42:57 +0100

OOM victim could have consumed quite a lot of memory through page tables
and those are currently released after we set MMF_OOM_SKIP in the
exit_mmap path.  If the memory consumed through the address space is not
sufficient to recover from the OOM (e.g.  most of it is shared memory
etc.) then we could go after another oom victim even though page tables
could have released enough memory to prevent from that.

Move MMF_OOM_SKIP in exit_mmap path after page tables freeing to capture
as much memory as possible to be released.  We need to wait for RCU
callbacks to see that memory freed.

In order to prevent oom reaper or process_mrelease to stumble over freed
page tables they are checking MMF_OOM_SKIP under mmap_lock for read which
is synchronized with MMF_OOM_SKIP set under exclusive lock after page
tables are freed.

The move is safe from the forward progress POV too because oom_reaper will
run concurrently in case the exit path gets stuck and also if RCU
callbacks are not making forward progress for whatever reason and it will
bail out by setting MMF_OOM_SKIP.  Up until exit_mmap takes the exclusive
mmap_lock they will cooperate in releasing the address space.  We are
going to see less memory freed by the oom reaper because it cannot tear
down page tables directly but that should be acceptable.  Please note that
the reaper execution is delayed so the freeing should be typically done
the exit path.

Link: https://patch.msgid.link/20261214134257.37706-1-mhocko@kernel.org
Signed-off-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>
Cc: Ben Gardon <bgardon@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Paul E. McKenney <paulmck@kernel.org>

 mm/mmap.c |   18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

--- a/mm/mmap.c~mm-oom-move-mmf_oom_skip-after-page-table-releasing-in-exit_mmap
+++ a/mm/mmap.c
@@ -1314,19 +1314,11 @@ void exit_mmap(struct mm_struct *mm)
 	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
 	unmap_vmas(&tlb, &unmap);
 
-	/*
-	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
-	 * killer will only skip this mm if it's already freed all it can.
-	 */
+	/* Free batched pages during unmap_vmas ASAP for oom victims */
 	if (mm_is_oom_victim(mm))
 		tlb_flush_mmu(&tlb);
 	mmap_read_unlock(mm);
 
-	/*
-	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
-	 * because the memory has been already unmapped.
-	 */
-	mm_flags_set(MMF_OOM_SKIP, mm);
 	mmap_write_lock(mm);
 	unmap.mm_wr_locked = true;
 	mt_clear_in_rcu(&mm->mm_mt);
@@ -1335,6 +1327,14 @@ void exit_mmap(struct mm_struct *mm)
 	tlb_finish_mmu(&tlb);
 
 	/*
+	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
+	 * killer will only skip this mm if it's already freed all it can.
+	 */
+	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
+		rcu_barrier();
+	mm_flags_set(MMF_OOM_SKIP, mm);
+
+	/*
 	 * Walk the list again, actually closing and freeing it, with preemption
 	 * enabled, without holding any MM locks besides the unreachable
 	 * mmap_write_lock.
_

Patches currently in -mm which might be from mhocko@suse.com are


