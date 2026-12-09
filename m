Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795008;
	b=RsXm6ijpM64vo6hxdzkympNIsPwHmnLQOT38j5wVgPF+O/oz88EccvgeYfDbfEFNSR5i
	 wwdCZCyEsbOSAYHjVYXmkQNxM8y/68gkSUVhBIeiDb6TJ262zidEfNk81XTNrrTA47Ra4
	 udiP0Xewg6LE5TWT06Hb6aKd9BC+oQML5CMF2RbAFiYaSmxd1eVOYbn/amuMaKOrZAcYa
	 SXcsnCRTSrS/u8yNqOp1HNZ3Sq7nRvlKy9PgRobmdPsFYt9/MrulP8/g0amnvNmqOohjX
	 N0fxxRUKtxaQZthUHRZtfxRO0SswBXR2VU54mipfNsNUB9Ro+lEX+81RDkeOW8c6b7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795008;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1b2i5KcUOzmsgG0mkhtlBH03ukwgi2CSalkqvqj596s=;
	b=P0baNQdq4RxxQeVg9uGNJaZUAG6am/PcWfp9iawD5ebwy82l5+mC3qoqAC6BBgVY2Rwy
	 fiDi6TeyohBV7SAqLHvFbwL9xt3PCfgCbnw+hyIcaOUpI7qWryJyLyJdW8ZxiIQLff4R3
	 EjnpA84Iu2gmOE7jR6F/uEx1C1OQJd3+VIf8Q/7jcxknCgGJVeJJJPv07A1xztEswMEj1
	 rfwXOoqshaOOKtM2um0cnPfjLkWwFiCb3N9r5cFS6+K2Z7dxxe1ffHMt25f2og/UIAWIb
	 2qAzuFfJjMlj64yCIRSruhue9W7iQT7YjSHYZB6HkrKmm7tqsQ5uya3Jh9f2J7sBMZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=p+jH9wGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF572606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=p+jH9wGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CDD1F00936;
	Wed,  9 Dec 2026 05:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795008;
	bh=1b2i5KcUOzmsgG0mkhtlBH03ukwgi2CSalkqvqj596s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=p+jH9wGbGf6+seUpRxdUWynSXt52NA0MxnfyQSWL25J9XQ7PZYjwSnaYX0mLAQwZo
	 OZ/28TkEqW3nCJyKMQsq4ZiTmeANg7ynsej1Jrbxd4QnC6U7gIwDc+Gv8UBBzUaDad
	 Ki6DTEwVmqBA5as+TPrV2fsLMk+/PtcPmZqBfv/o=
Date: Tue, 08 Dec 2026 21:43:28 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,corbet@lwn.net,adrianhuang0701@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102152849.96057-3-sj@kernel.org>
References: <20261102152849.96057-3-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-lru_sort-fix-copy-paste-mistakes.patch removed from -mm tree
Message-Id: <20261209054328.88CDD1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/lru_sort: fix copy-paste mistakes
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-lru_sort-fix-copy-paste-mistakes.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Subject: Docs/admin-guide/mm/damon/lru_sort: fix copy-paste mistakes
Date: Mon, 02 Nov 2026 07:28:46 -0800

The DAMON_LRU_SORT documentation mistakenly refers to DAMON_RECLAIM
in a few places.

Fix these copy-paste mistakes to correctly refer to DAMON_LRU_SORT.

Link: https://patch.msgid.link/20261102152849.96057-3-sj@kernel.org
Signed-off-by: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>

 Documentation/admin-guide/mm/damon/lru_sort.rst |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/Documentation/admin-guide/mm/damon/lru_sort.rst~docs-admin-guide-mm-damon-lru_sort-fix-copy-paste-mistakes
+++ a/Documentation/admin-guide/mm/damon/lru_sort.rst
@@ -263,7 +263,7 @@ addr_unit
 A scale factor for memory addresses and bytes.
 
 This parameter is for setting and getting the :ref:`address unit
-<damon_design_addr_unit>` parameter of the DAMON instance for DAMON_RECLAIM.
+<damon_design_addr_unit>` parameter of the DAMON instance for DAMON_LRU_SORT.
 
 ``monitor_region_start`` and ``monitor_region_end`` should be provided in this
 unit.  For example, let's suppose ``addr_unit``, ``monitor_region_start`` and
@@ -346,7 +346,7 @@ memory regions that not accessed for 120
 deprioritization is limited to be done using only up to 1% CPU time to avoid
 DAMON_LRU_SORT consuming too much CPU time for the (de)prioritization.  It also
 asks DAMON_LRU_SORT to do nothing if the system's free memory rate is more than
-50%, but start the real works if it becomes lower than 40%.  If DAMON_RECLAIM
+50%, but start the real works if it becomes lower than 40%.  If DAMON_LRU_SORT
 doesn't make progress and therefore the free memory rate becomes lower than
 20%, it asks DAMON_LRU_SORT to do nothing again, so that we can fall back to
 the LRU-list based page granularity reclamation. ::
_

Patches currently in -mm which might be from adrianhuang0701@gmail.com are

fs-proc-task_mmu-avoid-spurious-seq_file-warning-on-interrupted-vma-lookup.patch

