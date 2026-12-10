Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946268;
	b=OLUp0moeLNgCBacaTrbphiRBzxxz2v3MW/29D7pbPBbbKbZxvK4DrbkFkDP5Gu3w5kKt
	 y8buXqw7jEnbzaYP2PGs8vLJVANGwPBnms7RvFP3NY+ploQepKwNjoTOgN8E9ZsKDu0Xm
	 sBkeKiyQqIaAGm6y7WlhdxVVWCnmKL8G2jkvLQZcAql3jyNcXDpnV2mubh+u5LAvDIvjL
	 N7iWN4qXryQIdI6ozc5p/1m5sSwqXqy6uLms3vnS6ecEy1jktJ1C0YQV2HCh7aNfIeFUA
	 yV+x9CKqYD9/4RWdpelhy812ab8vgjsiJRFp9LCVaSnSz+NH7hBT1g/jlkXgvumL6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946268;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zyl7+BXwU76x2Z3WxhVCPaTldgeE5C7g/+sjyWEkiPc=;
	b=3DwEmsDDDrEnzewCyfcdc8Iy9iIyVq6+TOq1mLXGcNTLOUBwfmXQKcm671F7ls7LhpMw
	 pclm8rz9nbAT2Q7kGO1uVVQPO/5nyMjcvdANQiFM+bXJJnqhd5uUCllmP327gT7J+JFyM
	 xt9FkMJDOyL0EuuzZQUTLz5NfgZryqKQVkf5wSrezySTvmgddP1nISJpH6tR7PyFr8+Ws
	 2TR+5o5QBv3MFXLYzMtv9J+GA4Y6bVWS4TEl6gSwHdslpB4w/GD6IVbn/46Hj1vsWOO/t
	 JTg4J6HFmICjDmD5nxU4q9zWwJlcnaewhkWJ1LoLMysq+E+bAdBriudWRCD+DqtAiZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=G4PAcBCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8D0606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=G4PAcBCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D70B1F0092B;
	Thu, 10 Dec 2026 23:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946268;
	bh=zyl7+BXwU76x2Z3WxhVCPaTldgeE5C7g/+sjyWEkiPc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=G4PAcBCqLbCf7BplCMX4xgf1aSA6EtO40K4O82F3aVSnn7KxGSBIoFkI3xtRG6nev
	 FncmhLGk6nEnaVOB6g4S3PvrEtDuY0riCGmJe+NQuG9ECiOQLZn5Nq9GnUc5I+oUJh
	 UCaQ6ihoe9vPyJC+5bK2dPQKtD238N6rB7xdU20s=
Date: Thu, 10 Dec 2026 15:44:27 -0800
To: mm-commits@vger.kernel.org,zohar@us.ibm.com,nicstange@gmail.com,
	karthik@pereq.eu,herbert@gondor.apana.org.au,ebiggers@kernel.org,
	dmitry.kasatkin@gmail.com,clement@cryspen.com,dan@pereq.eu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202-digsig_send-v1-2-2797f094dac3@pereq.eu>
References: <20261202-digsig_send-v1-2-2797f094dac3@pereq.eu>
Subject: [merged mm-nonmm-stable] lib-digsig-reject-a-signature-larger-than-the-modulus.patch removed from -mm tree
Message-Id: <20261210234428.1D70B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/digsig: reject a signature larger than the modulus
has been removed from the -mm tree.  Its filename was
     lib-digsig-reject-a-signature-larger-than-the-modulus.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dan Carpenter <dan@pereq.eu>
Subject: lib/digsig: reject a signature larger than the modulus
Date: Wed, 02 Dec 2026 15:20:29 +0300

This is a correctness fix based on the RFC.  Currently,
digsig_verify_rsa() accepts a legacy IMA or EVM signature even if the RSA
modulus has been added to it.  That's a bug: it means one signature could
have several different encodings that verify.

RSA verification (RSAVP1 in RFC 8017 section 5.2.2) starts by checking
that the signature s is less than the modulus n.  digsig_verify_rsa()
skips that check and computes s^e mod n directly, so s, s + n, s + 2n and
so on all give the same result.  No signature is forged, but a different
value is accepted for the same file.  The kernel's other RSA code rejects
s >= n in rsa_check_payload().

Reject a signature that is greater than or equal to the modulus.

In real life signatures made by evmctl are always less than n because
RSA_private_encrypt() returns m^d mod n.  So it means no one is affected
by this bug in practice but also fixing it has no risk of breaking
anything.

Link: https://patch.msgid.link/20261202-digsig_send-v1-2-2797f094dac3@pereq.eu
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

--- a/lib/digsig.c~lib-digsig-reject-a-signature-larger-than-the-modulus
+++ a/lib/digsig.c
@@ -135,6 +135,11 @@ static int digsig_verify_rsa(struct key
 		goto err;
 	}
 
+	if (mpi_cmp(in, pkey[0]) >= 0) {
+		err = -EINVAL;
+		goto err;
+	}
+
 	res = mpi_alloc(mpi_get_nlimbs(in) * 2);
 	if (!res)
 		goto err;
_

Patches currently in -mm which might be from dan@pereq.eu are


