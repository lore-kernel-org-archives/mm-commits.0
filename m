Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065561;
	b=vystagPxGWpOMfcptjY1y2COyIsNlXk8QOwzKdQYccH153ob983nNl9bDmsiwq9taFlT
	 dU0XSxg/vSMpdScvEG29pM8otsOc86xRRAZ5QtBrcfxROPaLN0YF/TVUHu60UaPtAlPb7
	 BMVUfiXMauMPMrV5GnYFMb+qscG8FamPg7maKN6J2c6ZcNtisMh75cZERTM+j7syrf9DU
	 87wz1ZSuA80ivr77O6vMr0kLaAUfA5KBU/s9JfQRh0+D/8uTF970I22KyJzfvaSJydxga
	 Z09tXYCoWtpzYz1VNcDlURBb9VAXTKFzG0NlVnkOxGxmOvLKlFGA+p/Aj8+fyFNaf+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065561;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+Y0bY/Qon7RgYVr9DWOnQA1MxF7XMJp1CwS1b+Hwh8c=;
	b=rf4Eeiw/SSbtlOL5jx4ciKj+sZ8aAkVc+WxYjUv0siZtGMgvURJFQTBHRo+uU6IdpeXa
	 CtyWMFgfjt4ew73eJ6D49/IKjODCep+gwoeTHQMZMQFJAVjfekPGlPIZ6RbgnbO/0VSwC
	 HaYBCICcqVI0OHLsv/HmL3S+0aFwRKca8vvrfSv9SiZ7JZqPT2EY+GegsTYgj9KNmvNqG
	 1VltUMM4m0kqsmvQIQ4U6Es432NayU8rOqWViUXmpDrunohJu3MyYTnqDueByipbr5Kjq
	 i1Xc8qMWIGGQWM4VRbdW94+1FggV9xsbNR+9uHQFgbgSRX1IY2fAVmteOTY5+Sil80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=B2GHUav9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25825606A327
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=B2GHUav9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35B01F00936;
	Sat, 12 Dec 2026 08:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065561;
	bh=+Y0bY/Qon7RgYVr9DWOnQA1MxF7XMJp1CwS1b+Hwh8c=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=B2GHUav9kaEZUtCICwnnQ7LGRF41TYr42TgDk7Pqz4wDrlh02mlC29oiAA4TiAJZj
	 kjVH0j31YzT1PyKRZtiIHhafTh1JoAFBPqN9pQtNzY/PRMdgjhIJWv9KQg12ind154
	 bg10pxewG1QKWRbtVPlDUL7wK12oD8Bulw2/L0hk=
Date: Sat, 12 Dec 2026 00:52:40 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-3-senozhatsky@chromium.org>
References: <20261201090703.1040645-3-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-validate-level-before-allocation-in-zstd_setup_params.patch removed from -mm tree
Message-Id: <20261212085240.E35B01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: validate level before allocation in zstd_setup_params()
has been removed from the -mm tree.  Its filename was
     zram-validate-level-before-allocation-in-zstd_setup_params.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: validate level before allocation in zstd_setup_params()
Date: Tue, 01 Dec 2026 18:06:35 +0900

zstd_setup_params() currently allocates ->drv_data before checking
params->level.  Validate params->level before allocating zstd_params and
compute zstd_get_cparams() only when a dictionary is present, so that we
can drop the error label.

Link: https://patch.msgid.link/20261201090703.1040645-3-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/backend_zstd.c |   24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

--- a/drivers/block/zram/backend_zstd.c~zram-validate-level-before-allocation-in-zstd_setup_params
+++ a/drivers/block/zram/backend_zstd.c
@@ -60,47 +60,43 @@ static int zstd_setup_params(struct zcom
 	zstd_compression_parameters prm;
 	struct zstd_params *zp;
 
-	zp = kzalloc_obj(*zp);
-	if (!zp)
-		return -ENOMEM;
-
-	params->drv_data = zp;
 	if (params->level == ZCOMP_PARAM_NOT_SET) {
 		params->level = zstd_default_clevel();
 	} else if (params->level < zstd_min_clevel() ||
 		   params->level > zstd_max_clevel()) {
 		pr_err("invalid compression level %d\n", params->level);
-		goto error;
+		return -EINVAL;
 	}
 
+	zp = kzalloc_obj(*zp);
+	if (!zp)
+		return -ENOMEM;
+
+	params->drv_data = zp;
 	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
-			       params->dict_sz);
-
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
+	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
 						  prm,
 						  zp->custom_mem);
 	if (!zp->cdict)
-		goto error;
+		return -EINVAL;
 
 	zp->ddict = zstd_create_ddict_byreference(params->dict,
 						  params->dict_sz,
 						  zp->custom_mem);
 	if (!zp->ddict)
-		goto error;
+		return -EINVAL;
 
 	return 0;
-
-error:
-	return -EINVAL;
 }
 
 static void zstd_destroy_cctx(struct zcomp_ctx *ctx)
_

Patches currently in -mm which might be from senozhatsky@chromium.org are


