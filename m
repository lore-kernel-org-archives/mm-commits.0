Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795010;
	b=dvZkhlqM3XIZTnEYGj5u/qlnSt5kKhlKVNcKmXUz+CD9FIk807a4SgYnVeKKuobNSkQQ
	 hXVLFfWuSqIGPb6vfWfss193FIsu7RhRNLp08u6NudXvxrp9MgsJ9/1k7Bh07RH+PwGDI
	 QDDjafLPyf3Q0gTDadAmCKy3KSc4xBWFaicrsaLmEJFvJ2/vtnQZTydCtHgjTrZ91rcww
	 fYLEJme5cCp+QUXjj6P2mf6gnVsA7pnJYzEo6/BW7bfrVsx0JD0e5o3o3fIpreXh0k+Cz
	 F0CfeQgMQbi/rRVAdaU3x1EE0AV1VYH96nQecRSmDydoFO/vEYoAzHkpVa3mZv2C38A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795010;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uz1PjFhvskVB3+OXiHlST3O9yoNr6m+FNVoLiqwCIEk=;
	b=PERc8+KsLqBJwyc1uxxBEG79rspizpjNuIXV62IopZefAKqCG2RH65hOdQ5hCO/Y22vr
	 /6D3nL3Hq4MKJEwId2FixchE6jzMlb5ZAZm4L7Ah2PDpFowtL8K1oBDQZMP4Hqvw4GS+K
	 so6U3WXdDIFncXXU6lEpwZuWOQxsyxaiHCoS6sUhkADh95ybHuwDXdfFcDJOMMFY/2JVc
	 gMS/AGyy/+dljvF1ZESZ9V6IBJtw0lp0jQfVRwVV2BwvSKPR/iIR+v75nUoVRNxtZ3+FL
	 8ofw9LruMvfS3XmL4jTtuyMFgpaGF5oxOzPwwPeEUIzV4xKriVOK2V5FC9hKSAe9Vng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="H/8PAZjk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F072A606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=H/8PAZjk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAC751F0092B;
	Wed,  9 Dec 2026 05:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795009;
	bh=uz1PjFhvskVB3+OXiHlST3O9yoNr6m+FNVoLiqwCIEk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=H/8PAZjkDtKuPaURdH0HsEpv0Ylxcjl1g/H2coMvQ2BwNJKwo1p+VEmS0gwQ/ZK/S
	 ut2eVe35hJcmvHZFfHrx82XHm4ejkQBfV8FgHwT9vjjjANL1pUx/AVpDa8FKJ8L8Qx
	 l51XLMov/ovtXQUJV+3GGALDRf37s7c7oJ8Pwsew=
Date: Tue, 08 Dec 2026 21:43:29 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,corbet@lwn.net,adrianhuang0701@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102152849.96057-4-sj@kernel.org>
References: <20261102152849.96057-4-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-usage-fix-incorrect-option-syntax-in-perf-example.patch removed from -mm tree
Message-Id: <20261209054329.BAC751F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/usage: fix incorrect option syntax in perf example
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-usage-fix-incorrect-option-syntax-in-perf-example.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Subject: Docs/admin-guide/mm/damon/usage: fix incorrect option syntax in perf example
Date: Mon, 02 Nov 2026 07:28:47 -0800

The kill command in the DAMON documentation uses an incorrect
option syntax in the perf example.

Use kill -9 instead of kill 9 to correctly send SIGKILL to
the perf process.

Link: https://patch.msgid.link/20261102152849.96057-4-sj@kernel.org
Signed-off-by: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>

 Documentation/admin-guide/mm/damon/usage.rst |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/Documentation/admin-guide/mm/damon/usage.rst~docs-admin-guide-mm-damon-usage-fix-incorrect-option-syntax-in-perf-example
+++ a/Documentation/admin-guide/mm/damon/usage.rst
@@ -749,7 +749,7 @@ show results using tracepoint supporting
     # echo on > kdamonds/0/state
     # perf record -e damon:damon_aggregated &
     # sleep 5
-    # kill 9 $(pidof perf)
+    # kill -9 $(pidof perf)
     # echo off > kdamonds/0/state
     # perf script
     kdamond.0 46568 [027] 79357.842179: damon:damon_aggregated: target_id=0 nr_regions=11 122509119488-135708762112: 0 864
_

Patches currently in -mm which might be from adrianhuang0701@gmail.com are

fs-proc-task_mmu-avoid-spurious-seq_file-warning-on-interrupted-vma-lookup.patch

