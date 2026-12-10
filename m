Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942355;
	b=co4SVNeMycJKlyCSUvZAkFIgLMlUErP82QJFE0WK4ErvtDTdCE5E8kazkp44q3FQx9MU
	 6BOYnpGtttBZPx5i1OhQFTOloq72e9hWLqhOOiMb9Vh11fhNquptXcXAZZuFyS2vS5oAx
	 q5EaoI4c7al57ByBuUuqhzsBFi7WzwG7N5AMaBrzC57s2AU9Z6zthnQiEmkw4l8YwKbLv
	 RdsnXXtEUKMSV8v5CxscvaK4Nu9CVYcX5H7Yb24yxPCMuV7gPFEImoK6DfbnU//fdjcR5
	 Hgh8AxtNv/I2xMpZeO1hT5Btaar8KVXO8Me8eWOPBI4qIzABHHADY0NSCrVcxf9lsSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942355;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=J2uNpXyioFIGnsQOexNx7AmHwyu/W0HphWlxpb9BBl4=;
	b=2257dEUS7AK/5g/emTsfw1GxAKih61/jozkpkv/AAq07KX7OaJ1lUuAacaU6r1sP6rq4
	 x7o/PooJgD9CfcZYq6vJXfqH0fYEzZpD2lCS7y6O9eDTrsZ43sas/zz7Fb4fd6lZ5UM3e
	 MwpbEb6qZhCWxXSh177eSrmdlk6Nlgv7HUporQC/Y3H2tJAyMCUgU1bZIZT+aCausoVMv
	 wyza9BD85HS6W/6EhQEBTvhnwNejokdsS2PaTUJhzoQSrqsdD2gGPYuB0fIxDDOpxJbjV
	 t+qGkTcSaYuef4B4n6KYkaVsl3RGFUd4eT/DhYetGIt7Eei0CxjFNpTn5+Mgn6mSJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BDF+eJg1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE956606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BDF+eJg1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37ED01F00936;
	Thu, 10 Dec 2026 22:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942355;
	bh=J2uNpXyioFIGnsQOexNx7AmHwyu/W0HphWlxpb9BBl4=;
	h=Date:To:From:Subject;
	b=BDF+eJg1DxvQ0A8MV8glG/RE29LSBy1UIe9IvtBUYwfcFO+a0IVDN70OWZBzLAgM9
	 5NXQi2uA09ouGCCwPjOCNemEHVopQSmbXQfYXWGz3nCM/Ub4bw56t9voFWAMl3yAVM
	 6Pd6Sa+lqkijUz99aXE/EHZnA7l/DJ1dalF1iExI=
Date: Thu, 10 Dec 2026 14:39:14 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,tujinjiang@huawei.com,
	stable+noautosel@kernel.org,janak@mpiricsoftware.com,dev.jain@arm.com,
	david@kernel.org,akpm@linux-foundation.org,shardul.b@mpiricsoftware.com
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] lib-xarray-free-unused-spare-node-in-xas_create_range.patch removed from -mm tree
Message-Id: <20261210223915.37ED01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib: xarray: free unused spare node in xas_create_range()
has been removed from the -mm tree.  Its filename was
     lib-xarray-free-unused-spare-node-in-xas_create_range.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shardul Bankar <shardul.b@mpiricsoftware.com>
Subject: lib: xarray: free unused spare node in xas_create_range()
Date: Thu, 04 Dec 2025 19:56:25 +0530

xas_create_range() is typically called in a retry loop that uses
xas_nomem() to handle -ENOMEM errors.  xas_nomem() may allocate a spare
xa_node and store it in xas->xa_alloc for use in the retry.

If the lock is dropped after xas_nomem(), another thread can expand the
xarray tree in the meantime.  On the next retry, xas_create_range() can
then succeed without consuming the spare node stored in xas->xa_alloc.  If
the function returns without freeing this spare node, it leaks.

