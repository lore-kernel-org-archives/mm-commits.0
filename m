Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795081;
	b=5U0t1cUkhEiOfJOq1e7FW+wCK/h6lvnOhIOuwhmxT3nZgkv7Q6nv1vTEzaUOpzJUnhXn
	 BVkX2mmywJsOJPSyh1s2nd6urWt1LzfmV1TnzICSjtEE0azh0KZbxy8OeepSDXbZntM4f
	 Q43bIvnf0/brIue8Ro8BLDiuX7iHTjhatgjnKuP5D1zU6X1OIkYqddD2ZFBidwVKljAet
	 Sm8YeluBQCQbbFqrVCaziqPP59vg9sTbiF0Yc+y71unUlPeOLZC/JSB7V3mAIbVfY+zUT
	 5K9LSoEWd/yGn6zxLVU1sd5jTEHZQZeYZ9rUKA4Sl4+gQxU8kijzzhRqgBhHCYBXrTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795081;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=3i4+d6msX0bOC6n/id+fkszkhv8Vtw3f5vsKJjUzjmk=;
	b=Usjc4/mpb3diVi+Bdr6uTOEtMZj1RsiJmmZKVrJy+i3DFZIxdcWDs05YsKYXsk7iUFkS
	 pPbYrOfwhpAIQfFqewiBdCVWB/0DhuqYkIYsjV19l3rFt6+bm132qzfbRE+sVZ6zEeSuH
	 wGFbnJzLVKdt/uGF+DK/m4qXZ2tOxfBGeXA11aUjNgas0eIUzS1emybLu3rjICBzxmuGL
	 q2Ab7aLKKVjhJUyaqsVHh3EST+Vz9b/scvSEbayN2VisIY6xKA+AgFU1qgBVTNr7udiIJ
	 roEfhwOthnlZX45ph2mH6+2aiR47AUxfJd2ZFrIm4TfleSQLzCVTQLGr15w00AUMzvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EqxR6cMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA206606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EqxR6cMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E921F0092B;
	Wed,  9 Dec 2026 05:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795081;
	bh=3i4+d6msX0bOC6n/id+fkszkhv8Vtw3f5vsKJjUzjmk=;
	h=Date:To:From:Subject;
	b=EqxR6cMz25ovj9+nk0UXaIgrdIlpRqZH7Mmhbq6FoPQoMF0AYTk9TsFKKvwLivbPb
	 WWfO7b9hug5/Iz3WEbsbta9qMcacxrtuFExJ6DwnNe1jhZpKrroUatJp2HTpe5V2Iz
	 se0kLQADsQhAgstRmuebRqz9z8uQxkblF+d1m9gc=
Date: Tue, 08 Dec 2026 21:44:41 -0800
To: mm-commits@vger.kernel.org,shivankg@amd.com,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,BouziguesAlexis@JohnDeere.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] mm-nommu-set-mmf_oom_skip-in-exit_mmap.patch removed from -mm tree
Message-Id: <20261209054441.72E921F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: nommu: set MMF_OOM_SKIP in exit_mmap()
has been removed from the -mm tree.  Its filename was
     mm-nommu-set-mmf_oom_skip-in-exit_mmap.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>
Subject: mm: nommu: set MMF_OOM_SKIP in exit_mmap()
Date: Tue, 13 Oct 2026 17:56:19 -0500

On NOMMU, continued memory pressure can leave a parent livelocked in an
allocation after its child has been OOM-killed and has exited.  The child
has already freed its mappings, but until the parent collects it with
waitpid(), it remains visible to the OOM killer as an existing victim. 
The OOM killer consequently defers selecting another victim, and the
allocator keeps retrying without making progress.  A parent allocating
before waiting for its child can therefore prevent the very waitpid()
needed to end the retry loop.

This was encountered while running a benchmark to measure memory
reductions and reproduced with a small /init program on v7.3-rc7 under
qemu-system-arm.  It has only been observed in benchmarks, not reported in
a deployed application.  The relevant sequence is a parent allocating
before collecting an exited child while memory pressure persists; freeing
the child's memory alone need not relieve that pressure.

Commit 212925802454 ("mm: oom: let oom_reap_task and exit_mmap run
concurrently") moved setting MMF_OOM_SKIP from the shared __mmput() into
the MMU-only exit_mmap().  Losing the flag on NOMMU was a side effect: the
problem is that an exited OOM victim is no longer hidden from the OOM
killer, not coordination with the OOM reaper.  The OOM reaper is not built
on NOMMU.  Here, collecting the child means waitpid().

Set MMF_OOM_SKIP in the NOMMU exit_mmap() after the last delete_vma(),
when the mappings have been freed.  This restores the previous NOMMU
behavior and allows the OOM killer to consider another victim instead of
waiting for an exited one.  It does not provide a general forward progress
guarantee for the inherently fragile NOMMU OOM handling.

[akpm@linux-foundation.org: chagelog updates per Michel]
Link: https://lore.kernel.org/20261013-fix-nommu-exit-mmap-oom-skip-v1-1-cb957cdbfcc3@JohnDeere.com
Link: https://lore.kernel.org/BY3PR05MB82607AF910C023253C48CD26A09D2@BY3PR05MB8260.namprd05.prod.outlook.com
Fixes: 212925802454 ("mm: oom: let oom_reap_task and exit_mmap run concurrently")
Signed-off-by: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Michal Hocko <mhocko@suse.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: "Garg, Shivank" <shivankg@amd.com>

 mm/nommu.c |    1 +
 1 file changed, 1 insertion(+)

--- a/mm/nommu.c~mm-nommu-set-mmf_oom_skip-in-exit_mmap
+++ a/mm/nommu.c
@@ -1555,6 +1555,7 @@ void exit_mmap(struct mm_struct *mm)
 		delete_vma(mm, vma);
 		cond_resched();
 	}
+	mm_flags_set(MMF_OOM_SKIP, mm);
 	__mt_destroy(&mm->mm_mt);
 	mmap_write_unlock(mm);
 }
_

Patches currently in -mm which might be from BouziguesAlexis@JohnDeere.com are


