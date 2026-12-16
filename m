Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381317;
	b=m5Pgo/yak/7EXaE9gEnkC+MEKNzgtHVyUCghVTgZjY3EhTcLQk7x3O9luCE7IOZ8gDz7
	 Ao4TaS0djBCAUQOy3E5x6vxfkyVF7yDywURVzziJFxPf+dA+U7u/zNsfv9sIxG4I9sgJP
	 HvZwoNfJjgEQNWM08OoHXVC82YsHovnx9U4Xo7L26/a+NCyWDg50p6A7OXR819WJcdmQY
	 dgenghi8h++sS7fQRyI8wf0L91OSWiH7mDBjVEXOhaelhCMEjR3y3MKNhw6L/FYnf0auu
	 CLYUNLnu5BmZ8jffWtWquYW4Qhx4ATLOu5xHXthUox6lh0j4ZdPJrGRg3MgTfzoJA0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381317;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6ItP56NfNjrXb4EAR9o7NbZGgsqMHJ5u75hRvNfny1s=;
	b=BTA7QL0Wi/dOAx/L3HZR0FMl4rQXvt5Q3RBMke657320Kq6lMBGAM45y4Ne7it1+bTK7
	 L5ZigdKaiJOxfllWAQNWT7HQFyEmpHVNmRvoN5wHxUzWd41mVM/fu8iO6ZjkSb3AOf1gO
	 AuiKh8K4D8qgebF3DVmaVdCFSS0KfTqXku3kptZZoqjrLLHYevBox7gaImzdwfy2AI5sG
	 PEAX1K7Kt9DZn4ZTYvgpIq9Lc2qk0LC+O3aqB98GDvwOf+GDjtZ/38fiMJ1sXEkS+U/px
	 4zMDZ/rfKzuCjNA0wFk6uwhAE+oM3F9MOZqFShG1bD1V6H9DcABBXuMLfBS/RJ8Ei6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=l9wFDEOb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48F6606A321;
	Wed, 16 Dec 2026 00:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=l9wFDEOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1541F00936;
	Wed, 16 Dec 2026 00:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381316;
	bh=6ItP56NfNjrXb4EAR9o7NbZGgsqMHJ5u75hRvNfny1s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=l9wFDEObiuVu4xbbZAmjoOcyYC8QrlpnpmLdvdudnhDvXS7ZlBXOteU/UTkMDaRRU
	 SBIuHCO8ntE3pwGiyRyNszJldp4iNLaQ/WAblt0JTl9Xyqg5w8Gt53t9Z2UDca5xzy
	 Pj6QBb5CgU5ebQFLI0uXnFw8e2l32Esr+Y8WyQUo=
Date: Tue, 15 Dec 2026 16:35:16 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,ravis.opensrc@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209142639.87202-2-sj@kernel.org>
References: <20261209142639.87202-2-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch removed from -mm tree
Message-Id: <20261216003516.AF1541F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
has been removed from the -mm tree.  Its filename was
     mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Wed, 09 Dec 2026 06:26:37 -0800

Patch series "mm/damon: fix infinite folio walk loops from PHYS_PFN() info
loss".

The DAMON physical address space operation set and the core layer could
have infinite loops under certain theoretical setups.  It requires the
system to have different types for physical addresses and pfns.  For
example, Physical Address Extension enabled 32-bit systems.  Users should
also use DAMON with regions that have very high addresses that cannot be
covered by pfns.

The issue should be only rare as sane users ain't set such DAMON
regions.  But the consequences, infinite loops, are bad.  Fix the
problem by limiting DAMON code to use only pfns-covered addresses.

Fix the issue in the core layer and the physical address space operation
set, via patches 1 and 2, respectively.


This patch (of 2):

For DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP, damos_calc_eligible_bytes() walks
folios of each region.  The walk start and end addresses are calculated
entirely in the phys_addr_t.  To retrieve the folio in the loop, it
converts the current walking address to pfn.  To advance to the next
folio, the pfn is again converted to the physical address.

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

Link: https://lore.kernel.org/20261209142639.87202-1-sj@kernel.org
Link: https://patch.msgid.link/20261209142639.87202-2-sj@kernel.org
Fixes: 9138e27a3bc3 ("mm/damon: add node_eligible_mem_bp goal metric")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
Reviewed-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Cc: <stable@vger.kernel.org> # 7.2.x

 mm/damon/core.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

--- a/mm/damon/core.c~mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp
+++ a/mm/damon/core.c
@@ -3200,6 +3200,17 @@ static unsigned long damos_get_node_memc
 }
 
 #ifdef CONFIG_DAMON_PADDR
+
+static phys_addr_t damon_phys_addr(unsigned long addr, unsigned long addr_unit)
+{
+	phys_addr_t pa;
+
+	pa = (phys_addr_t)addr * addr_unit;
+	if (sizeof(phys_addr_t) != sizeof(unsigned long))
+		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
+	return pa;
+}
+
 /*
  * damos_calc_eligible_bytes() - Calculate raw eligible bytes per node.
  * @c:		The DAMON context.
@@ -3231,8 +3242,8 @@ static phys_addr_t damos_calc_eligible_b
 				continue;
 
 			/* Convert from core address units to physical bytes */
-			addr = (phys_addr_t)r->ar.start * c->addr_unit;
-			end_addr = (phys_addr_t)r->ar.end * c->addr_unit;
+			addr = damon_phys_addr(r->ar.start, c->addr_unit);
+			end_addr = damon_phys_addr(r->ar.end, c->addr_unit);
 			while (addr < end_addr) {
 				struct folio *folio;
 				phys_addr_t folio_start, folio_end;
_

Patches currently in -mm which might be from sj@kernel.org are


