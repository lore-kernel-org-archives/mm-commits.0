Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661854;
	b=aeUarteTBJsDrcuZ+oOXqZjmcDW/Ztr3N8nlVgi7jQz5QfGpNvCmaycI6rt+U6jKEnzk
	 z5i/JpHgKOsDMUC6uZ9M37n44rMYoXQIR9ppMRN9uORp5CUc77sBP/6YqD5OTL78adNX4
	 6RQdJjqxTiulItc8AXYFQdkZoHQ810KM+rndrWj8w4noyz0lmtLA88ERnkTS5wTDwgdm9
	 Yp1M+ec4LFUM3Ldj25bUWsrJNKJafCjw9s3cr1piZUFy2bLzh5Qgs6fhVng0HhpsdwT3Y
	 loB5ZkrcN8FAgmmDwr7AziAAhEE06BK8sECYXYcgars/4hRkqO8eSDH5LLOBb3uRVYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661854;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=G6i/e5xI4cTF+hGownQ093afcYSc2VoBSiwQb5Ote1o=;
	b=WVOzl579oijNKfbyubXUS98BChYejOarq5f4FGUBNbfoLynoVR3PKeXps1bZtepp1wwU
	 N+6YfbynLcXspJnHHEp+kHancf812NGyr1cN+fksAV1OTdSZRJEv2K2wbikRQs8lTIB+k
	 ZR3oiduAiejxGdTO+NbkCkixnG0YxiKEqI0YxI4mUC5vG6yFZCZlqHZIAF8k3XkODGrvI
	 Vvo5SRpTxQxaiN2J0F6F5GOQ7ea6oyyp1Zopl9Q6L9bEF9f7Nn69bT63TFpx6RzDwhMPD
	 tc3NbLkkYp4EC1GfCRVpq52g4pD8ogsN8rp6N0MpjwbQ4JQ1bnP9+n2AxG5rFoMBtww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="q9aMQ/Rc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4925606A31F
	for <mm-commits@vger.kernel.org>; Wed, 30 Dec 2026 20:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=q9aMQ/Rc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0C31F000DA;
	Wed, 30 Dec 2026 20:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798661854;
	bh=G6i/e5xI4cTF+hGownQ093afcYSc2VoBSiwQb5Ote1o=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=q9aMQ/RcXQfYoj+foBFmF8sBoiirJtA7pCz0hSO/RNFtGXSwDv7wWkSlHkmy/Ye/F
	 0Le9P8/ewMlHw6F+XCQ/mVdd9J53XFEF27861FzvJrzdZKRWOryWGR4LXEOpicM22A
	 w+SCwZp5A0kqw9UKmd/Ux983uQPDSkBYzSANgfy0=
Date: Wed, 30 Dec 2026 12:17:33 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,saileshnandanavanam@gmail.com,
	lienze@kylinos.cn,jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153021.90142-2-sj@kernel.org>
References: <20261124153021.90142-2-sj@kernel.org>
Subject: [merged damon.git] mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch removed from -mm tree
Message-Id: <20261230201734.3A0C31F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/paddr: skip non-LRU folios as a whole in pageout
has been removed from the -mm tree.  Its filename was
     mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch

This patch was dropped because it was merged into damon.git

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: mm/damon/paddr: skip non-LRU folios as a whole in pageout
Date: Tue, 24 Nov 2026 07:30:17 -0800

Patch series "mm/damon: improve efficiency (paddr, core), fix a selftest,
add a kunit".

Improve efficiency of DAMOS_PAGEOUT in paddr and apply_probes() in core
by skipping unnecessary operations, via patches 1 and 2 from Aveline
Noir.  Fix a selftest for a false positive failure, via patch 3 from
Aveline Noir.  Add a kunit test for damon_call(), via patch 4 from
Sailesh Nandanavanam.

This is a batched reposting of separately posted and reviewed patches
for being merged into the mm.git.  Refer to changelog on each patch for
changes that were made before this reposting.


This patch (of 4):

damon_pa_pageout() uses damon_get_folio(), which rejects folios that are
not on the LRU.  For a large non-LRU folio such as a hugetlb folio, the
loop then looks up the same folio once per base page even though
pageout cannot reclaim it.

Use damon_get_monitor_folio() and skip any returned non-LRU folio as a
whole by advancing to its end.  Do this before the filters, the
accounting and the last_applied check, so that adjacent regions within
the same non-LRU folio are not walked by base page either.

In an x86-64 KVM pageout microbenchmark, traversal time dropped by
about 99.7% for regions covering whole 2 MiB hugetlb folios. For
4 KiB regions within hugetlb folios, traversal took about 1 ns more
per region.

Link: https://lore.kernel.org/20261124153021.90142-1-sj@kernel.org
Link: https://patch.msgid.link/20261124153021.90142-2-sj@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Sailesh Nandanavanam <saileshnandanavanam@gmail.com>

 mm/damon/paddr.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout
+++ a/mm/damon/paddr.c
@@ -284,7 +284,9 @@ static unsigned long damon_pa_pageout(st
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
 	end = damon_pa_phys_addr(r->ar.end, addr_unit);
 	while (addr < end) {
-		folio = damon_get_folio(PHYS_PFN(addr));
+		folio = damon_get_monitor_folio(PHYS_PFN(addr));
+		if (folio && !folio_test_lru(folio))
+			goto put_folio;
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
 			addr = size < end - addr ? addr + size : end;
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch

