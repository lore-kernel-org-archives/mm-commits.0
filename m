Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942431;
	b=jvxMcSVCcK2hmXs1bb247zLrFuw+Ez7G2PzblTcr7nBCCAZ0LMtem2JDuD852wC+/J3e
	 kWLfKxCyqgBZFU3ISTlqDnhNuCiIYm1kn0SUh8ElaGU44M8FSqrZebzQ3T/32wmxkvuSY
	 NksKHSjfmwEfbWmMwEIUy/Wu7lyUKpivVLRrKfomr1ktzD2fNBgSytEa0a/QUoApmF/Ys
	 3h0dEXvGvIDz6Sj/ht7Xp+WQWhjivTyVvGiQOZox2jnb0t0goZWg0zedHY+ae8BR/2dTY
	 LAXUoCwbAnjCN79CeqaBkUl5oBHF/Oe0zGE1V5EfnC7ccmOtG3CnwFdpy4CK7UO5q3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942431;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ivBZ/uHnRBNumSZ8ajN7KBF6nQVTqdTODsJNM1TjIuA=;
	b=BO/WTGETYUok33yXN88wwvRhMILNC8Hnx3eCQbBAZVhN/VECdtRFqeMf6oeBAQkM4Zur
	 xS/kP8myNvE11uwOk01NqosOVZNw7RfLO6VvF7atJHq6IJzEW8YMFb5Jb5SXHXdkfsdhV
	 jUgB3irkekOGUa9AQtCEMvsA2es6nHOh1EtS2WMaOm/z6GmrtyKx4htwz+v/87YJG2Tbs
	 2yQMr55n5XY11TiJNBYjCDz8nmqujO2aEm/EHJ3t/kM9Sn0c2wJ/quXkw8zGyI9Wpp2sK
	 8jiYNCr2ttMS34vwjV+79YSykL74SPqbt7GNotbZaXePfUPLgiZrkuD2pvptdjUDCTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CF4I304e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B13606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CF4I304e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07DAF1F0092B;
	Thu, 10 Dec 2026 22:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942431;
	bh=ivBZ/uHnRBNumSZ8ajN7KBF6nQVTqdTODsJNM1TjIuA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=CF4I304eIFnGwhHj64Rq9rRw3/auQMHxdgF3hmbJl0ngCOCkJYXQNZrrV72MpgcA9
	 tIyGN8pZRYnuh8mvI/cUMHzwzaCXXALFsePUQ5Xxxa4EtlAjzRtMmwwlpBfMnzAaWo
	 NLNlt3cbGnnKdyU/9HqjxMeM4G/D5r1q1cicpp38=
Date: Thu, 10 Dec 2026 14:40:30 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,sj@kernel.org,
	nphamcs@gmail.com,joshua.hahnjy@gmail.com,hannes@cmpxchg.org,
	chengming.zhou@linux.dev,raizudeen.kerneldev@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123032512.6119-1-raizudeen.kerneldev@gmail.com>
References: <20261123032512.6119-1-raizudeen.kerneldev@gmail.com>
Subject: [merged mm-stable] mm-zswap-remove-dead-length-check-in-zswap_store_page.patch removed from -mm tree
Message-Id: <20261210224031.07DAF1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: zswap: remove dead length check in zswap_store_page()
has been removed from the -mm tree.  Its filename was
     mm-zswap-remove-dead-length-check-in-zswap_store_page.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: mm: zswap: remove dead length check in zswap_store_page()
Date: Mon, 23 Nov 2026 08:55:12 +0530

zswap_compress() never succeeds with entry->length == 0, so the condition
is always true.  Remove it.

Link: https://patch.msgid.link/20261123032512.6119-1-raizudeen.kerneldev@gmail.com
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Acked-by: Yosry Ahmed <yosry@kernel.org>
Acked-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>

 mm/zswap.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

--- a/mm/zswap.c~mm-zswap-remove-dead-length-check-in-zswap_store_page
+++ a/mm/zswap.c
@@ -1597,10 +1597,8 @@ static bool zswap_store_page(struct foli
 	entry->swpentry = page_swpentry;
 	entry->objcg = objcg;
 	entry->referenced = true;
-	if (entry->length) {
-		INIT_LIST_HEAD(&entry->lru);
-		zswap_lru_add(entry);
-	}
+	INIT_LIST_HEAD(&entry->lru);
+	zswap_lru_add(entry);
 
 	return true;
 
_

Patches currently in -mm which might be from raizudeen.kerneldev@gmail.com are


