Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292055;
	b=tzCEF6MkSvCb0QHvLr2pNSBRq1D3yiUuAOFjsddfuaLNrtEN4E3vdXIlAZd/8hn4Wcgi
	 RXJ9YPiEdDtWqxpcqD6MKKRib6hqGAWRmWxxM6qeT+YLXGTPTGY+TRHsOewNtPYzAC0b7
	 uewUf7ObmDVJDv27t3rdjFsHWDNaAJrbRwiNB20Y3HR4nSMxVHVFfhwg7U7xadltopUsu
	 t9EqO65v4sqMG8IlyOeXT4IgjinBQ5s2n2H4uCuwVWRGcuGx4fUa1YMTjpFn7u/owDNaA
	 WRnwcruIFwW7eXxrqiXGcYWs8WIVPpoU6K23XxBsWdXl6OwEK7cMYEVaSwPsTuc8IYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292055;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=yVr+t7yielCSXAvpVHsvNhhLF1pIPWj33azpI2EElNQ=;
	b=vkdVYnaS2628W7M3w+PZKR0k5IK25f2aJOgmzqnZNYECYeGodsSfTSZaZACsfNiWPceU
	 OpGRIkVNijyUD55xcqPysypXY5EpNzQUCiggx8rbZU2fUW/YNJYOIVhhS3vAppAATAm3d
	 /BvawMSVK78GUojTCH1/0766uxriUWZWbEeSJZmrXMhdE8C7FsgIt4leuAyhm16qFZ/cw
	 262WA1+sm0A7AxCsWgG/fDzCva/AJU95QKOhJO32MTFB1XbQhnm+ctl6n69Rc3xCGMjq4
	 ks5npwX3DaS72loBGXvanNAHOcOPfJyMcRPmV0L/vBcMnUdgwceg69bnpqdB1F1RE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g429KVsU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152AA606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 23:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g429KVsU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897231F00936;
	Mon, 14 Dec 2026 23:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797292054;
	bh=yVr+t7yielCSXAvpVHsvNhhLF1pIPWj33azpI2EElNQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=g429KVsUS3bf6HvJrRPKNp08C6tyLnDEFaIdTS+iFR4+B5X0DZF/gmkCqnKJVJh2w
	 ibm2/2c951Fp/0tzUtEpnNozBuYVy17WBonHOvijayAS36I2rBkyu/lZopc2H+aPzr
	 GA/VnnhpsKMw0+rQitAycvPi+V+QNT47bFAf/Xn0=
Date: Mon, 14 Dec 2026 15:47:34 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,rppt@kernel.org,
	peterx@redhat.com,panteleev_p@mcst.ru,ljs@kernel.org,kas@kernel.org,
	david@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <ax-lkTE08MmYm8Mm@kernel.org>
References: <ax-lkTE08MmYm8Mm@kernel.org>
Subject: [folded-merged] userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix.patch removed from -mm tree
Message-Id: <20261214234734.897231F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix
has been removed from the -mm tree.  Its filename was
     userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix.patch

This patch was dropped because it was folded into userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix
Date: Mon, 14 Dec 2026 00:40:00 -0800

s/dst_ptep/old_dst_pte/, per Mike

Link: https://lore.kernel.org/ax-lkTE08MmYm8Mm@kernel.org
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Pavel V. Panteleev <panteleev_p@mcst.ru>
Cc: Shuah Khan <shuah@kernel.org>

 mm/userfaultfd.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix
+++ a/mm/userfaultfd.c
@@ -618,7 +618,7 @@ static int mfill_atomic_pte_zeropage(str
 	struct vm_area_struct *dst_vma = state->vma;
 	unsigned long dst_addr = state->dst_addr;
 	pmd_t *dst_pmd = state->pmd;
-	pte_t _dst_pte, *dst_pte, dst_ptep;
+	pte_t _dst_pte, *dst_pte, old_dst_pte;
 	spinlock_t *ptl;
 	int ret;
 
@@ -637,10 +637,10 @@ static int mfill_atomic_pte_zeropage(str
 		goto out_unlock;
 	}
 	ret = -EEXIST;
-	dst_ptep = ptep_get(dst_pte);
+	old_dst_pte = ptep_get(dst_pte);
 	/* A uffd-wp marker holds no data, only the protection: keep that */
-	if (unlikely(!pte_none(dst_ptep))) {
-		if (pte_is_uffd_wp_marker(dst_ptep))
+	if (unlikely(!pte_none(old_dst_pte))) {
+		if (pte_is_uffd_wp_marker(old_dst_pte))
 			_dst_pte = pte_mkuffd(_dst_pte);
 		else
 			goto out_unlock;
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mips-rename-unroll-to-avoid-clang-pragma-collision.patch
mm-zsmalloc-pin-the-module-once-its-movable_ops-are-registered.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

