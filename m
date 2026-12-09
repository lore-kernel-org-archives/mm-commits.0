Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793395;
	b=fVEYzCLX8hGn2UKORpWRK1UUQFtPAe/p/M0O7LhMIvMSNKbHo4xICgtliKEAqTbJP3DW
	 SGy53EI0aqvev7+BnSqM9eEWqNFpNoIa11NPBqsf8cOPDVM765oXHt2KSO8CvXyvTH3Qi
	 Dh0YXhKbgNkQgw/y5T32RoNLOkgE/iZxtEP8FPs6579iIwigrLnjq4QY2i9xoM/oSPIoq
	 UuyjvOdrWkmCAXI0fySdCUl1W0h2aQRvdNrB9fewXMBfMVDhV9FVC4PshWhwx7q7jnYUj
	 I3HCZ9xe4wB3lfwtW0/ZPIr+DyQCLqc/dMWIWfdwy8dCIYo7+FUh8Mg5nmRbhyfxdug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793395;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=LUqQwprICFNl6yTTiexBupWH3IA3GL+39Ml9u0nCwWg=;
	b=HE2t8a1YtQkaG1jd213nRgFxgA/vqgLYI5ZUTsViJ/pJvp/TJR5ne/rPAXVMkieRgnyr
	 lLi40j9NtH1uzwotl5uc8Scx0kXUX5RsQCzPzCycpObCRMJvWPIHMiuhoJqG3GnaBbyJg
	 +K4kZBhC7BSCwqQbqXktJMKBvY0uWN5oe7D2RwqkbY4BqWhVyGCj7GddL31E7RMhwqdgZ
	 ppoAofzXcNRblq1NbkHx0QU1Pgz1CDSkxd2mTh6TDnJ1ky6jaWCK/ZrqlvSGI21YWgnpi
	 WikudoglVjdid9Nf9tr6ovezANJE2MbuAMvvxbm49CHapQ6fP8HGeHD+RT4uU073RTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aWMwDzr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4F6606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aWMwDzr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94E431F00936;
	Wed,  9 Dec 2026 05:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793394;
	bh=LUqQwprICFNl6yTTiexBupWH3IA3GL+39Ml9u0nCwWg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aWMwDzr7xtW97cQ2WHJtHF5CzwoeDGBjuBN6r0xde7zE3rs3B9SaHxg/x7H/gOheq
	 1zM8H9jFb6cuMm4FjLxFHDIBd5NY5kcVwW9fZMwTS+Q/1lWOh5n7l3Xkf6Cfa6sf1x
	 u7bvxHaD5+JQfhNcbzCe7GY5Nh9V67pVUDxvL3Ss=
Date: Tue, 08 Dec 2026 21:16:34 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,baoquan.he@linux.dev,
	urezki@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201173727.90526-1-urezki@gmail.com>
References: <20261201173727.90526-1-urezki@gmail.com>
Subject: [merged mm-hotfixes-stable] mm-vmalloc-bail-out-if-in-softirq-context.patch removed from -mm tree
Message-Id: <20261209051634.94E431F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmalloc: bail out if in softirq context
has been removed from the -mm tree.  Its filename was
     mm-vmalloc-bail-out-if-in-softirq-context.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Subject: mm/vmalloc: bail out if in softirq context
Date: Tue,  1 Dec 2026 18:37:27 +0100

vmalloc() is not allowed to be invoked from the NMI, hard-irq and softirq
contexts because doing so may deadlock on internal locks.

Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled
context") replaced the deprecated in_interrupt() macro with explicit
in_nmi() and in_hardirq() checks, but unintentionally dropped the softirq
context check.

Example:

<snip>
vzalloc() in a task
 spin_lock(&vn->busy.lock)
  <------ Hard irq
   irq_exit()
    process softirq on the same CPU
     vmalloc()
      spin_lock(&vn->busy.lock)
       spins forever
<snip>

Restore the original context restriction including BH-disabled task
context.

Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so invalid callers
are reported without triggering a BUG.

Link: https://patch.msgid.link/20261201173727.90526-1-urezki@gmail.com
Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Baoquan He <baoquan.he@linux.dev>
Cc: David Hildenbrand (Arm) <david@kernel.org>

 mm/vmalloc.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/mm/vmalloc.c~mm-vmalloc-bail-out-if-in-softirq-context
+++ a/mm/vmalloc.c
@@ -3266,7 +3266,12 @@ struct vm_struct *__get_vm_area_node(uns
 	struct vm_struct *area;
 	unsigned long requested_size = size;
 
-	BUG_ON(in_nmi() || in_hardirq());
+	/*
+	 * Reject interrupt contexts, including BH-disabled task context.
+	 */
+	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
+		return NULL;
+
 	size = ALIGN(size, 1ul << shift);
 	if (unlikely(!size))
 		return NULL;
_

Patches currently in -mm which might be from urezki@gmail.com are


