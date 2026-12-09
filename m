Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837002;
	b=IQeN0R1o4UmLZTi6wTKc3uGd0SpZWeCh/gJ6ldAH8hJXjc5ouSR/DLQDVYK23U298F4M
	 ThxOUo273BH0kSSXTL6aLFm+xsgxtFs9KM2wVZnSnimyfb2weyyoNpO97yN7ZQKBZqhpb
	 DJmxqHGzvHY0bldNV8LTJBzi/sZ/5aTYjXMsK1cyIxM9jhvFouQMclVWkHhIDlK9CyXhe
	 lkDZkwj9clp02kWR0CzfrRPv622Hv9nIU9T/+Rr0ExbOv7nErnpnemIX3mZJRy1A2gNdR
	 Uedur8TtWKuw5HVc8MZJbgmCux88gmBoa1ilXCXRVlsL4kvdZgq+ohxw/HKQN+LSrpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837002;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=m8zcnw1rhDiH8Qn58U1WTxPnqWR2ZRc9Sa+6mTTI0ig=;
	b=4m4+eRI3UagCqV2jSg3s871CMoFnq9JiJrADC43R2Zni/UcH0wPsFg9LLfUpNwjuhAts
	 A2G6Kqy2i6YOLAWZjS8dPraJColUpDDMhny7dwTMaZsQ+89hcH49wgbAt8d9X2Ub3NPx8
	 rvaeOUuIHaHxlb/QvhYbBU/Uw5vCu8VRvvzyU+xJWVUqZP1LYGPz47Uer97HOGIdd7sxs
	 mF9ojVVuzLRxYZRSR9gHqVuqHGkgA5/4uMgS8nqcy79j4YGbP336/MuqcDutcySg1YUMb
	 3jdSZDWp6iprGN8BV/Ht+nB8seYMzP6ZvekJk5DsIh6WfULSRIwzYJlJ36mGTOyLT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jIqD24L8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0929E606A330;
	Wed,  9 Dec 2026 17:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jIqD24L8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81AF1F00A04;
	Wed,  9 Dec 2026 17:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837001;
	bh=m8zcnw1rhDiH8Qn58U1WTxPnqWR2ZRc9Sa+6mTTI0ig=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=jIqD24L8MHSHg7gm8mkRIHVsrII6byMd5f6KyU8mQcrfRJcmEVK8WZg0J2vpvHZT/
	 8+eO3R1PKR4xWtbwWIsjac99hL/uhnpQjctR3aaixuNBCMR7CGG5tF16MkRBnhxvG/
	 Ez+ngZEfpwrdVbiYbr6mgveA2VCBy7ilBmf1hPlk=
Date: Wed, 09 Dec 2026 09:23:21 -0800
To: mm-commits@vger.kernel.org,
	syzbot+65b1e2d8f2d618a93e96@syzkaller.appspotmail.com,stable@vger.kernel.org,
	phillip@squashfs.org.uk,ngocthang2710.1999@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20260927060541.45780-1-ngocthang2710.1999@gmail.com>
References: <20260927060541.45780-1-ngocthang2710.1999@gmail.com>
Subject: [merged mm-nonmm-stable] squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails.patch removed from -mm tree
Message-Id: <20261209172321.C81AF1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: squashfs: fix leaked page locks when page actor allocation fails
has been removed from the -mm tree.  Its filename was
     squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Subject: squashfs: fix leaked page locks when page actor allocation fails
Date: Sun, 27 Sep 2026 12:40:12 +0700

squashfs_readpage_block() grabs and locks the sibling pages of the target
block before it allocates the page actor.  If that allocation fails it
jumps to "out", which only frees the page array, so the locked pages are
never unlocked or released.

A later truncate_inode_pages_range() on the inode, e.g.  from evict() at
umount, then waits forever on the leaked folio lock and the task hangs.

Go through mark_errored instead, which unlocks and puts every page
except the target, which the caller handles.

[akpm@linux-foundation.org: build fix]
Link: https://patch.msgid.link/20260927060541.45780-1-ngocthang2710.1999@gmail.com
Fixes: f268eedddf35 ("squashfs: extend "page actor" to handle missing pages")
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+65b1e2d8f2d618a93e96@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=65b1e2d8f2d618a93e96
Reviewed-by: Phillip Lougher <phillip@squashfs.org.uk>
Cc: <stable@vger.kernel.org>

 fs/squashfs/file_direct.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/fs/squashfs/file_direct.c~squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails
+++ a/fs/squashfs/file_direct.c
@@ -70,7 +70,7 @@ int squashfs_readpage_block(struct folio
 	actor = squashfs_page_actor_init_special(msblk, page, pages, expected,
 						start_index << PAGE_SHIFT);
 	if (actor == NULL)
-		goto out;
+		goto mark_errored;
 
 	/* Decompress directly into the page cache buffers */
 	res = squashfs_read_data(inode->i_sb, block, bsize, NULL, actor);
@@ -118,7 +118,6 @@ mark_errored:
 		put_page(page[i]);
 	}
 
-out:
 	kfree(page);
 	return res;
 }
_

Patches currently in -mm which might be from ngocthang2710.1999@gmail.com are

ocfs2-dont-reuse-single_depth_nesting-for-unpublished-inode-ip_alloc_sem.patch

