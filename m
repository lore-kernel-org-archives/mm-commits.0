Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065532;
	b=Y3gyR6Cq4phjivRJKUocCqqD9KeIFISjLRsVHpXq2o1HXDaf4uZcND9HCJe6STgb/NQC
	 NOnhgh0lrB1qCVEV8nEl7gQi5GGxLuTQHRVhbzD4bFcY4UnI7JuiiDQAx7XJHE2fJeH4J
	 o2i2yWuupehCFS4lKN/g6p7A54graVt/OvBbQU5uYqVb/GAMxKzHi8Uj6brzROeGYsdqe
	 ausUr9srQjUQQzfoWlK3msMsNYuTw9F2UYVwHEwrpnn2fQS0trQw0Rhu2/ToDNwrKYtt+
	 mN0380743hWfAZAhM0GMZWONwJGZegBO3S27DALa1cDSUmYN50heU5IP2X0lEa0FRVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065532;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+6fB8+zWFm1kjMrbQQJsDGj2aHLgSlKRPrcBHNZ+lvU=;
	b=s+xRrh6hDoR16KoUEEHYL2h7D46bVKoM+/0c/TBd/p/atm9+QuoVnHwtnRCGuTR0ijSk
	 adu6T3ngTUaoI/bKGzGf6ARTxvAgyqygcgEJrMKTKRYyJr6VZ8LRXARyRKSm1Y1Cp+nYP
	 kNxz3TwJHV02+hFQIjwnN4wj0AK1BMwqthh+lcQC7N8abvLn2Dn7m1vL5b/b8eUbVD2mV
	 OYHiwjz+jLASTDeXFQBnPnzTfPwul5Gu2s7UyJH64OoboW7yhuPZY9uGu0PG0+xEQ5c3J
	 32SnLfU+ShO8QxwS9LMWjll8+0F+HovUwOB6JZbHZh37xl5C3i3v1RzA+tbS7/38YHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=M2YTsHMp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7814606A31D;
	Sat, 12 Dec 2026 08:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=M2YTsHMp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A4A01F00936;
	Sat, 12 Dec 2026 08:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065532;
	bh=+6fB8+zWFm1kjMrbQQJsDGj2aHLgSlKRPrcBHNZ+lvU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=M2YTsHMpEiRsth/MDBRIIkeIX8Ttlan4+bD+0TH5vbhaf1TlG25lHFiP1hq1VnZRI
	 6eq+tEwPAO/t6rlhs0pK2TamAIcFB4GuiSURec3cspNVGga8LJY46VOYtZX2MvjEQM
	 i6lzBBYCn/lQ5xNIMfJxUBHDW68aj4BVuwUcFq3c=
Date: Sat, 12 Dec 2026 00:52:11 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,wangjinchao600@gmail.com,
	stable@vger.kernel.org,jack@suse.cz,axboe@kernel.dk,zhaogongyi@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127072340.73758-1-zhaogongyi@bytedance.com>
References: <20261127072340.73758-1-zhaogongyi@bytedance.com>
Subject: [merged mm-stable] mm-readahead-read-folio-order-limits-under-the-invalidate-lock.patch removed from -mm tree
Message-Id: <20261212085212.5A4A01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/readahead: read folio order limits under the invalidate lock
has been removed from the -mm tree.  Its filename was
     mm-readahead-read-folio-order-limits-under-the-invalidate-lock.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Zhao Gongyi <zhaogongyi@bytedance.com>
Subject: mm/readahead: read folio order limits under the invalidate lock
Date: Fri, 27 Nov 2026 15:23:40 +0800

Block device mmap readahead can race with set_blocksize(), which updates
the block size and minimum folio order under the exclusive invalidate
lock.  page_cache_ra_order() reads the minimum before taking the shared
lock and can allocate a folio smaller than the new block size.  On the
buffer-head path this can cause a NULL dereference in guard_bio_eod().

Take the existing shared invalidate lock before computing the folio order
limits so they stay valid through allocation and I/O submission.

Link: https://patch.msgid.link/20261127072340.73758-1-zhaogongyi@bytedance.com
Fixes: 47dd67532303 ("block/bdev: lift block size restrictions to 64k")
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Jinchao Wang <wangjinchao600@gmail.com>
Cc: <stable@vger.kernel.org> # 7.3+

 mm/readahead.c |   12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

--- a/mm/readahead.c~mm-readahead-read-folio-order-limits-under-the-invalidate-lock
+++ a/mm/readahead.c
@@ -484,7 +484,7 @@ void page_cache_ra_order(struct readahea
 	struct address_space *mapping = ractl->mapping;
 	pgoff_t start = readahead_index(ractl);
 	pgoff_t index = start;
-	unsigned int min_order = mapping_min_folio_order(mapping);
+	unsigned int min_order;
 	pgoff_t limit = (i_size_read(mapping->host) - 1) >> PAGE_SHIFT;
 	pgoff_t mark;
 	unsigned int nofs;
@@ -506,15 +506,17 @@ void page_cache_ra_order(struct readahea
 		mark = ULONG_MAX;
 	}
 
+	/* See comment in page_cache_ra_unbounded() */
+	nofs = memalloc_nofs_save();
+	filemap_invalidate_lock_shared(mapping);
+
+	/* Serialize with set_blocksize() updating the minimum folio order. */
+	min_order = mapping_min_folio_order(mapping);
 	new_order = min(mapping_max_folio_order(mapping), new_order);
 	new_order = min_t(unsigned int, new_order, ilog2(ra->size));
 	new_order = max(new_order, min_order);
-
 	ra->order = new_order;
 
-	/* See comment in page_cache_ra_unbounded() */
-	nofs = memalloc_nofs_save();
-	filemap_invalidate_lock_shared(mapping);
 	/*
 	 * If the new_order is greater than min_order and index is
 	 * already aligned to new_order, then this will be noop as index
_

Patches currently in -mm which might be from zhaogongyi@bytedance.com are


