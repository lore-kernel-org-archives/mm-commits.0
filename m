Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065559;
	b=Nw8Up0hatK1m0XL7hs6mKu6mL6YNKngeLLIWYhriDNS76x2TXnQScx7aKE+0ew1f1rl1
	 b5g8PDLjH/QhCYyc5Rit1wHwgDuclXjLUEozPKNNGlwv6L5hnPQf2WgWamW77BepG1khZ
	 jk2JMXbR/ytgt58mzpmQm3rXlkLHkAQpFQNnOW1X9HzhkzaAY14sPeBvX9kT3nCWA2jpW
	 dqA2ZFfcJdAXPrrWxodE3cWQQSRLbpb2nZTGMUHDkH2t+fST2zhgpgQG3LlMf5OujF5u1
	 RKv+s5L598oiH26VPsYP5eZBD1HuyycMPdDMy7EmzhM+ahNk7QVpDgvIRyAcZ0UzaLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065559;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=d8mJEP8xKm3xJMlkgp4pMOSyd7YQZIIxgVqguuwD8No=;
	b=UqGT0fo3ZBkl54KfAWI6NeqhBznYHsSLmJhMWYgFFzz2SYELfnKuwcjvtaTiFQYqkNTy
	 kxBCoXbhdv1ssPAC9uKYDiHhfaAM2YhFTp+fbeMRnGcKAFAgUhhpRm/7hI2omI8OJchWm
	 lbRVSlETrIkWodDiEkbdOD7jHNLOo4gsIJScD0FFuhAacIKW+3EAevOu6oWGfNvFXHR8o
	 AHDblqyXYPnjM9nyzsLMMJftyCSEd8rT13qn45kkQ1Ul9mk8Lpeppr+V4O6kT53JcL2xc
	 673iuKokGUND5IJTSSDj7zsO8YYnx7xmtLtxw3pCmzIfOsO8yQPSRzOhnIV6C8WD7/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GhRYXkIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D65606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GhRYXkIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 974411F01562;
	Sat, 12 Dec 2026 08:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065559;
	bh=d8mJEP8xKm3xJMlkgp4pMOSyd7YQZIIxgVqguuwD8No=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=GhRYXkIMAY31KBvAvLZY4EbAG99rgeGP5DJrUDbtmvsX2T+JDPe5a24rmekrxSYh5
	 lZvX6pv4OGFh4dkOc+P235cclhWf9vo1IO4A1QYn/IK4Csdc+Go0k84QVimsBpsDyz
	 GC7JNjqkTh8bqkCG24K+n99ubYiVQOsevImY4lDU=
Date: Sat, 12 Dec 2026 00:52:39 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-2-senozhatsky@chromium.org>
References: <20261201090703.1040645-2-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-allocate-comp-only-if-it-is-supported.patch removed from -mm tree
Message-Id: <20261212085239.974411F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: allocate comp only if it is supported
has been removed from the -mm tree.  Its filename was
     zram-allocate-comp-only-if-it-is-supported.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: allocate comp only if it is supported
Date: Tue, 01 Dec 2026 18:06:34 +0900

Patch series "zram: a set of trivial code cleanups and tweaks".

Trivial cleanups, like allocating memory only after params validation
succeeds, dropping some goto labels, etc.  Most of these were spotted
during recent zcomp redesign work, but were not critical to the redesign
itself, so they are split out.


This patch (of 7):

Currently comp allocation happens before zram checks if requested
algorithm is even supported.  Defer comp allocation.

Link: https://lore.kernel.org/20261201090703.1040645-1-senozhatsky@chromium.org
Link: https://patch.msgid.link/20261201090703.1040645-2-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zcomp.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/drivers/block/zram/zcomp.c~zram-allocate-comp-only-if-it-is-supported
+++ a/drivers/block/zram/zcomp.c
@@ -506,6 +506,7 @@ void zcomp_destroy(struct zcomp *comp)
 struct zcomp *zcomp_create(const char *alg, struct zcomp_params *params,
 			   bool recomp)
 {
+	const struct zcomp_ops *ops;
 	struct zcomp *comp;
 	int error;
 
@@ -517,16 +518,15 @@ struct zcomp *zcomp_create(const char *a
 	 */
 	BUILD_BUG_ON(ARRAY_SIZE(backends) <= 1);
 
+	ops = lookup_backend_ops(alg);
+	if (!ops)
+		return ERR_PTR(-EINVAL);
+
 	comp = kzalloc_obj(struct zcomp);
 	if (!comp)
 		return ERR_PTR(-ENOMEM);
 
-	comp->ops = lookup_backend_ops(alg);
-	if (!comp->ops) {
-		kfree(comp);
-		return ERR_PTR(-EINVAL);
-	}
-
+	comp->ops = ops;
 	error = zcomp_init(comp, params, recomp);
 	if (error) {
 		kfree(comp);
_

Patches currently in -mm which might be from senozhatsky@chromium.org are


