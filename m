Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794912;
	b=kmL69ehDWUD/QAxUFC1cVr6aNM/IZugHNmnt2LzrkpWFU11VKCZeFvRwo5s+Kxq2+MmC
	 zsfQAJ0UJ9r4KiGC9YTz9qwP5sJbJiR+gLWCB9lDrE1eu21z1AiokLsw5uQvgTZVU7Daj
	 kmXrzCJeDM2V+XLtXCa7iJUWcS6j5TWd5VM2J1i9cZdleLmjcE71ctV2agpETSq9qRpOc
	 xUxoNRFjLrVdUOuOclVoiLAB7rI24dA3kBDW0A+hcwSpIqrh9jVV99GcadFm1LxviJt2s
	 CeuB2JkSn6ZKT3gV81SmjuABtx+lyQNReyw62+vzQHAGHX8J+JI2g3vxjQ3+i2W8B+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794912;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qLscRIyYilmvdNrPI4WUrdiCftIgjJSV6nFlQ1kCjlI=;
	b=oVKbM/Qsp1CAgR0IvfVy300i9bi+YemHRqyOot6fANXVV6XmxekS+Aw90h+qgyLEZGWa
	 348pQ/ZL4xvfgLUz1MtdLowIgv6SVdtXXT1Bt+b5NagZbFCZwB7oJ31NuFIfznnf/S4qg
	 fqr5d7I7twxqJoNNMi2bpC5PO9fzt7WIqR0zzUnNfNIAKDj0zwxrc0yd9PGFltjandqzS
	 bAAaSYF+tjeWV9jaFEG51xkNVNPpzklItmdZVALt9kiw7KUGZjK4tiHgrWmHOiXBWzUxx
	 Y8qM5GMN7MEzk1o1qsywCFUMiXFx9PYVG0JelQKOCxFTDX7GX/iqZNa0hUaBpvtaWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E1xmxmx1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0D8606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E1xmxmx1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B88881F0092B;
	Wed,  9 Dec 2026 05:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794911;
	bh=qLscRIyYilmvdNrPI4WUrdiCftIgjJSV6nFlQ1kCjlI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=E1xmxmx13gIPJzBym0DKcaVMYj0DxBEDbZOqSzrpP0i5PvFGDIzvsBS1+LfX7aP6u
	 jNj+wPVRwAGmFxdJS6ZDqOOBMaWkEaGyUchm6/hlkFfGPufCBDk2WKcMk5HD4OnAhA
	 2n74K4JZrjRomqwEKxgJzioUPr9isWLVbwSZKnsc=
Date: Tue, 08 Dec 2026 21:41:51 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,terrelln@fb.com,
	shakeel.butt@linux.dev,senozhatsky@chromium.org,riel@surriel.com,
	nphamcs@gmail.com,herbert@gondor.apana.org.au,hannes@cmpxchg.org,
	dsterba@suse.com,davem@davemloft.net,chengming.zhou@linux.dev,alex@ghiti.fr,
	usama.arif@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261017160918.2738626-4-usama.arif@linux.dev>
References: <20261017160918.2738626-4-usama.arif@linux.dev>
Subject: [merged mm-stable] mm-zswap-use-stack-requests-for-synchronous-decompression.patch removed from -mm tree
Message-Id: <20261209054151.B88881F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: zswap: use stack requests for synchronous decompression
has been removed from the -mm tree.  Its filename was
     mm-zswap-use-stack-requests-for-synchronous-decompression.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Usama Arif <usama.arif@linux.dev>
Subject: mm: zswap: use stack requests for synchronous decompression
Date: Sat, 17 Oct 2026 09:08:55 -0700

With separate requests for compression and decompression, loads still
serialize on the per-CPU decompression mutex. A low-priority load that
is preempted after the codec drops its stream lock keeps holding the mutex
and stalls every other load on that CPU, including higher-priority ones.

Synchronous algorithms can use an on-stack request, so decompress with
one and take no zswap lock. All in-tree software compressors qualify.
The Crypto API enforces MAX_SYNC_COMP_REQSIZE during initialization,
so checking acomp_is_async() is sufficient. Asynchronous algorithms
keep the per-CPU request and mutex, which is still taken before the
zsmalloc read lock.

