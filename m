Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065634;
	b=xv6Bw4r4c0yuA9p3SdPGiDt2ZxuzvQ05aZOFzXLpBvEXT0rf4DG6L/mzLyYPjaFLWIDH
	 mAHX+/U58Wf6pcCq2K248boJ88kncmmUILXbF1urrDg1r21h7m2UsXn40n1zUQPkeJWKt
	 Xa5HEMsDN9S/IkIYhM3ppbNqKDKk7u8HuQflXwIWyVeME2X4UrC+INfsr50RzkMaYQLyF
	 1PG3O9OEwruJhU8hU/MR3+G5FbtCIfzM2qwxiBBnbqUW6u0cp05u5lz5kdWHJUnVu8RMw
	 TqwoFTu5oIP2m77bgs0PJG5ZPrFn678/qq3lMg/Ua1HfJwZQOpf+ah+NF2YRNq5az4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065634;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=dW71NUA5MP+ja9xEljTHAVA3xdDGc535/lVBoYBgEfs=;
	b=HX/Zj3/DmvNG2v+uH3XaaqamSQgm10erjM0O7oao+4Po6zJcP+Hc9E3pXpcY2QqiP1Aj
	 4wUG6qoH/MgvpUt13NjIyC4GNn+IH0UziqDckR2s7kAVVS4vdVWrMSh3ruCl8ojxpWWuk
	 DLzVBBkLEoQPfWxdp2GgxOAWOcNXXWSsafezmU0blVow51e0FMTjAvR9nLQThul3OVIX4
	 JzAv0F6l3lEXFdkRuR7YPHFoRHPTR0Iyg1LKu643TyGyQBH+gieCjOJFiG1T4dtbh+94y
	 zXN7afs/LH/DkJImm+3qL0ixAbcFk1pvaRjnPIN64jnvFHLQZOpAyNK+rrdCXixEoYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=s0GrEqrB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EC6606A32D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=s0GrEqrB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE511F01562;
	Sat, 12 Dec 2026 08:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065634;
	bh=dW71NUA5MP+ja9xEljTHAVA3xdDGc535/lVBoYBgEfs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=s0GrEqrBoxHQcpYafAuqUBZzo3ML1OhdxnvkrVZ/7q5PddbIkkqltJhAWRTagS8sV
	 Mo+EDn+Oik42X+9ca+e1uZY3J52+NUP04vQ7ieeIKhTEu312hBUAo3O4ZW44ocgBWV
	 popCiatXS8FT6EaPaxGM/DcUQ2XOh2ZRUtvRBblU=
Date: Sat, 12 Dec 2026 00:53:53 -0800
To: mm-commits@vger.kernel.org,osalvador@kernel.org,muchun.song@linux.dev,
	lihongbo22@huawei.com,david@kernel.org,brauner@kernel.org,
	studyjinhuang@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210111950.852198-1-studyjinhuang@gmail.com>
References: <20261210111950.852198-1-studyjinhuang@gmail.com>
Subject: [merged mm-stable] hugetlbfs-fix-stale-i_mode-in-hugetlbfs_destroy_inode-tracepoint.patch removed from -mm tree
Message-Id: <20261212085354.0EE511F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
has been removed from the -mm tree.  Its filename was
     hugetlbfs-fix-stale-i_mode-in-hugetlbfs_destroy_inode-tracepoint.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jin Huang <studyjinhuang@gmail.com>
Subject: hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
Date: Thu, 10 Dec 2026 04:19:50 -0700

If security_inode_alloc() fails in inode_init_always(), e.g.  because the
LSM inode blob cannot be allocated, alloc_inode() passes the inode
straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits the
hugetlbfs_destroy_inode event, which records i_mode, but nothing has set
i_mode yet: hugetlbfs_get_inode() sets it only after new_inode() returns,
and inode_init_always() does not reset it.  The event thus reports the
mode of the hugetlbfs inode that last used the slab object, next to ino 0:

  hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 ...

Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.

Link: https://patch.msgid.link/20261210111950.852198-1-studyjinhuang@gmail.com
Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs functions.")
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Hongbo Li <lihongbo22@huawei.com>
Cc: Christian Brauner <brauner@kernel.org>

 fs/hugetlbfs/inode.c |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-fix-stale-i_mode-in-hugetlbfs_destroy_inode-tracepoint
+++ a/fs/hugetlbfs/inode.c
@@ -1208,6 +1208,7 @@ static struct inode *hugetlbfs_alloc_ino
 		hugetlbfs_inc_free_inodes(sbinfo);
 		return NULL;
 	}
+	p->vfs_inode.i_mode = 0;
 	return &p->vfs_inode;
 }
 
_

Patches currently in -mm which might be from studyjinhuang@gmail.com are


