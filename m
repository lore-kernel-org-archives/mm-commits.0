Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422825;
	b=cJS+lU5PR3qCHAMrZwYIil5Pb/tW4Xoxzh+jbYBB1o4WEqbxNTNIfaUGJxBo3hyp8J0e
	 efhYUVu1AB9gK3+YhbUUpkhrC76jS8wPeg78XfLVjifZBjza94Su/MO91sTvWYQbFjNa6
	 EEFkoD6CgMjFxOuzhEuhNejUpqVFb59IcBzA0vCCO7d09dBe42apnfAvUS4H8l2CkDE+d
	 MyxgTGK+/7nx9mfJun+jN/2Nnni1IlXEnYn+uu0XE4lFmDWvR8nNBF25KY3U/Y85oXYqA
	 28eBbMixArkV0urfGY+hZ9LWr7+aBx0P/Mbzr0FQcXSFqy7Kj6sILmPKRzn/xU6sn4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422825;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=VssKiVL4cBV1N+Z1twdxqbGLHRI3xVjWMejpo7GXvzE=;
	b=jrsxhZheORjBFkfWqadjot29qUX7DFWeQuzKxNOTrqf7Qg4iP5caq+5mH2QVpOPoAUux
	 4R18TH92CQO0gtfXJ8tT2ZNqQ4tmudsQZopzhKvXH5ZSMhtLJoUqY8pzY4TAEpPkpwL4v
	 jiLy5UUhyKSN8HCPSK+TqwAlwcX1JkQTVu6j/FHNNbzm+RQbL6362bPv0JmLGIMEyD0DI
	 GPayiZrkv4VMrxfKsDJ1t1Ls4b9zHoNtKsYmfbAHWqCJyfP5siYS9ssgv7zdWK7Drqodd
	 P0H86OXD7buPoyi/KfFP5+GQS84VjrT2mKW1OfntuCoRRCeSZIIEKgWzj670b2uZq7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HeMFvauP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650FC606A31F;
	Mon, 28 Dec 2026 01:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HeMFvauP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674661F000DA;
	Mon, 28 Dec 2026 01:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798422824;
	bh=VssKiVL4cBV1N+Z1twdxqbGLHRI3xVjWMejpo7GXvzE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HeMFvauPDMFDhwDM82SUipgoRKuEtEYMMf84kLc6GeM8x95d+EZ0QyPqeN7mFafUH
	 7mj0wb/KVwe7UIYVWkKymGE3+IfdpYfBr9ZLjNbPOLCytlxK54yXxDs61itJyDpfVg
	 +1Px/u48w+JjARD9puCy2nVgVTNrVl0MLisJhQlI=
Date: Sun, 27 Dec 2026 17:53:43 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,stable@vger.kernel.org,
	rppt@kernel.org,mhocko@suse.com,liam@infradead.org,david@kernel.org,
	nicolebarnes6102@outlook.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <DM5PR20MB213466DD20C3082D6CC7BC2AD25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB213466DD20C3082D6CC7BC2AD25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
Subject: + mm-cma_debug-use-debugfs_create_u32-for-order_per_bit.patch added to mm-hotfixes-unstable branch
Message-Id: <20261228015344.674661F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/cma_debug: use debugfs_create_u32() for order_per_bit
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-cma_debug-use-debugfs_create_u32-for-order_per_bit.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-cma_debug-use-debugfs_create_u32-for-order_per_bit.patch

This patch will later appear in the mm-hotfixes-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: luna chan <nicolebarnes6102@outlook.com>
Subject: mm/cma_debug: use debugfs_create_u32() for order_per_bit
Date: Wed, 16 Dec 2026 11:26:37 +0000

cma_debugfs_add_one() registers the order_per_bit debugfs file with
cma_debugfs_fops and passes &cma->order_per_bit as private data. 
cma_debugfs_get() casts that pointer to unsigned long * and reads an
unsigned long, while struct cma defines order_per_bit as unsigned int.

On 64-bit architectures, reading order_per_bit performs an 8-byte load
from a 4-byte field and reads 4 bytes past order_per_bit into the adjacent
spinlock_t lock.  Userspace sees corrupted non-zero values that change
after lock acquisitions on that CMA area.

Use debugfs_create_u32() for order_per_bit so debugfs performs a 32-bit
read and keeps the same decimal output format.

Link: https://patch.msgid.link/DM5PR20MB213466DD20C3082D6CC7BC2AD25E2@DM5PR20MB2134.namprd20.prod.outlook.com
Fixes: 28b24c1fc8c2 ("mm: cma: debugfs interface")
Signed-off-by: luna chan <nicolebarnes6102@outlook.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: <stable@vger.kernel.org>

 mm/cma_debug.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/mm/cma_debug.c~mm-cma_debug-use-debugfs_create_u32-for-order_per_bit
+++ a/mm/cma_debug.c
@@ -170,8 +170,7 @@ static void cma_debugfs_add_one(struct c
 	debugfs_create_file("alloc", 0200, tmp, cma, &cma_alloc_fops);
 	debugfs_create_file("free", 0200, tmp, cma, &cma_free_fops);
 	debugfs_create_file("count", 0444, tmp, &cma->count, &cma_debugfs_fops);
-	debugfs_create_file("order_per_bit", 0444, tmp,
-			    &cma->order_per_bit, &cma_debugfs_fops);
+	debugfs_create_u32("order_per_bit", 0444, tmp, &cma->order_per_bit);
 	debugfs_create_file("used", 0444, tmp, cma, &cma_used_fops);
 	debugfs_create_file("maxchunk", 0444, tmp, cma, &cma_maxchunk_fops);
 
_

Patches currently in -mm which might be from nicolebarnes6102@outlook.com are

mm-cma_debug-use-debugfs_create_u32-for-order_per_bit.patch