Reading the per-CPU context without the mutex is safe. Since
commit ef3c0f6cb798e ("mm: zswap: tie per-CPU acomp_ctx lifetime to the
pool"), it is set up before its CPU comes online and is not torn down
until the pool is destroyed. The codecs keep their own stream locks, and
crypto_acomp_decompress() rejects on-stack requests only for
asynchronous transforms, which never take this path.

For software compressors this drops the heap request added for
decompression. The on-stack request and wait take 216 bytes, which
makes the load path about 270 bytes deeper on x86-64. Asynchronous
algorithms pay this too.

Link: https://patch.msgid.link/20261017160918.2738626-4-usama.arif@linux.dev
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Nhat Pham <nphamcs@gmail.com>
Acked-by: Yosry Ahmed <yosry@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>
Cc: <chengming.zhou@linux.dev>
Cc: David Sterba <dsterba@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Nick Terrell <terrelln@fb.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: <alex@ghiti.fr>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: David S. Miller <davem@davemloft.net>

 mm/zswap.c |   82 ++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 56 insertions(+), 26 deletions(-)

--- a/mm/zswap.c~mm-zswap-use-stack-requests-for-synchronous-decompression
+++ a/mm/zswap.c
@@ -153,7 +153,7 @@ struct zswap_comp_ctx {
 struct crypto_acomp_ctx {
 	struct crypto_acomp *acomp;
 	struct zswap_comp_ctx comp;
-	struct zswap_acomp_req decomp;
+	struct zswap_acomp_req decomp;	/* unused with on-stack requests */
 };
 
 /*
@@ -803,6 +803,18 @@ static void zswap_entry_free(struct zswa
 /*********************************
 * compressed storage functions
 **********************************/
+static void zswap_set_acomp_req_callback(struct acomp_req *req,
+					 struct crypto_wait *wait)
+{
+	/*
+	 * if the backend of acomp is async zip, crypto_req_done() will wakeup
+	 * crypto_wait_req(); if the backend of acomp is scomp, the callback
+	 * won't be called, crypto_wait_req() will return without blocking.
+	 */
+	acomp_request_set_callback(req, CRYPTO_TFM_REQ_MAY_BACKLOG,
+				   crypto_req_done, wait);
+}
+
 static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
 				struct crypto_acomp *acomp)
 {
@@ -812,14 +824,7 @@ static int zswap_acomp_req_init(struct z
 		return -ENOMEM;
 
 	crypto_init_wait(&areq->wait);
-
-	/*
-	 * if the backend of acomp is async zip, crypto_req_done() will wakeup
-	 * crypto_wait_req(); if the backend of acomp is scomp, the callback
-	 * won't be called, crypto_wait_req() will return without blocking.
-	 */
-	acomp_request_set_callback(areq->req, CRYPTO_TFM_REQ_MAY_BACKLOG,
-				   crypto_req_done, &areq->wait);
+	zswap_set_acomp_req_callback(areq->req, &areq->wait);
 
 	mutex_init(&areq->mutex);
 	return 0;
@@ -860,9 +865,12 @@ static int zswap_cpu_comp_prepare(unsign
 	if (ret)
 		goto req_fail;
 
-	ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
-	if (ret)
-		goto req_fail;
+	/* Skip the per-CPU request when decompression can use the stack. */
+	if (acomp_is_async(acomp_ctx->acomp)) {
+		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
+		if (ret)
+			goto req_fail;
+	}
 
 	return 0;
 
@@ -959,19 +967,14 @@ unlock:
 	return comp_ret == 0 && alloc_ret == 0;
 }
 
-static bool zswap_decompress(struct zswap_entry *entry, struct folio *folio)
+static bool __zswap_decompress(struct zswap_entry *entry,
+			       struct zswap_pool *pool, struct acomp_req *req,
+			       struct crypto_wait *wait, struct folio *folio)
 {
-	struct zswap_pool *pool = zswap_entry_pool(entry);
 	struct scatterlist input[2]; /* zsmalloc returns an SG list 1-2 entries */
 	struct scatterlist output;
-	struct crypto_acomp_ctx *acomp_ctx;
 	int ret = 0, dlen;
 
-	if (WARN_ON_ONCE(!pool))
-		return false;
-
-	acomp_ctx = raw_cpu_ptr(pool->acomp_ctx);
-	mutex_lock(&acomp_ctx->decomp.mutex);
 	zs_obj_read_sg_begin(pool->zs_pool, entry->handle, input, entry->length);
 
 	/* zswap entries of length PAGE_SIZE are not compressed. */
@@ -988,15 +991,13 @@ static bool zswap_decompress(struct zswa
 	} else {
 		sg_init_table(&output, 1);
 		sg_set_folio(&output, folio, PAGE_SIZE, 0);
-		acomp_request_set_params(acomp_ctx->decomp.req, input, &output,
-					 entry->length, PAGE_SIZE);
-		ret = crypto_acomp_decompress(acomp_ctx->decomp.req);
-		ret = crypto_wait_req(ret, &acomp_ctx->decomp.wait);
-		dlen = acomp_ctx->decomp.req->dlen;
+		acomp_request_set_params(req, input, &output, entry->length, PAGE_SIZE);
+		ret = crypto_acomp_decompress(req);
+		ret = crypto_wait_req(ret, wait);
+		dlen = req->dlen;
 	}
 
 	zs_obj_read_sg_end(pool->zs_pool, entry->handle);
-	mutex_unlock(&acomp_ctx->decomp.mutex);
 
 	if (!ret && dlen == PAGE_SIZE)
 		return true;
@@ -1010,6 +1011,35 @@ static bool zswap_decompress(struct zswa
 	return false;
 }
 
+static bool zswap_decompress(struct zswap_entry *entry, struct folio *folio)
+{
+	struct zswap_pool *pool = zswap_entry_pool(entry);
+	struct crypto_acomp_ctx *acomp_ctx;
+	bool ret;
+
+	if (WARN_ON_ONCE(!pool))
+		return false;
+
+	acomp_ctx = raw_cpu_ptr(pool->acomp_ctx);
+	/*
+	 * Use a private on-stack request when the transform supports it.
+	 * Otherwise serialize decompression on the shared per-CPU request.
+	 */
+	if (!acomp_ctx->decomp.req) {
+		ACOMP_REQUEST_ON_STACK(req, acomp_ctx->acomp);
+		DECLARE_CRYPTO_WAIT(wait);
+
+		zswap_set_acomp_req_callback(req, &wait);
+		return __zswap_decompress(entry, pool, req, &wait, folio);
+	}
+
+	mutex_lock(&acomp_ctx->decomp.mutex);
+	ret = __zswap_decompress(entry, pool, acomp_ctx->decomp.req,
+				 &acomp_ctx->decomp.wait, folio);
+	mutex_unlock(&acomp_ctx->decomp.mutex);
+	return ret;
+}
+
 /*********************************
 * writeback code
 **********************************/
_

Patches currently in -mm which might be from usama.arif@linux.dev are

fs-proc-task_mmu-read-the-pmd-once-in-smaps_pmd_entry.patch
fs-proc-task_mmu-dont-read-young-dirty-from-a-non-present-pmd-in-smaps.patch
fs-proc-task_mmu-account-device-private-pmds-as-present-in-smaps.patch

