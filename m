Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795135;
	b=v+qGygJkMnpR4kARBHZgPyVpy3fx8SvH2v1r0rmRNFBZLnp6hWFZjsBj0VPO/gc6aZtM
	 MEH2UYZSmztjRpmcTL+/Wk5jO9xzNdRGb/cHQ69cEb++E4aMUryBQsV8H5UhAm9axrDcI
	 5iUG0olhW9pREB7alddxA7U/QnM94oB84yzx4okoeWYcprJf6uWiy6SUnV8zhl4uxH++Q
	 6/fJ1Qh3uNxxibzTPJGFfzPdGL5KhovklI7aW+Y0ge6LkjWWYbCbAFZ09NUnwv62agkuQ
	 nMye3R0xgGCa4TlQT1CgBreFsRZJ1IB1hQ0USZcXZFoQ+dCyQEzUHs9MEmSUEicMuHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795135;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=wNf+XZGT7UVEqQuoDj3fzK3PNwaELqYhjPwFwj5vnDg=;
	b=gVHq+MPPnVoLBOPc8uCbpDRsU1H6bnuUbLC/5YtJ/kmKqn13Ja2QytvWR6HB7SM6IeC+
	 3EV0dMW+qLXD1WlIAVwInzCEZwo53NZKecWUOQkHR8PypuAZVNOQrmoplwLr/yPAp5tpH
	 ifX+O49KwtnZAkk2BBu0z/PptTLU6cnNZsH17px0uAYjQFh4VMQCSTmav6hLDvM78PVY7
	 UYnUhUjgqxrzimUAKHZH6kFUL5I3YMfwr0EzURkvc3/Ao8ekfDVutMX96pPoyR+mzKJZB
	 WbCznjIuqCwrsd5HoZjaN9mBjLZ7Pk8qGengZMHn4Q4Aylwx7nKW+EzhIUHi6F3SvMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BNaaXIee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5A7606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BNaaXIee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECA6F1F00A04;
	Wed,  9 Dec 2026 05:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795135;
	bh=wNf+XZGT7UVEqQuoDj3fzK3PNwaELqYhjPwFwj5vnDg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BNaaXIee0VjSpl3pXd0L2DJTH7YxwCI/6I3+JMYGsKbsWuanCu1SHeBxPwZpBXZ2/
	 r7uSUy7tbTA/4PpxGxDNehqBJXjaN0DDB9krY6cB4LBlqzxrmL3Ij+c8ICGEbknDyl
	 sYCzSg0pf9MzeMqnIWkwoDidITbZL6lJDH9/mcZY=
Date: Tue, 08 Dec 2026 21:45:34 -0800
To: mm-commits@vger.kernel.org,zhangbo56@xiaomi.com,richardycc@google.com,
	minchan@kernel.org,hdanton@sina.com,bgeffon@google.com,baohua@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261025021839.1542805-8-senozhatsky@chromium.org>
References: <20261025021839.1542805-8-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-lz4hc-pre-initialize-dictionary-stream-in-setup_params.patch removed from -mm tree
Message-Id: <20261209054534.ECA6F1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: lz4hc: pre-initialize dictionary stream in setup_params
has been removed from the -mm tree.  Its filename was
     zram-lz4hc-pre-initialize-dictionary-stream-in-setup_params.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: lz4hc: pre-initialize dictionary stream in setup_params
Date: Sun, 25 Oct 2026 11:18:23 +0900

Pre-initialize the dictionary stream once in lz4hc_setup_params(), store
it in params->drv_data, and memcpy() it into the per-CPU stream before
LZ4_compress_HC_continue(), matching backend_lz4.  This avoids resetting
and hashing the dictionary on every page compression.

This also rejects dictionaries larger than 64 KB at device init time
(matching backend_lz4), instead of failing every page compression with
-EINVAL.

Link: https://patch.msgid.link/20261025021839.1542805-8-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hillf Danton <hdanton@sina.com>

 drivers/block/zram/backend_lz4hc.c |   31 ++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

--- a/drivers/block/zram/backend_lz4hc.c~zram-lz4hc-pre-initialize-dictionary-stream-in-setup_params
+++ a/drivers/block/zram/backend_lz4hc.c
@@ -18,10 +18,20 @@ struct lz4hc_ctx {
 
 static void lz4hc_release_params(struct zcomp_params *params)
 {
+	LZ4_streamHC_t *dict_stream = params->drv_data;
+
+	params->drv_data = NULL;
+	if (!dict_stream)
+		return;
+
+	vfree(dict_stream);
 }
 
 static int lz4hc_setup_params(struct zcomp_params *params)
 {
+	LZ4_streamHC_t *dict_stream;
+	int ret;
+
 	if (params->level == ZCOMP_PARAM_NOT_SET) {
 		params->level = LZ4HC_DEFAULT_CLEVEL;
 	} else if (params->level < 1 || params->level > LZ4HC_MAX_CLEVEL) {
@@ -35,6 +45,21 @@ static int lz4hc_setup_params(struct zco
 		return -EINVAL;
 	}
 
+	if (!params->dict || !params->dict_sz)
+		return 0;
+
+	dict_stream = vzalloc(sizeof(*dict_stream));
+	if (!dict_stream)
+		return -ENOMEM;
+
+	LZ4_resetStreamHC(dict_stream, params->level);
+	ret = LZ4_loadDictHC(dict_stream, params->dict, params->dict_sz);
+	if (ret != params->dict_sz) {
+		vfree(dict_stream);
+		return -EINVAL;
+	}
+	params->drv_data = dict_stream;
+
 	return 0;
 }
 
@@ -93,11 +118,7 @@ static int lz4hc_compress(struct zcomp_p
 				      zctx->mem);
 	} else {
 		/* Cstrm needs to be reset */
-		LZ4_resetStreamHC(zctx->cstrm, params->level);
-		ret = LZ4_loadDictHC(zctx->cstrm, params->dict,
-				     params->dict_sz);
-		if (ret != params->dict_sz)
-			return -EINVAL;
+		memcpy(zctx->cstrm, params->drv_data, sizeof(*zctx->cstrm));
 		ret = LZ4_compress_HC_continue(zctx->cstrm, req->src, req->dst,
 					       req->src_len, req->dst_len);
 	}
_

Patches currently in -mm which might be from senozhatsky@chromium.org are

zsmalloc-free-a-zspages-pages-in-one-batch.patch
zram-keep-the-hot-statistics-per-cpu.patch
zram-do-not-modify-cont-sysfs-store-buffers.patch
zram-avoid-rollback-uaf-in-zcomp_cpu_up_prepare.patch
zram-publish-streams-under-lock-in-zcomp_cpu_up_prepare.patch
zram-allocate-comp-only-if-it-is-supported.patch
zram-validate-level-before-allocation-in-zstd_setup_params.patch
zram-defer-wb_ctl-allocation-in-writeback_store.patch
zram-remove-out-label-in-recompress_store.patch
zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch
zram-respect-80-cols-limit-in-zram_meta_alloc.patch
zram-rename-mark_idle-to-mark_slots_idle.patch
zsmalloc-fix-spdx-license-identifier.patch
zram-use-spdx-license-identifier.patch
maintainers-add-mm-and-block-lists-to-zram-entry.patch

