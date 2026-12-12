Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065584;
	b=qLmHjLGsjZ4awVa89cZZnVULWdJ2mnPEpW6lg5IBoFjEst41wpaySUP3Z+dSMr6nvkvh
	 sxxsGvL11y5Lja6EDZa2/EOQ4IsLjVxEk6CXpybVScU67ZZpnc1l+zk0ECjdzkXqaEFSw
	 NjHjD1b9SozIVEJcNsmhrkTOOMESnqXEGeBIRmPWB54QCqFJyzC3mWdFJtLafhMCoFRNK
	 g0TTxMET22us/bklpux0xzzFQqNlfANzVyvGoDzT3Fw0CnQt2YqCj7r//su8flSVHIX4C
	 XdXyZ9rPPSFn/p4VekQ3hFa5Gvp77RvEJpbVmmHnrALmmIVymyrRcHHERj8e1Xruvsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065584;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=n1xmawVV3lLrFwMQbLfCHdwqxVLuT16fKOs9h8WOUX8=;
	b=R//NB80xWPZjQDvyYFFfvitnSbflPVk8nsMfiaS/Bf6Qb3eIxbXhM2tmh0qRiQwebbKd
	 biJQkicn7zok3+km2pFpjpf/PBLOJCfmPp8egc1MRjYCl1pkJlBhQSI4t71WMFZTfEkZe
	 M6b5NuqNy49NGgfEJrCKtjsZsEcCeUF0Pe4tThcA4arDWr33xcFGDzjcU2KzN+HYZJ/Tx
	 lXXhSZKmm4nXlvzIXJ7vK9NZ2ZWhu3e5FX0zc+M8UW+ZtzdevS9VJI7swH6dh5MNTiLjB
	 H9beav9HSB2KWw3D1+uasBgTGKKy4zk0om5XdFCYdAIEAyBKCH3582kF5LHEdBVMZ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WAFG8ZCu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D039606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WAFG8ZCu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4AC1F00936;
	Sat, 12 Dec 2026 08:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065584;
	bh=n1xmawVV3lLrFwMQbLfCHdwqxVLuT16fKOs9h8WOUX8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WAFG8ZCuPOs6ogJL2OI8tMnICfv7gfmnrZ3OOyi7wJcCWZb9R93GZui5Mn5p//I06
	 YZ43XOKLI7Ztcv9KMu/Ay75fRaAs7LE4wHQlBdenHM6RI26Vi7On9wAZKRY0MfEW4n
	 KkxPPQjycL9/AV4IbmOjaBf7XUx7XW+Uup0tfDFY=
Date: Sat, 12 Dec 2026 00:53:03 -0800
To: mm-commits@vger.kernel.org,jm5905938@gmail.com,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203151352.731319-2-sj@kernel.org>
References: <20261203151352.731319-2-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-core-expose-damon_has_probe_weights.patch removed from -mm tree
Message-Id: <20261212085304.1C4AC1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: expose damon_has_probe_weights()
has been removed from the -mm tree.  Its filename was
     mm-damon-core-expose-damon_has_probe_weights.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/core: expose damon_has_probe_weights()
Date: Thu, 03 Dec 2026 07:13:50 -0800

Patch series "mm/damon: aware attr-only mode in DAMOS quota region
selection".

DAMOS quota's region prioritization/selection is not aware of the data
attributes only monitoring mode.  It uses wrong information for the
decision and therefore becomes useless in this mode.  Make it be aware of
and properly work in the mode.

Introduce a core API function for determining if it is in the mode, via
patch 1.  Update the prioritization score calculation to use the
attributes monitoring results in the mode, via patch 2.


This patch (of 2):

When a DAMON context is configured with data attribute probe weights, it
runs in attributes only monitoring mode.  In the mode, the traditional
page idleness based access monitoring is turned off.

Users could manually do effectively the same thing in more flexible
ways.  They can use a set_pgidle probe prep and a pgidle_unset probe
filter, with flexible setup of additional probes.  In this case, hence,
the API callers should use the probe_hits instead of the traditional
access frequency counter (nr_acceses).  Some callers such as DAMOS quota
region prioritization score logic would need to be aware of the mode.
There is, however, no core API for determining the mode status.  Expose
damon_has_probe_weights(), which is effectively working for the purpose,
to DAMON core API callers.

Link: https://lore.kernel.org/20261203151352.731319-1-sj@kernel.org
Link: https://patch.msgid.link/20261203151352.731319-2-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>

 include/linux/damon.h |    1 +
 mm/damon/core.c       |    2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

--- a/include/linux/damon.h~mm-damon-core-expose-damon_has_probe_weights
+++ a/include/linux/damon.h
@@ -1195,6 +1195,7 @@ bool damon_initialized(void);
 int damon_start(struct damon_ctx **ctxs, int nr_ctxs, bool exclusive);
 void damon_stop(struct damon_ctx **ctxs, int nr_ctxs);
 bool damon_is_running(struct damon_ctx *ctx);
+bool damon_has_probe_weights(struct damon_ctx *ctx);
 int damon_kdamond_pid(struct damon_ctx *ctx);
 
 int damon_call(struct damon_ctx *ctx, struct damon_call_control *control);
--- a/mm/damon/core.c~mm-damon-core-expose-damon_has_probe_weights
+++ a/mm/damon/core.c
@@ -271,7 +271,7 @@ static struct damon_probe *damon_nth_pro
 	return NULL;
 }
 
-static bool damon_has_probe_weights(struct damon_ctx *c)
+bool damon_has_probe_weights(struct damon_ctx *c)
 {
 	struct damon_probe *p;
 
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

