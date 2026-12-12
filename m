Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065596;
	b=PB7p8YssRzgA/FnzZBTyvmyIzeX1JTRBuaQ3IX0qlLK0mk1KjoEqxecr7dat9jSKILQ2
	 JeMqO7Ct7ZRkl3Bg9F+rcJqqHS7TCzxHYW4DVgydR87vkw20CbKbTfZciwPT5NDIdEkNu
	 cQx1fTQDp0PbevUUAxhXbLKPrceoKkLrRM9ftYE5PpjPLbhL96Cbu0pFm6nxYepwJt0Uf
	 0N1R1vE8mPAeNezuMpRqZd58h1tiLd2Mtjcy6paRmCiYaqHttWglhE5oCuZmGSWahVU9n
	 wjkwBJrAk8ukG7M/2VmJPzdVWt+6/ZNEC97fgr+OgOpAAyWtHyC2jlwusOETJV/OWPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065596;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fgvwqdNmaudbJWrw8fMMIPCHVvs292jIou69FYjhXZk=;
	b=2DDdXyBAb+n53SS5Ba9VjIJp6bqTDuFKlgTgYi54GIz1i8dzVXMzFb44DWX911/RI9My
	 haChW6/8DteKAm5dLiRh7vNSkG7h4EZw3Yerj9goaz8f3qqZskWADAU3sr0n2CKDG0ZYF
	 kdlmkQCbouJXdDfub8/zsn9DokpEbdVZ0KRJJQsmIjONnfiKtBo6M+qlTjCUzeV12T19g
	 FPXCIbkcHni5zdLwBxuUJH1W2CFQ1BLPkhNVn0gFk1A106gVt094qIJhHCG9j0e2v6pfC
	 HLL8x6lA7z5vkKPUigZGspbCMrS5JDtFwGYopNlPg0q+8464WFpcGTYyfqwklrTP5kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jH4gQas1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9D6606A31A;
	Sat, 12 Dec 2026 08:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jH4gQas1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5349A1F00936;
	Sat, 12 Dec 2026 08:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065596;
	bh=fgvwqdNmaudbJWrw8fMMIPCHVvs292jIou69FYjhXZk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=jH4gQas1JoAl2amqSWAPiyAAhDk1a41amo63I+EOBWzOxiUW+hVKswNJe2mIGiix8
	 IsdCF94IMOn8Z9eYlWT3sjCD+xS3bKzv6v7jgM4tXeyqhZbA6v4bPDcXOyCiTqEOO2
	 X2/A9UlffFXCt+P5JqmSJ5VPB6WeMIUnODu4kTRw=
Date: Sat, 12 Dec 2026 00:53:15 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,leon@kernel.org,
	jgg@ziepe.ca,akpm@linux-foundation.org,zihengw03@163.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205074354.83986-1-zihengw03@163.com>
References: <20261205074354.83986-1-zihengw03@163.com>
Subject: [merged mm-stable] lib-test_hmm-hold-devmem_lock-in-dmirror_fops_release.patch removed from -mm tree
Message-Id: <20261212085316.5349A1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/test_hmm: hold devmem_lock in dmirror_fops_release()
has been removed from the -mm tree.  Its filename was
     lib-test_hmm-hold-devmem_lock-in-dmirror_fops_release.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ziheng Wei <zihengw03@163.com>
Subject: lib/test_hmm: hold devmem_lock in dmirror_fops_release()
Date: Sat,  5 Dec 2026 15:43:54 +0800

dmirror_fops_release() iterates mdevice->devmem_chunks[0..devmem_count-1]
and calls dmirror_device_evict_chunk() without holding
mdevice->devmem_lock.  A concurrent HMM_DMIRROR_RELEASE ioctl calling
dmirror_device_remove_chunks() under devmem_lock can free each chunk and
the devmem_chunks array while dmirror_fops_release() is walking them,
causing a use-after-free.

Protect the devmem_chunks walk in dmirror_fops_release() with
mdevice->devmem_lock, matching dmirror_device_remove_chunks().

Found by LLM-assisted static analysis.

Link: https://patch.msgid.link/20261205074354.83986-1-zihengw03@163.com
Fixes: 744dd97752ef ("lib: test_hmm: evict device pages on file close to avoid use-after-free")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261205155023.075eafd003c2d06fee0d88c3@linux-foundation.org
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: <stable@vger.kernel.org>

 lib/test_hmm.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/lib/test_hmm.c~lib-test_hmm-hold-devmem_lock-in-dmirror_fops_release
+++ a/lib/test_hmm.c
@@ -245,6 +245,7 @@ static int dmirror_fops_release(struct i
 
 	mmu_interval_notifier_remove(&dmirror->notifier);
 
+	mutex_lock(&mdevice->devmem_lock);
 	if (mdevice->devmem_chunks) {
 		for (i = 0; i < mdevice->devmem_count; i++) {
 			struct dmirror_chunk *devmem =
@@ -253,6 +254,7 @@ static int dmirror_fops_release(struct i
 			dmirror_device_evict_chunk(devmem);
 		}
 	}
+	mutex_unlock(&mdevice->devmem_lock);
 
 	xa_destroy(&dmirror->pt);
 	kfree(dmirror);
_

Patches currently in -mm which might be from zihengw03@163.com are


