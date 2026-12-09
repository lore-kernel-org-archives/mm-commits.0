Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837089;
	b=qMMvpea1ng0UQxEKsxzCyqORT7HWILrhu/MpPNWsJqI0s30M2F1AnnThAK+qImuEQvnV
	 FXJbhfqaAkkjX4V5QiVGHhvDerJhzgUIDLP5R16RT4JnrFzrA7WJu/MFatnhS3ZKSsNSy
	 3Jw5aOPClO01RlHGqdf95DqpF+zf4DRs2+a8azgd5plBmmU1imD+xE4IyMlUUynfX/OhH
	 Y7N6Kc2XbBnsozpM8lmc+blIW2yMe4SRmmesP4MIGO+TOwJ2LLpCRkXibTh5zHdFwhNCl
	 X6Tp+UGiFvx5pN9KMy3VyUV1G7Mb5wnBbGTtJSQ0LQUkciiMpjxvRczdoR0qQ4/j3pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837089;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QxvZFef5xwP5kIsAGevRUrGYslTLianFysbST85O/r0=;
	b=baQOK3fiO+pj2hCvtHSF1QqhGajH0vddGbvoGAPWDaE0zoJmM6xX267dH/eGXAlhNOL8
	 imQ7zUQL3q3BzLfXbKfUOG+8O9P8RISVCBFrpq5QWhulxMXTzqFOcWbGdYxcL9roxpVg3
	 Q4XG7gXDv4IHwhAfm66ZHsGbJOcjp8jurdr4rQNtx+w19XWEFxAav9FyJp/TvyEQTBxyY
	 kyKQnET+HwsG36rpwXKSDONRmfIBPwysyBDaSPkHvqHseupa8ShMixNF3LqB7a22oWCWE
	 nK1xzBhFCFo2QxRlsNQ5HUO7mP552cZYCVnTIqrVn33wvm9EkAZTlZpyzN9bx2W/vEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=J2WNOQEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6E9606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=J2WNOQEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89CE11F0092B;
	Wed,  9 Dec 2026 17:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837089;
	bh=QxvZFef5xwP5kIsAGevRUrGYslTLianFysbST85O/r0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=J2WNOQEpbKmdyjPaDIDKu2OKLqI011y07quQNBx8PBj13UFktKxpV2HmiSbn5aKOE
	 nMqC19manJLNrzrikQ2/b+H1d+sfyfxhMb9zxDDX5/pRkgw/X2guU3K2Hkx41QUYIV
	 vvMzwStJ6P7dWaYwDEkbT88vzkPSDQcDZUFI/vDQ=
Date: Wed, 09 Dec 2026 09:24:49 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125014737.347231-23-phillip@squashfs.org.uk>
References: <20261125014737.347231-23-phillip@squashfs.org.uk>
Subject: [merged mm-nonmm-stable] squashfs-fix-regression-in-squashfs_copy_cache.patch removed from -mm tree
Message-Id: <20261209172449.89CE11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Squashfs: fix regression in squashfs_copy_cache()
has been removed from the -mm tree.  Its filename was
     squashfs-fix-regression-in-squashfs_copy_cache.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Phillip Lougher <phillip@squashfs.org.uk>
Subject: Squashfs: fix regression in squashfs_copy_cache()
Date: Wed, 25 Nov 2026 01:47:36 +0000

In a recent commit updating the code to use folios, the bytes variable
was changed from signed to unsigned in squashfs_copy_cache().

The bytes variable is used in a loop where PAGE_SIZE bytes are
subtracted from it each time around the loop, and where the loop
terminates once bytes is less than or equal to zero.

The effect of the change in signedness is bytes no longer becomes
negative when it is not a multiple of PAGE_SIZE, and the loop does not
terminate when it should do, and instead folios are created and filled
after file EOF.

These beyond EOF folios are not visible to user-space and hence this is
a silent regression.

This commit fixes the code to only subtract the minimum of bytes or
PAGE_SIZE, and which ensures the variable does not underflow.

Link: https://patch.msgid.link/20261125014737.347231-23-phillip@squashfs.org.uk
Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 fs/squashfs/file.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

--- a/fs/squashfs/file.c~squashfs-fix-regression-in-squashfs_copy_cache
+++ a/fs/squashfs/file.c
@@ -410,6 +410,7 @@ void squashfs_copy_cache(struct folio *f
 	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
 	s64 i, mask = (1 << (msblk->block_log - PAGE_SHIFT)) - 1;
 	s64 start_index = folio->index & ~mask, end_index = start_index | mask;
+	size_t avail;
 
 	/*
 	 * Loop copying datablock into pages.  As the datablock likely covers
@@ -417,12 +418,13 @@ void squashfs_copy_cache(struct folio *f
 	 * grab the pages from the page cache, except for the page that we've
 	 * been called to fill.
 	 */
-	for (i = start_index; i <= end_index && bytes > 0; i++,
-			bytes -= PAGE_SIZE, offset += PAGE_SIZE) {
+	for (i = start_index; i <= end_index && bytes; i++,
+			bytes -= avail, offset += avail) {
 		struct folio *push_folio;
-		size_t avail = buffer ? min(bytes, PAGE_SIZE) : 0;
 		bool updated = false;
 
+		avail = min(bytes, PAGE_SIZE);
+
 		TRACE("bytes %zu, i %lld, available_bytes %zu\n", bytes, i, avail);
 
 		push_folio = (i == folio->index) ? folio :
@@ -436,7 +438,7 @@ void squashfs_copy_cache(struct folio *f
 		if (folio_test_uptodate(push_folio))
 			goto skip_folio;
 
-		updated = squashfs_fill_page(push_folio, buffer, offset, avail);
+		updated = squashfs_fill_page(push_folio, buffer, offset, buffer ? avail : 0);
 skip_folio:
 		folio_end_read(push_folio, updated);
 		if (i != folio->index)
_

Patches currently in -mm which might be from phillip@squashfs.org.uk are


