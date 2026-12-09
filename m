Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836993;
	b=VSks0QyanedgjCsOI7i96kjLKtF65pMlkvgo82czCjUW4OccfeJu1jUu0wxpj1W8CBH5
	 zqmyD17b81d1HSURuKtQvWfHWjFeKY0orc6VYWH4pAvBl/qofPDWCHIWRedFjwIOoxMH+
	 fulh65UIUCw8xakhIGwpM+ElPRBJpJ49UYwN5U6d9R52ufcpUiHWrL4EdvR4K8grISvGM
	 PprOWSFjg59zZ/h6VmnBuTShVCMChW+3pR19DMwwWDywV7BlYzmeaK5ENWUb1igvhxNaM
	 WS04NFVWQ+0muD/zfDJCdqLjuZHnKlSCZo37I0AJnxM+TmlD8xQQF7Nuzl3L4I30DVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836993;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Zp48GtRhDoP8Ne5K1rAWpquWxgVWOP9vljtbfpL3K/w=;
	b=DmKxbFmSDU1B+rJVEivmva2U6EyizRrts+SpWpJKQHP8qIpp2xKYccKVmL93glCOD4t1
	 g2M+ogrm2X0PbpwSixbeyEOhhIIUm+LWxitOwaiEJSO/GmVrnqB7JyhsYNlYPuXDe9NJv
	 k8OPY/i0uo/GOvEr92ZQiwP88HEG/wMiHrBwDbTSXDV9hoHEB/hC0DIFTNZGF+VYd01fE
	 Ec8uwYGpqtCl38gmjnrXJPgJJNlirDT5QLai2MHJPROTWlt9REbrOgAYBi49f8K8U85HA
	 71eETFYPLLbLKK6L8uI2KPuNwzQiDoYmOEHBN6Vb5xmyeTEsKMMfIUifvgCdxeLX4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jYsMmHfD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429FE606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jYsMmHfD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50A31F0092B;
	Wed,  9 Dec 2026 17:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836992;
	bh=Zp48GtRhDoP8Ne5K1rAWpquWxgVWOP9vljtbfpL3K/w=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=jYsMmHfDCo/7NqNpYsgOqTCvAmNBrzqnYKVA6AJPHADbW3SjYBOOnBC25PQkBtkfZ
	 a97PRcsG1TKt3H6o3HvPNaGiISfcO78AO70pgHPXmIm8GlmW699vTdGFmSyrbd8owm
	 zNHd9NwPK7ToJv9S66AJZeO+E1KNJjWGvdHnpwLs=
Date: Wed, 09 Dec 2026 09:23:12 -0800
To: mm-commits@vger.kernel.org,mporter@kernel.crashing.org,
	james010kim@gmail.com,error27@gmail.com,alex.bou9@gmail.com,
	akpm@linux-foundation.org,Frank.Li@nxp.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103143759.1168880-1-Frank.Li@oss.nxp.com>
References: <20261103143759.1168880-1-Frank.Li@oss.nxp.com>
Subject: [merged mm-nonmm-stable] rapidio-use-dmaengine_desc_set_callback.patch removed from -mm tree
Message-Id: <20261209172312.C50A31F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: rapidio: use dmaengine_desc_set_callback()
has been removed from the -mm tree.  Its filename was
     rapidio-use-dmaengine_desc_set_callback.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Frank Li <Frank.Li@nxp.com>
Subject: rapidio: use dmaengine_desc_set_callback()
Date: Tue,  3 Nov 2026 09:37:56 -0500

Replace open-coded assignments to callback and callback_param fields of
struct dma_async_tx_descriptor with calls to the
dmaengine_desc_set_callback() helper in rio_mport_cdev driver.

No functional change intended. Prepare to make struct
dma_async_tx_descriptor private to the DMA engine.

Link: https://patch.msgid.link/20261103143759.1168880-1-Frank.Li@oss.nxp.com
Signed-off-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>
Cc: Alexandre Bounine <alex.bou9@gmail.com>
Cc: James Kim <james010kim@gmail.com>
Cc: Dan Carpenter <error27@gmail.com>

 drivers/rapidio/devices/rio_mport_cdev.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/rapidio/devices/rio_mport_cdev.c~rapidio-use-dmaengine_desc_set_callback
+++ a/drivers/rapidio/devices/rio_mport_cdev.c
@@ -717,8 +717,7 @@ static int do_dma_request(struct mport_d
 		goto err_out;
 	}
 
-	tx->callback = dma_xfer_callback;
-	tx->callback_param = req;
+	dmaengine_desc_set_callback(tx, dma_xfer_callback, NULL, req);
 
 	req->status = DMA_IN_PROGRESS;
 	kref_get(&req->refcount);
_

Patches currently in -mm which might be from Frank.Li@nxp.com are