xas_create_range() calls xas_create() multiple times in a loop for
different index ranges.  A spare node that isn't needed for one range
iteration might be needed for the next, so we cannot free it after each
xas_create() call.  We can only safely free it after xas_create_range()
completes.

Fix this by calling xas_destroy() at the end of xas_create_range() to free
any unused spare node.  This makes the API safer by default and prevents
callers from needing to remember cleanup.

This fixes a memory leak in mm/khugepaged.c and potentially other callers
that use xas_nomem() with xas_create_range().

[akpm@linux-foundation.org: check unused spare node after range creation]
Link: https://lore.kernel.org/20251204142625.1763372-1-shardul.b@mpiricsoftware.com
Link: https://syzkaller.appspot.com/bug?id=a274d65fc733448ed518ad15481ed575669dd98c
Link: https://lore.kernel.org/all/20251201074540.3576327-1-shardul.b@mpiricsoftware.com/ ("v3")
Fixes: 77da9389b9d5 ("mm: Convert collapse_shmem to XArray")
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (ARM) <david@kernel.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Dev Jain <dev.jain@arm.com>
Cc: <janak@mpiricsoftware.com>
Cc: Jinjiang Tu <tujinjiang@huawei.com>
Cc: <stable+noautosel@kernel.org> # not harmful enough to bother

 lib/test_xarray.c |   31 +++++++++++++++++++++++++++++++
 lib/xarray.c      |    7 ++++++-
 2 files changed, 37 insertions(+), 1 deletion(-)

--- a/lib/test_xarray.c~lib-xarray-free-unused-spare-node-in-xas_create_range
+++ a/lib/test_xarray.c
@@ -1834,6 +1834,34 @@ static noinline void check_create_range_
 	xa_destroy(xa);
 }
 
+#ifdef CONFIG_XARRAY_MULTI
+static noinline void check_create_range_spare(struct xarray *xa)
+{
+	XA_STATE_ORDER(xas, xa, 0, XA_CHUNK_SHIFT);
+	bool spare_left;
+
+	XA_BUG_ON(xa, !xa_empty(xa));
+
+	/* Model a failed allocation followed by a successful xas_nomem(). */
+	xas_set_err(&xas, -ENOMEM);
+	XA_BUG_ON(xa, !xas_nomem(&xas, GFP_KERNEL));
+
+	/* Model another user populating the tree before the retry. */
+	xa_insert_index(xa, 0);
+	xa_insert_index(xa, 1);
+
+	xas_lock(&xas);
+	xas_create_range(&xas);
+	xas_unlock(&xas);
+
+	XA_BUG_ON(xa, xas_error(&xas));
+	spare_left = xas.xa_alloc != NULL;
+	xas_destroy(&xas);
+	XA_BUG_ON(xa, spare_left);
+	xa_destroy(xa);
+}
+#endif
+
 static noinline void check_create_range(struct xarray *xa)
 {
 	unsigned int order;
@@ -1867,6 +1895,9 @@ static noinline void check_create_range(
 	}
 
 	check_create_range_3();
+#ifdef CONFIG_XARRAY_MULTI
+	check_create_range_spare(xa);
+#endif
 }
 
 static noinline void __check_store_range(struct xarray *xa, unsigned long first,
--- a/lib/xarray.c~lib-xarray-free-unused-spare-node-in-xas_create_range
+++ a/lib/xarray.c
@@ -745,11 +745,16 @@ restore:
 	xas->xa_shift = shift;
 	xas->xa_sibs = sibs;
 	xas->xa_index = index;
-	return;
+	goto cleanup;
+
 success:
 	xas->xa_index = index;
 	if (xas->xa_node)
 		xas_set_offset(xas);
+
+cleanup:
+	/* Free any unused spare node from xas_nomem() */
+	xas_destroy(xas);
 }
 EXPORT_SYMBOL_GPL(xas_create_range);
 
_

Patches currently in -mm which might be from shardul.b@mpiricsoftware.com are


