Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794933;
	b=uGCp7gB87JU30LBELQG2V/yEjISghUaDxpyFcXKmEIZyqzNqrvArYZ7hhaiLgWQh4awT
	 3g9hzQUSrL8IqZTM8da6t+ebhwbp2EVX8CQjLUeXIN5x0+s9Q/fUHeyOeec/bGj1AVKhW
	 sclURBPYFLkOeKaBFoehcDJxAUwozwNatdNO/ukbNbm10QBsWZJu/uHrMxIeqQ181EgiU
	 rZcUZxn884RP5THNFFe6xI4isyImvUnmL/ohKNDqC8CcLA993JIEbyf/YD3pFp2KauZ9t
	 LuHi+V/KdzdThJaz8IGIJkhrMydAmBJPG2K12WJf/qHRXUb+3tm5aTSq2bTGVmHpL9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794933;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=yoJp0Wlz/VKpftL24/N1t5zkGMnHs8HEtXn1cD5PeAE=;
	b=iX8hyJ5vYIUJivzLGOmOXB36XZhsIkr/rYioOciIWFVUt11xHNYHv2lkVDPgV/ddf3xb
	 BSFqIw3LFqjVWXxVNPyFDppTQ+8uKq4c2X1luGrqOY+QBzYlsrs61YGJFCnsJa8oRBdF9
	 tUCy6mvLGpqtS2PGdBgZbkRQwJGQGtdngCVnB72NqWUXthqz0+gH63OJH8wTNco3Rs0Mv
	 h7u1bafRkMtk7x+nP9ze51G9+yYEgqoZu6ZUvqVeiwN0uts9KwY9PNwPmNPA5DOaINPGU
	 uVd3DNGBQ8KXvtpOk1zzDGjf/fV+9vM42faqlmVOj6Tdrv26SGlD29dORFKkKGAuW1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IpDx1Hjv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531C4606A333;
	Wed,  9 Dec 2026 05:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IpDx1Hjv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6071F0092B;
	Wed,  9 Dec 2026 05:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794933;
	bh=yoJp0Wlz/VKpftL24/N1t5zkGMnHs8HEtXn1cD5PeAE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=IpDx1Hjv1rzd2+nO7B2FjoaR6kyNy1cnSBfXKL3vPztyS4GZop+sejyi6NBTClbgm
	 FcECcn0UVr8vMnhO9wnvWE20yw/leuet/En1MOPtZSDY56ZWc1RE9wYnlOnevtw6WI
	 0q3JnNdsx575jHTS32ZP/qEZNfCxqNs0qI5Q5Oys=
Date: Tue, 08 Dec 2026 21:42:12 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,pjw@kernel.org,
	muchun.song@linux.dev,glider@google.com,elver@google.com,dvyukov@google.com,
	aou@eecs.berkeley.edu,alex@ghiti.fr,liuyun01@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <2fab8aaa82ab2004e706fd7ec8dac20427976457.1793242457.git.liuyun01@kylinos.cn>
References: <2fab8aaa82ab2004e706fd7ec8dac20427976457.1793242457.git.liuyun01@kylinos.cn>
Subject: [merged mm-stable] kfence-clear-the-pool-pointer-before-freeing-pages.patch removed from -mm tree
Message-Id: <20261209054213.1C6071F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: kfence: clear the pool pointer before freeing pages
has been removed from the -mm tree.  Its filename was
     kfence-clear-the-pool-pointer-before-freeing-pages.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jackie Liu <liuyun01@kylinos.cn>
Subject: kfence: clear the pool pointer before freeing pages
Date: Thu, 29 Oct 2026 10:57:42 +0800

Late initialization frees a failed pool before clearing __kfence_pool.
Slab allocations can reuse those pages in between and be mistaken for
KFENCE objects by is_kfence_address(), even though KFENCE is not enabled.

Clear __kfence_pool before freeing the pages, and use the saved address
for cleanup.

Link: https://patch.msgid.link/2fab8aaa82ab2004e706fd7ec8dac20427976457.1793242457.git.liuyun01@kylinos.cn
Fixes: b33f778bba5e ("kfence: alloc kfence_pool after system startup")
Signed-off-by: Jackie Liu <liuyun01@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: AlexandreGhiti <alex@ghiti.fr>
Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/kfence/core.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/kfence/core.c~kfence-clear-the-pool-pointer-before-freeing-pages
+++ a/mm/kfence/core.c
@@ -1052,16 +1052,17 @@ static int kfence_init_late(void)
 	free_contig_range(page_to_pfn(virt_to_page((void *)kfence_metadata_init)),
 			  nr_pages_meta);
 free_pool:
+	WRITE_ONCE(__kfence_pool, NULL);
 	free_contig_range(page_to_pfn(virt_to_page((void *)addr)),
 			  free_size / PAGE_SIZE);
 #else
 	free_pages_exact((void *)kfence_metadata_init, KFENCE_METADATA_SIZE);
 free_pool:
+	WRITE_ONCE(__kfence_pool, NULL);
 	free_pages_exact((void *)addr, free_size);
 #endif
 
 	kfence_metadata_init = NULL;
-	__kfence_pool = NULL;
 	return err;
 }
 
_

Patches currently in -mm which might be from liuyun01@kylinos.cn are


