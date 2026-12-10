Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946283;
	b=GLrtkC+fj0eqq+YbimpB1jziwCI4SJPRZmWZc/lr1fcJubUSZCsl2i97xBXBsw8hkHst
	 5vu0+MEBRI/zV2w2PsJLL28BBz/gd/rdBLknCdW+MSLGcH5GiBdgdEl7lQdL0n/IfkhVo
	 NgnofY7/BpVILKZyYp8kiKX8plek4uo/AzRZWh1zcyeTwJErNu0CUYFeb0Nkw9Wb33BwB
	 FXlJaZYOg0qcZ2qMGeTelQ9QNgvgLKiiCI2/raJFIKK2S0bkgGL6nXgSi5Z1UOH0Q37IU
	 8/ayCUBDzJSaHxwgBRwHthbJSSzwQ2CyGF077VoDtMazMqdJilJqVYrIkJTuhX17zUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946283;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=LSVuRUH4vRZQl3P7aD0AN+VI6bugeOFxMNgpbZfnrG8=;
	b=DB/f5MnEe8k/utPYwZ9GeUv9Wvr9LV0Ttfoc2Q3FWngnPeqqZRseJLs7UPrSbX+31/AJ
	 6LdGxjHdWaTsQP7oEmq+whpPmtK1p3gsHzA1RmT5RDREp0NoBHsbnUx/DWdnCb6IdESzL
	 BesWYjh5Lge1eTxx9ZJqrxvbs9gIKEMUT4IvVlL/ne1hiBvbF5002r46eWpNarFCsdjfu
	 v9E3w9u80hUj4feeaQ+nvTBYL/c5K+dxR2cd6L2WMiD5hc0bU+Bd473iAyw/0a+zgRBfv
	 mr1DoRy+kequFCBZWZDiSISeVYqySseWJeQ3faompF44FhkcdgIN92BAnObXFquXGfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oWlwWl56;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE17606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oWlwWl56
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 071091F0092B;
	Thu, 10 Dec 2026 23:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946283;
	bh=LSVuRUH4vRZQl3P7aD0AN+VI6bugeOFxMNgpbZfnrG8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=oWlwWl56LhsQSUxGieULqkkVIXo1iOiwPXtSvrqX5KShlJYGCmn9rj3xpY1ziBN0F
	 5WnPrkrcQK2WhZ4T/ZR+Q4BFd9cbnwgDCPaLGrqfDm3eUS3IABN6+5FnmNGLYzbZel
	 S7j/L0vIZG2i4ycDMPkadwH2oCU15pCT4hALhDRc=
Date: Thu, 10 Dec 2026 15:44:42 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,hch@lst.de,heming.zhao@suse.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205143959.704982-4-joseph.qi@linux.alibaba.com>
References: <20261205143959.704982-4-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-add-ocfs2_get_clusters_uncached.patch removed from -mm tree
Message-Id: <20261210234443.071091F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: add ocfs2_get_clusters_uncached()
has been removed from the -mm tree.  Its filename was
     ocfs2-add-ocfs2_get_clusters_uncached.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Heming Zhao <heming.zhao@suse.com>
Subject: ocfs2: add ocfs2_get_clusters_uncached()
Date: Sat, 05 Dec 2026 22:39:52 +0800

ocfs2_get_clusters() consults the extent map cache, which merges adjacent
on-disk records into one.  A caller that needs to operate on one on-disk
record at a time cannot use it: the returned range may span several
records, and inserting the lookup result back into the cache is not
wanted either.

Factor the lookup into __ocfs2_get_clusters() with a cache flag and add
ocfs2_get_clusters_uncached(), which reads the extent tree directly and
leaves the cache alone.  ocfs2_get_clusters() keeps its current behaviour.

No functional change.

Link: https://patch.msgid.link/20261205143959.704982-4-joseph.qi@linux.alibaba.com
Signed-off-by: Heming Zhao <heming.zhao@suse.com>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/extent_map.c |   34 ++++++++++++++++++++++++++--------
 fs/ocfs2/extent_map.h |    3 +++
 2 files changed, 29 insertions(+), 8 deletions(-)

--- a/fs/ocfs2/extent_map.c~ocfs2-add-ocfs2_get_clusters_uncached
+++ a/fs/ocfs2/extent_map.c
@@ -602,9 +602,9 @@ out:
 	return ret;
 }
 
-int ocfs2_get_clusters(struct inode *inode, u32 v_cluster,
-		       u32 *p_cluster, u32 *num_clusters,
-		       unsigned int *extent_flags)
+static int __ocfs2_get_clusters(struct inode *inode, u32 v_cluster,
+				u32 *p_cluster, u32 *num_clusters,
+				unsigned int *extent_flags, bool cache)
 {
 	int ret;
 	unsigned int hole_len, flags = 0;
@@ -617,10 +617,12 @@ int ocfs2_get_clusters(struct inode *ino
 		goto out;
 	}
 
-	ret = ocfs2_extent_map_lookup(inode, v_cluster, p_cluster,
-				      num_clusters, extent_flags);
-	if (ret == 0)
-		goto out;
+	if (cache) {
+		ret = ocfs2_extent_map_lookup(inode, v_cluster, p_cluster,
+					      num_clusters, extent_flags);
+		if (ret == 0)
+			goto out;
+	}
 
 	ret = ocfs2_read_inode_block(inode, &di_bh);
 	if (ret) {
@@ -650,7 +652,8 @@ int ocfs2_get_clusters(struct inode *ino
 					      p_cluster, num_clusters);
 		flags = rec.e_flags;
 
-		ocfs2_extent_map_insert_rec(inode, &rec);
+		if (cache)
+			ocfs2_extent_map_insert_rec(inode, &rec);
 	}
 
 	if (extent_flags)
@@ -661,6 +664,21 @@ out:
 	return ret;
 }
 
+int ocfs2_get_clusters(struct inode *inode, u32 v_cluster, u32 *p_cluster,
+		       u32 *num_clusters, unsigned int *extent_flags)
+{
+	return __ocfs2_get_clusters(inode, v_cluster, p_cluster, num_clusters,
+				    extent_flags, true);
+}
+
+int ocfs2_get_clusters_uncached(struct inode *inode, u32 v_cluster,
+				u32 *p_cluster, u32 *num_clusters,
+				unsigned int *extent_flags)
+{
+	return __ocfs2_get_clusters(inode, v_cluster, p_cluster, num_clusters,
+				    extent_flags, false);
+}
+
 /*
  * This expects alloc_sem to be held. The allocation cannot change at
  * all while the map is in the process of being updated.
--- a/fs/ocfs2/extent_map.h~ocfs2-add-ocfs2_get_clusters_uncached
+++ a/fs/ocfs2/extent_map.h
@@ -32,6 +32,9 @@ void ocfs2_extent_map_insert_rec(struct
 
 int ocfs2_get_clusters(struct inode *inode, u32 v_cluster, u32 *p_cluster,
 		       u32 *num_clusters, unsigned int *extent_flags);
+int ocfs2_get_clusters_uncached(struct inode *inode, u32 v_cluster,
+				u32 *p_cluster, u32 *num_clusters,
+				unsigned int *extent_flags);
 int ocfs2_extent_map_get_blocks(struct inode *inode, u64 v_blkno, u64 *p_blkno,
 				u64 *ret_count, unsigned int *extent_flags);
 
_

Patches currently in -mm which might be from heming.zhao@suse.com are


