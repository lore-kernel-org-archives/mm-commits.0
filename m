Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794910;
	b=4OK0L+c22tXjQSIb1CD0pD/xJpd0C/i1mbs8zQfSy+uTS3mJiGn6UwRAT1XYdkRS1Epc
	 XBEkGqnMZR3wn/r0ONV+2/Q+smgGjuhK9fHP0UpuCOyVrdlhwyd17X1aIF0Y3KOalr979
	 KT0Wty6/TVKVkW2xC/xxqHbqElMxuQbbNkwmwFMIMeJ6g4W48EW9L7+Ep2SmG0sLAhnn1
	 wyNVXp6iMUFqn6b3fYkK4Af/MYhUg0tl7k40/Te25hhSbS1j0r05ooB8g7J5FTrG+/GHZ
	 Zf2BGFTl3VMf5zmdLlUlz5u9jQM8IqldraBFwILy8HZl51rf4oxnxPOGtmIXmn/VWJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794910;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bkOkB8R0yoaKgXEj4nDSiv4amjxW6DMzi1qJvNnaTGg=;
	b=l9z3z2IR7bWAN8Cxm5tBZFC8jLJDuiIdGetdwHsO8m3gnv+oxOZGEvyHuAyqiIFCDrIx
	 oKRa4lEFxa+Ivbt7npQDiv/4MG9IK6IeUR8CQFwsI14n3mH1MLIM/Ylq7qidZdqbxlf7O
	 /5b8JBTOGjshNeqU3U7qrot7dva9znF21S/Dkp8XEW+HbL8zG1Wl2mg4ugn0HMP6gQFNS
	 Jz8DkRrnFNfglvwpQLxS4QMioUg5hR3M2Ftvp2QELUYkuwn5qEMX7y5JXSy782QQgVd9a
	 XEbAU5NjO4Ze3bkWfMMSBLQQtxpkuk1RynLKgLg6f/igALQuwYgsfbiGERJnBfVxfmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W79hFU3N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FE0606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W79hFU3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0101B1F0092B;
	Wed,  9 Dec 2026 05:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794910;
	bh=bkOkB8R0yoaKgXEj4nDSiv4amjxW6DMzi1qJvNnaTGg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=W79hFU3NqkFS1P8dIcTkPyLJZGd2wGJKfeuaJ0Sqb60VmhnxemCLZy7OplTBbZrnM
	 pXpQYSlptT4VnuvUhJwHd0rPfzUOyx2AI+rsHU59FNyOh0+mVwF+6WHBkqimzAObkC
	 Quk2+REsCjZLVpbgsohUPEZqxbanmJVdmPqbgarg=
Date: Tue, 08 Dec 2026 21:41:49 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,usama.arif@linux.dev,
	terrelln@fb.com,shakeel.butt@linux.dev,senozhatsky@chromium.org,
	riel@surriel.com,nphamcs@gmail.com,hannes@cmpxchg.org,dsterba@suse.com,
	davem@davemloft.net,chengming.zhou@linux.dev,alex@ghiti.fr,
	herbert@gondor.apana.org.au,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261017160918.2738626-3-usama.arif@linux.dev>
References: <20261017160918.2738626-3-usama.arif@linux.dev>
Subject: [merged mm-stable] crypto-acomp-enforce-max_sync_comp_reqsize.patch removed from -mm tree
Message-Id: <20261209054150.0101B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: crypto: acomp - enforce MAX_SYNC_COMP_REQSIZE
has been removed from the -mm tree.  Its filename was
     crypto-acomp-enforce-max_sync_comp_reqsize.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Herbert Xu <herbert@gondor.apana.org.au>
Subject: crypto: acomp - enforce MAX_SYNC_COMP_REQSIZE
Date: Sat, 17 Oct 2026 09:08:54 -0700

Enforce the limit MAX_SYNC_COMP_REQSIZE when an acomp tfm is
initialised.  All existing algorithms obey this limit.

Link: https://patch.msgid.link/20261017160918.2738626-3-usama.arif@linux.dev
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: <chengming.zhou@linux.dev>
Cc: David Sterba <dsterba@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Nick Terrell <terrelln@fb.com>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: <alex@ghiti.fr>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: David S. Miller <davem@davemloft.net>

 crypto/acompress.c |   18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

--- a/crypto/acompress.c~crypto-acomp-enforce-max_sync_comp_reqsize
+++ a/crypto/acompress.c
@@ -92,10 +92,6 @@ static int crypto_acomp_init_tfm(struct
 		if (IS_ERR(fb))
 			return PTR_ERR(fb);
 
-		err = -EINVAL;
-		if (crypto_acomp_reqsize(fb) > MAX_SYNC_COMP_REQSIZE)
-			goto out_free_fb;
-
 		tfm->fb = crypto_acomp_tfm(fb);
 	}
 
@@ -105,15 +101,19 @@ static int crypto_acomp_init_tfm(struct
 
 	acomp->base.exit = crypto_acomp_exit_tfm;
 
-	if (!alg->init)
-		return 0;
-
-	err = alg->init(acomp);
-	if (err)
+	if (alg->init && ((err = alg->init(acomp))))
 		goto out_free_fb;
 
+	err = -EINVAL;
+	if (!acomp_is_async(acomp) &&
+	    crypto_acomp_reqsize(acomp) > MAX_SYNC_COMP_REQSIZE)
+		goto out_exit_tfm;
+
 	return 0;
 
+out_exit_tfm:
+	if (alg->exit)
+		alg->exit(acomp);
 out_free_fb:
 	crypto_free_acomp(fb);
 	return err;
_

Patches currently in -mm which might be from herbert@gondor.apana.org.au are


