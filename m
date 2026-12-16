Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381612;
	b=cYUgxBKdp0vEAjXx2XTaA77f6iudjh+FhsXnNxEZecp5Tx9++TnG2sGfwIUmrZgQAA9v
	 UFQwSccvUUzSy4iHWPCZn/3M2CBY3/9foVt8vm+/2i1zE5xmYzygpyxpz2bXasCzjZ0Cb
	 kZm4ZRhsX4Z2xX0Wm4+aWdlQMPZjrly17cRerqVJXT/kT1wR4wZOtYQpMzfPLLdTXVWeJ
	 U/cxq1Hj4puvPNh/2LnmzIItAJh8AqHSurEoCgLFOfj47YJnxO5Mu474C2VAo2FNLqe/N
	 7Ju7pQV/PeEncofVKaDRpIqWs1pNx0JuRKycj+1rKXKoBn8f9xNjw+Ol5s5SRvDnO9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381612;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=abUmXcB71VF/4IH4hV7Y6q67RWcYlAGXMSu8dk6awT4=;
	b=IB2Kmao7JuJD0sNA6Rlc5IluTWr23ufOgmXdueRVHi0xufD4g5he9MKSjBan9v6nZmOy
	 F29Y2IdO88qu9JcOe5P6IrKQgP0I8kXkTZ4btwI/swhfy8JjsGmuRQadkXo0eR7R0tMcU
	 HL+/o2/fQ1+6vnuiDDpD9RPIo6TeStPK8r/Q1Uzvff6EP0FLwW/r4kVL0mnH8f+xXNAaA
	 t+WWqo6B/99AmR0qkKDArQW6Yj3q24spkmg2V+hMCevROuVhTkERsIUK+iH/fiSwTo0K9
	 c7uoVzBIcLh33TSneywGRJFnBDvmPI6ZhNRiHzKRhmH1AyqyzqJ6pECJH3h3TRBIDVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mSpqKhrv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AEB606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mSpqKhrv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09EA51F00936;
	Wed, 16 Dec 2026 00:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381612;
	bh=abUmXcB71VF/4IH4hV7Y6q67RWcYlAGXMSu8dk6awT4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mSpqKhrvMpW80CDCZnTRr4WDW4AIKpPJSXwZLWEk5zoBUZhHg7dTmqmMC38cdLWWV
	 Zo4WS3DMGRWQZvR8LV1FDqc3Dsjd5mBWaCq/zvldAZOh1gWQu96e+tGr/bVqvfKBYz
	 //OcWltBsm3xbTAxS7CC7fVt2mWYvRURBZVSmDkI=
Date: Tue, 15 Dec 2026 16:40:11 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,dennis@kernel.org,cl@gentwo.org,
	ndokutovich@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212201547.38-1-ndokutovich@gmail.com>
References: <20261212201547.38-1-ndokutovich@gmail.com>
Subject: [merged mm-stable] percpu-add-kernel-doc-summary-for-pcpu_block_refresh_hint.patch removed from -mm tree
Message-Id: <20261216004012.09EA51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: percpu: add kernel-doc summary for pcpu_block_refresh_hint()
has been removed from the -mm tree.  Its filename was
     percpu-add-kernel-doc-summary-for-pcpu_block_refresh_hint.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: percpu: add kernel-doc summary for pcpu_block_refresh_hint()
Date: Sat, 12 Dec 2026 23:15:47 +0300

kernel-doc -Wall reports a missing initial short description for
pcpu_block_refresh_hint() (mm/percpu.c:765): the comment starts with the
bare function name and has no "function - description" summary.  Add one
so the generated MM API documentation has a summary for the function.

Link: https://patch.msgid.link/20261212201547.38-1-ndokutovich@gmail.com
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Dennis Zhou <dennis@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>

 mm/percpu.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/percpu.c~percpu-add-kernel-doc-summary-for-pcpu_block_refresh_hint
+++ a/mm/percpu.c
@@ -750,7 +750,7 @@ static void pcpu_chunk_refresh_hint(stru
 }
 
 /**
- * pcpu_block_refresh_hint
+ * pcpu_block_refresh_hint - refresh a block's free-space hints
  * @chunk: chunk of interest
  * @index: index of the metadata block
  *
_

Patches currently in -mm which might be from ndokutovich@gmail.com are


