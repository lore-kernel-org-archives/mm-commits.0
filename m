Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946269;
	b=MjxeBsZTZgyh0fgAiFk3xHqHdvvLiyEOvGm/k2Y8ZkLf6syrvwagPsjT154rV08WzAjN
	 MMcjpmXTHaLgh3A8ApvhseVlKeY3nTw2bgJxd+W9hYgvly2fXYU2OMjlGUD/2skGUnJBJ
	 sTH8FcQc272ao9UFxCtzXv2UqoaXczrTLV/TnoG9d/DmzG6MuKcu5+twVkRGnSg7eQFte
	 sXHJiU3F3vozzHyx2+oacVTbHCySoC1ghVNChIAmIpJpTjHUAkc9pYQAfKe97UsFLe6zg
	 Ucr+NKA7s1IeRaijbq4HdVLpdA02TUKiu93lDVPOAGNNJ5v98gndkzqbQBXDtVJ2THQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946269;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TVjJGSNZCqLYpo1vq/ZDlRZnmuBnhmmENUkTZQrQaD0=;
	b=hlbbvGnrwj5Qvq2OfVDqalbVtMOFqYItitdS0igjE15yt+HaMeCIoM/kFAzncBduLAvx
	 naedz2wF05e/AX5fiNcmVGFOV5/RHsSDhHr1mtlYojkBjT1orlMxAyaWp/urpcc/Lo0Mw
	 fIkNE2vTr9g+HVvw8mepokHKu6yKOyf2Tpbyl0Or1lNWIX3NojhE9WbkSLRTmz2oP7a2R
	 DDhw5HJzgWy3TA2BZarnLYfOAp5GE3CMdyuiHSwDcMwNIn9oy39GfOU9mz/Y3iTDIS523
	 6nS65dt8qlCqGwYDoJMZU79kRgwEw2k/8fyzox4nOupmHI2oTzXBTRMBQsNZaVIHAdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aPiojkw5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A05E606A32E
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aPiojkw5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509F01F0092B;
	Thu, 10 Dec 2026 23:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946269;
	bh=TVjJGSNZCqLYpo1vq/ZDlRZnmuBnhmmENUkTZQrQaD0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aPiojkw5mhaMWFyalyDD4rd5I+Op5n/leBH9WYXEw6qbzfg9Mk5wmtwV3l5YyUvqw
	 CP+4NtG1GuiFBzDjTs3d/R5bK1pMaZQeszkJD0tF6vH08UZSRMPOfbL9yrcc2NsmNY
	 N3q0LONQsvYNpzq3lBZq7roANmmlQAqPtp0sIAlI=
Date: Thu, 10 Dec 2026 15:44:28 -0800
To: mm-commits@vger.kernel.org,zohar@us.ibm.com,nicstange@gmail.com,
	karthik@pereq.eu,herbert@gondor.apana.org.au,ebiggers@kernel.org,
	dmitry.kasatkin@gmail.com,clement@cryspen.com,dan@pereq.eu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202-digsig_send-v1-3-2797f094dac3@pereq.eu>
References: <20261202-digsig_send-v1-3-2797f094dac3@pereq.eu>
Subject: [merged mm-nonmm-stable] lib-digsig-reject-garbage-bytes-after-the-signature.patch removed from -mm tree
Message-Id: <20261210234429.509F01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/digsig: reject garbage bytes after the signature
has been removed from the -mm tree.  Its filename was
     lib-digsig-reject-garbage-bytes-after-the-signature.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dan Carpenter <dan@pereq.eu>
Subject: lib/digsig: reject garbage bytes after the signature
Date: Wed, 02 Dec 2026 15:20:30 +0300

The digsig_verify_rsa() function accepts signatures with garbage after the
end.  Reject signatures that aren't the correct length.

evmctl writes the header, the bit count and the RSA output and nothing
else, so no one is affected by this in real life.  It's just a correctness
issue.

Link: https://patch.msgid.link/20261202-digsig_send-v1-3-2797f094dac3@pereq.eu
Fixes: 051dbb918c7f ("crypto: digital signature verification support")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Nicolai Stange <nicstange@gmail.com>
Cc: Mimi Zohar <zohar@us.ibm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>
Cc: Clément Blaudeau <clement@cryspen.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>

 lib/digsig.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/lib/digsig.c~lib-digsig-reject-garbage-bytes-after-the-signature
+++ a/lib/digsig.c
@@ -135,6 +135,11 @@ static int digsig_verify_rsa(struct key
 		goto err;
 	}
 
+	if (nret != siglen) {
+		err = -EINVAL;
+		goto err;
+	}
+
 	if (mpi_cmp(in, pkey[0]) >= 0) {
 		err = -EINVAL;
 		goto err;
_

Patches currently in -mm which might be from dan@pereq.eu are


