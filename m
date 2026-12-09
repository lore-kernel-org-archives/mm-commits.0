Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795080;
	b=kDFX7Ol3QipnwqlZMxW3+366/SfPFNSbUOYKpdxt/tLWEa+Q9hSVKnwll7rhPIUnuXcg
	 ipL923pgOP3oUUN7X0bJbNUOX0N38EKUb95hkzOw2ZDZSHIgGxbV7wpJRR2tRYK7muZtg
	 Zo838uytO9V7nhyXZfaR5fLTQ8hZZ9HVoDC1uy6fBLXRMhnpLpxWt34zonYHIIoTNe6OM
	 CzryyiUZaJf+uuHvQ/RfsJEMUyCi0+bWdCzhqxWLmMaIBPD7Z+yxoyIFMmrNiIP83c39h
	 rRky8EanBr2VF9rOzvy1GYuUHjsmmfFNg2tGh10zBgGsFqHWaB6uFpq9jP6FpdtsW5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795080;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4Am5QoSijo4CL2r35/WsiU2gOa5pNAgXnqccF1+EEFw=;
	b=EO2IYFsvAH/TF5c7S5sJDUOUoI9CNPiBw3t1YRr3bUZfMQLDmn0WsrqzBMVJTEEm/faw
	 +xhgaQSziEQ8eVIJ3GG/q6xICZbrX7FomQjiVGuHRbWKNvpueC3SO2m6qnlmcS135bNXh
	 ThYI9Rr9SpVyi4K+HBgXbbanAncqh4Nye4MoQAN5tjQiO3xJZ5wtF5vtgKOJw2sG4z0zt
	 eX2prtxbZRpLQrAeHVk8F2e+zAaM74Cj4hWY8bJE9EjpXjjbr3ixfgCZ4Spgklz47YQs4
	 BlwgHQXdDp+YtHayN5M7NkxTobkoXGHQG9yn/a8aldmwTx/GuekrbJ79+w6fywdyvLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TuBfOunW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA097606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TuBfOunW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36A5D1F0092B;
	Wed,  9 Dec 2026 05:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795080;
	bh=4Am5QoSijo4CL2r35/WsiU2gOa5pNAgXnqccF1+EEFw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TuBfOunWv3Bs2+RZ0LQlYaHZbL+hJr4ZLgcAlwDIR3A6uWWqLXDWz0X2h2OXhCJzz
	 ae+FldUt3qO3nmpYU++z1IhqbjVvn4caXNEZV1bEmfP9OsaoxoRJabGtw0ICv/TpiK
	 vUcNYjTnX6B9J6DU1n47hd8JpJyVWbVCU30vKXEM=
Date: Tue, 08 Dec 2026 21:44:39 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,sj@kernel.org,
	shivankg@amd.com,nphamcs@gmail.com,hannes@cmpxchg.org,
	chengming.zhou@linux.dev,suseendranb@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022232734.496064-1-suseendranb@google.com>
References: <20261022232734.496064-1-suseendranb@google.com>
Subject: [merged mm-stable] mm-zswap-validate-dlen-and-normalize-comp_ret-on-compression-success.patch removed from -mm tree
Message-Id: <20261209054440.36A5D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/zswap: validate dlen and normalize comp_ret on compression success
has been removed from the -mm tree.  Its filename was
     mm-zswap-validate-dlen-and-normalize-comp_ret-on-compression-success.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Suseendran Bhaskaran <suseendranb@google.com>
Subject: mm/zswap: validate dlen and normalize comp_ret on compression success
Date: Thu, 22 Oct 2026 23:27:33 +0000

In zswap_compress(), dlen is only meaningful when compression succeeds
(!comp_ret), as compressors do not consistently set req->dlen on error
(e.g. zstd, 842, and qat set dlen = 0; lz4, lz4hc, lzo, lzo-rle,
deflate, and iaa leave dlen at PAGE_SIZE; hisi_zip sets dlen to the
hardware-reported produced bytes).

When !comp_ret and dlen == PAGE_SIZE with zswap writeback disabled,
zswap_compress() sets comp_ret to -EINVAL instead of -ENOSPC,
miscounting the page under reject_compress_fail instead of
reject_compress_poor.

When !comp_ret, set comp_ret = -ENOSPC if dlen == PAGE_SIZE, or
comp_ret = -EINVAL if WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE). This
allows simplifying the failure check to 'if (comp_ret)' and dropping
the ternary assignment in the writeback-disabled path.

Link: https://patch.msgid.link/20261022232734.496064-1-suseendranb@google.com
Fixes: dca4437a5861 ("mm/zswap: store <PAGE_SIZE compression failed page as-is")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: "Garg, Shivank" <shivankg@amd.com>

 mm/zswap.c |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/mm/zswap.c~mm-zswap-validate-dlen-and-normalize-comp_ret-on-compression-success
+++ a/mm/zswap.c
@@ -921,6 +921,12 @@ static bool zswap_compress(struct folio
 	comp_ret = crypto_wait_req(crypto_acomp_compress(comp_ctx->areq.req),
 				   &comp_ctx->areq.wait);
 	dlen = comp_ctx->areq.req->dlen;
+	if (!comp_ret) {
+		if (dlen == PAGE_SIZE)
+			comp_ret = -ENOSPC;
+		else if (WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE))
+			comp_ret = -EINVAL;
+	}
 
 	/*
 	 * If a page cannot be compressed into a size smaller than PAGE_SIZE,
@@ -929,11 +935,10 @@ static bool zswap_compress(struct folio
 	 * only adds metadata overhead.  swap_writeout() will put the page back
 	 * to the active LRU list in the case.
 	 */
-	if (comp_ret || !dlen || dlen >= PAGE_SIZE) {
+	if (comp_ret) {
 		rcu_read_lock();
 		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
 			rcu_read_unlock();
-			comp_ret = comp_ret ? comp_ret : -EINVAL;
 			goto unlock;
 		}
 		rcu_read_unlock();
_

Patches currently in -mm which might be from suseendranb@google.com are


