Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946267;
	b=DvlJKsMPeSVYLh3KzH0wve1NgiiQJOL4zRsP4bETsp0ZkKvTLRqpyKYWtozeHYoSKNj1
	 QoyTJ8ngDPNAaXCl6QoVe7X7VNVLgV9+F4u8hqlaJeFAlcBLlavNfdyX/SfRKCGHlcdlZ
	 VZy220DwoumvO5f9NPA5ZlASK4rQ7pjCZ6GjW292ribbDorH2EJVpoEQBOXCWHtK0Mx7S
	 DV6cr1H49EgRNf086r0xps3jCXHU565nojmyBq/qd3BVmbCdNFgZ4p/iSisq4yzeXAO1V
	 UVwS+MT4LjNIqmiKRxiqVNtEGlPEHku8Hpkaoo7KB3bD9CebHyd4GEVV6QgmckOBbrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946267;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=vu2UQjjD12hKkS3dgt/Kd9Zvj9xJgbJSYAgQN8Q9sIc=;
	b=F/JiCpocJ44nHAQTN3KfO11uF/V5zsHRcds0tZ7v7dOBLCyxm9iPEkk4lyIfrUZXjHdR
	 tGrZzUW9Xi5uK7lnm0AZg9q3UUEy4f+u0sA6Wyerx0ZprbOkYjBuUY4ImQgU+ViOANftD
	 ogaCQDs071u5W6D7IgCz00P5yPAcfOaMuwuaF5EhEcomD0oVmyac5WXJ4k1V9nVRX4le2
	 tToSN4iYpLcdpzam288vRf8oDsVvWgMgOwYeDQ+26GyImQe3w3vOTxm81nKpBtt3wkYjT
	 9hc3vqaaNngVlN6CcrqA9Nl4UaVzAt8TXgJm81jX21rRjVJLp6Jb9IbOp9o5fS/351g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aSmGVjVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A14606A31A;
	Thu, 10 Dec 2026 23:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aSmGVjVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68691F00936;
	Thu, 10 Dec 2026 23:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946267;
	bh=vu2UQjjD12hKkS3dgt/Kd9Zvj9xJgbJSYAgQN8Q9sIc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aSmGVjVx/3la3VfWWFbkzL+o9VBEJNis45MOaeb9UFKTQtgnyIEmmyNpYYv/15ffy
	 st8XcdlmlrXtnIzei993cqBUUza80u4UmyRloP/rtOuCEj3eA+RRGbLDCi6DAenxND
	 BKL9wUiPSR9GpONLGMy7uOngW8N+GgZLDe/sH98I=
Date: Thu, 10 Dec 2026 15:44:26 -0800
To: mm-commits@vger.kernel.org,zohar@us.ibm.com,stable@vger.kernel.org,
	nicstange@gmail.com,karthik@pereq.eu,herbert@gondor.apana.org.au,
	ebiggers@kernel.org,dmitry.kasatkin@gmail.com,clement@cryspen.com,
	dan@pereq.eu,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202-digsig_send-v1-1-2797f094dac3@pereq.eu>
References: <20261202-digsig_send-v1-1-2797f094dac3@pereq.eu>
Subject: [merged mm-nonmm-stable] lib-digsig-fix-error-pointer-dereference-in-digsig_verify_rsa.patch removed from -mm tree
Message-Id: <20261210234426.E68691F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/digsig: fix error pointer dereference in digsig_verify_rsa()
has been removed from the -mm tree.  Its filename was
     lib-digsig-fix-error-pointer-dereference-in-digsig_verify_rsa.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dan Carpenter <dan@pereq.eu>
Subject: lib/digsig: fix error pointer dereference in digsig_verify_rsa()
Date: Wed, 02 Dec 2026 15:20:28 +0300

Patch series "lib/digsig: fix some bugs in digsig".

Pereq is doing formal verification work.  These are some bugs we found.

* Dereferencing an error pointer on the error path
* Not implementing the RFC correctly
* Allowing garbage bytes after a signature

Fixing the last two bugs is just about correctness and they don't
actually affect real life.


This patch (of 3):

This error path calls mpi_free() with an error pointer which will
crash.  Set the "in" pointer to a NULL instead.

Link: https://lore.kernel.org/20261202-digsig_send-v1-0-2797f094dac3@pereq.eu
Link: https://patch.msgid.link/20261202-digsig_send-v1-1-2797f094dac3@pereq.eu
Fixes: 03cdfaad491e ("lib/mpi: mpi_read_from_buffer(): return error code")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Nicolai Stange <nicstange@gmail.com>
Cc: Mimi Zohar <zohar@us.ibm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>
Cc: Clément Blaudeau <clement@cryspen.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Cc: <stable@vger.kernel.org>

 lib/digsig.c |    1 +
 1 file changed, 1 insertion(+)

--- a/lib/digsig.c~lib-digsig-fix-error-pointer-dereference-in-digsig_verify_rsa
+++ a/lib/digsig.c
@@ -131,6 +131,7 @@ static int digsig_verify_rsa(struct key
 	in = mpi_read_from_buffer(sig, &nret);
 	if (IS_ERR(in)) {
 		err = PTR_ERR(in);
+		in = NULL;
 		goto err;
 	}
 
_

Patches currently in -mm which might be from dan@pereq.eu are


