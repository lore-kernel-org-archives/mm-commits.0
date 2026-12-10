Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942327;
	b=ELStTTP95oalZ27vDQFeq00DnPovgYf2XYs4QXZtnSj9DHO1QXaej7ZWNo8yf8BCVOcl
	 y0SjsNpLLKSNZBhz96+/rUaRr7JK8CL2m6V2ss2wcUH2VL3GX43fp29qAmIH73DTvuZMB
	 O1OHPLRpUiiPvT8S+v52oxjEAOdbgPo+JuU6/kqEmLCQcGB5ZOQdCGy12E+W2fsTSrc6b
	 pUAj3Q4tvQ/02VHZ094U921K2y58hNRdvkbrZ4bW05LgVw06g1wN1DZdRRUOXh9qoJLv0
	 OQQGcU9Y1P7TCQdfVFXiUyCFTJJO0Wh534LjJ/XcCuoYFbDv+C2TMFbrrTomc4l0N2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942327;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FfTJNJ0oDK+p9MocRA3pBiuB9q7nj5idY7FglCgRCSE=;
	b=em7kGdtsBBcDWARKZ7p5IM8xcKTAReW3GlUz4QkmqP4u3f/MJFIdiojkELuIzqmck4ER
	 2IwCKlAm/patewKFyoHTD0mFYN+gC+zgoW6zl83fppEZlLQ480kQ+IhLz4Kx4KAkzCdl8
	 oQ1aD9mYBDhroP7LexWwrVe12oa4Ff8UFeAB22XKft30aEcYcGFO8AAEk2hErX2irieTc
	 KVfTpc3cwQtr734FLRIC2E89dFjqah3h/t2RsxV+vYaJyE/dKQRLvy8aEOBTQnv2HveG/
	 V3rMrsdxh544O+XZdOGfl2Sute3CNNfoO2YMiDGRhrgSbivsLhQYoMjK6tzT/Ch8J7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="EW/cQ3xC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED6E606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EW/cQ3xC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6D361F0092B;
	Thu, 10 Dec 2026 22:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942326;
	bh=FfTJNJ0oDK+p9MocRA3pBiuB9q7nj5idY7FglCgRCSE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EW/cQ3xC+iPGPiL79wNzQGjHoSArP92Jwinj/a8CT77Qy5qfQ8hguM56TJzi6lCEq
	 GOwTQ/39l0CEoucUIgYcXqnmYr+IBFrWu/VlFWjuYO3GQyw3J0ML5qDM30372zpFIp
	 KZsDNMCVb4zltKVlpVPovAcvx6HO0zboKqyy6VQs=
Date: Thu, 10 Dec 2026 14:38:46 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shakeel.butt@linux.dev,liam@infradead.org,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261110-tame-vma-asserts-v1-3-be293ff499a7@kernel.org>
References: <20261110-tame-vma-asserts-v1-3-be293ff499a7@kernel.org>
Subject: [merged mm-stable] mm-convert-warn_on_onces-to-vm_warn_on_once-in-vma-lock-code.patch removed from -mm tree
Message-Id: <20261210223846.C6D361F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: convert WARN_ON_ONCE()'s to VM_WARN_ON_ONCE() in VMA lock code
has been removed from the -mm tree.  Its filename was
     mm-convert-warn_on_onces-to-vm_warn_on_once-in-vma-lock-code.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm: convert WARN_ON_ONCE()'s to VM_WARN_ON_ONCE() in VMA lock code
Date: Tue, 10 Nov 2026 16:57:45 +0000

Now that VMA assertions are predicated on CONFIG_DEBUG_VM, it makes sense
to convert existing unconditional WARN_ON_ONCE()'s in VMA lock code to
VM_WARN_ON_ONCE()'s.

These are asserting programmatic invariants which are in most other cases
asserted using VM_WARN_ON_ONCE(), and there is simply no need for these to
be unconditionally checked, so no longer do so.

Link: https://patch.msgid.link/20261110-tame-vma-asserts-v1-3-be293ff499a7@kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>

 mm/mmap_lock.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/mm/mmap_lock.c~mm-convert-warn_on_onces-to-vm_warn_on_once-in-vma-lock-code
+++ a/mm/mmap_lock.c
@@ -146,7 +146,7 @@ int __vma_start_write(struct vm_area_str
 
 	err = __vma_start_exclude_readers(&ves);
 	if (err) {
-		WARN_ON_ONCE(ves.detached);
+		VM_WARN_ON_ONCE(ves.detached);
 		return err;
 	}
 
@@ -161,7 +161,7 @@ int __vma_start_write(struct vm_area_str
 	if (ves.exclusive) {
 		__vma_end_exclude_readers(&ves);
 		/* VMA should remain attached. */
-		WARN_ON_ONCE(ves.detached);
+		VM_WARN_ON_ONCE(ves.detached);
 	}
 
 	return 0;
@@ -193,7 +193,7 @@ void __vma_exclude_readers_for_detach(st
 		__vma_end_exclude_readers(&ves);
 	}
 	/* If an error arose but we were detached anyway, we don't care. */
-	WARN_ON_ONCE(!ves.detached);
+	VM_WARN_ON_ONCE(!ves.detached);
 }
 
 /* Do the VMA, mm seqcounts indicate the VMA is write locked? */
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

