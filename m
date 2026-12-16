Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381319;
	b=Qncik/fr6HaAtdeVFQ7/SqgOrfnVZXnvvdlHdlTZPHtfNGmYacP8XfGKPkqa56elCzHX
	 wluvwrqrYz5uBnTNuwNsCneoNXc4Jn5/2PFuk2APLJD0BBEblQAIYgATAG+kn5F/kkufw
	 4tPOR7IcaqKrMcM38AzfWCUoi+Vlfs2e7xnl3DhmhiqSMmrUkcb1KXk0vgPTFnHcCzGtX
	 eVMYlNVWunWL2pEHG6HqwxNHSb/cRSsmNuJqRBgz/rj8vpQgA4iuU+wNTiU2vSElmgxK/
	 ULBGXxd/pRlFWXTz+j5J81PmbNFC/c3Zw5/SxbggQTz+j4dG3cEBcJ8q+MezQgZUsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381319;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Bnw7kSNdZgNj4N2jYIcJDQ84K0O8a5uMKDFe9eVOcMw=;
	b=YQUSK/zjYjl0hPeibHzS7blizZKSG/l9R1W26EjEWIiRchevNYvAKmY18nBke12X4qiA
	 pdZPcelQ8yOhVztOrEIcWmCeRRewlqe/droyoLLT7EvB2cYSPXAEqo4NLW9xE8kQLeBch
	 M4/sNCP4vj+SGT3mxIVa1VJBn87/+YV3eHQYkhY22Z8n1DHUCxqDmZWT7Sft5IOXJw2Sw
	 NRuA1j6Fxw4gtD82+1inJif1Maahn50e5xH18xGEDyXlSjIntm6dF/2n1/iXunmNNEL28
	 bXnhMYEglA3iH3I654UsiX3eDh+q9y7lL3WlInC6cI3LYYwGyfVC0eNIx7MzfhrJprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MHjolbYx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45950606A326;
	Wed, 16 Dec 2026 00:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MHjolbYx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1A11F01567;
	Wed, 16 Dec 2026 00:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381319;
	bh=Bnw7kSNdZgNj4N2jYIcJDQ84K0O8a5uMKDFe9eVOcMw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MHjolbYxfHHyI1LTPjWorZQa1xPZxYBF9NuFgISZI8ng5HH5uKgnUyFFTYSnO3gTp
	 UoyNhdrEe3dmpFiT98PzQvrpYNVzRz2TyppfjDBunppi0E/qeD1dTENQWNlI2eMBBx
	 6p2JAYziBhAhfnmbBBmoncUXoe3jWqSvXxME97jE=
Date: Tue, 15 Dec 2026 16:35:18 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,ravis.opensrc@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209142639.87202-3-sj@kernel.org>
References: <20261209142639.87202-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch removed from -mm tree
Message-Id: <20261216003519.0F1A11F01567@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
has been removed from the -mm tree.  Its filename was
     mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Wed, 09 Dec 2026 06:26:38 -0800

DAMOS action handling functions for the physical address space, such as
damon_pa_pageout(), walks folios of the given region.  The walk start
and end addresses are calculated entirely in the phys_addr_t.  To
retrieve the folio in the loop, it converts the current walking address
to pfn.  To advance to the next folio, the pfn is again converted to the
physical address.

In some systems, phys_addr_t and pfn may have different types.  For
example, in 32bit systems having Physical Address Extension, phys_addr_t
is 64 bits while pfns use 32bits (unsigned long).  In such systems,
converting a high physical address to pfn may lose some information. The
physical address that is converted back from the information-loss pfn
could be lower than the original address.

As a result, the walk loop can continue infinitely.  The user impact is
bad.  From the user's perspective, DAMON stops doing the expected work.
The kdamond fully consumes the assigned CPU.  The kdamond does not
respond to any user request.  Users cannot stop the infinite loop, until
the system is rebooted.  The issue is not likely to happen on real
usages. The real users would not set such extremely high address
regions, and test their setup before deploying to the production.

Fix the issue by setting an upper limit of the physical addresses.  The
limit is set to the highest address that pfn-based conversion can be
done without the information loss.

Link: https://patch.msgid.link/20261209142639.87202-3-sj@kernel.org
Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
Reviewed-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Cc: <stable@vger.kernel.org> # 7.4.x

 mm/damon/paddr.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr
+++ a/mm/damon/paddr.c
@@ -19,7 +19,12 @@
 static phys_addr_t damon_pa_phys_addr(
 		unsigned long addr, unsigned long addr_unit)
 {
-	return (phys_addr_t)addr * addr_unit;
+	phys_addr_t pa;
+
+	pa = (phys_addr_t)addr * addr_unit;
+	if (sizeof(phys_addr_t) != sizeof(unsigned long))
+		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
+	return pa;
 }
 
 static unsigned long damon_pa_core_addr(
_

Patches currently in -mm which might be from sj@kernel.org are


