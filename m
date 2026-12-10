Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946239;
	b=VeNkbS6qWj8ggD3D1Vci7toxjSQ5olVx2FPXoXaR6oOQwpYVrDnFjN8iu1jAo46W0B4F
	 XRbwoTcg3kx3YJ9NJrMbBPvr40nnoYVi+Bfqj0uH/hxI3lmPRKq72hu4mCoV5S+uYm5T8
	 FbJPZWxcC7RstHAWQJv//CgbQ0kFoDRlDBsmUleGL7L1lkdrjgs/jYya5BoSrqlEoj9Fj
	 06ypJBF/V2qkXGxN3tpfTTJiVw1dGKeed116wyzl8VJOLKt2rBLP+SIB24HAiv9sXd5RF
	 VkdA0VeK46Al+v1jGGgnzsQYR5grtFa326n6Usvyg2houDO7MXF+YmJxwZoX3l7QyAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946239;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=vMMNayXL3wREL29WPktt4jNiKBbkmwcIq8H7rw000DU=;
	b=v13V04trsTob3g+z8aganSGADfaJmIfLV/q7dQtjq1R30s5OuNrZwnCIyw9KDf6qNLQ8
	 y8cFpPYvHj/jnIvUhQGLg9kRGTM6AE4QejIReF80xNPlaL8l/0D/vJTv+M5m+6lAdorMm
	 IW1GLNiyXtHXW4BgDWVilfx6UeH4ROKF8eRb/0k6iCAxyeuZqOVj47g39cLs0Vz2zruTk
	 Lwp0BC2AuTIsjlJQhNsNtI4wpidq21ROkouihRYo8dGy17jijewvRIAnAtiwF7c91KX6x
	 yNCHz1EDvw5bzjTDfTkG/E3Vv8npRAgi4i02dbQXF1POh1k/Gvj1S0z9y8T83LOj5pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=I9TtwqRN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5AC606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=I9TtwqRN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828151F0092B;
	Thu, 10 Dec 2026 23:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946239;
	bh=vMMNayXL3wREL29WPktt4jNiKBbkmwcIq8H7rw000DU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=I9TtwqRNUDzWFaN4Pqa5oBK7wCTqt/uiHbJeL4kUxXNRd7zF/6o6UqfZyas1f1JCx
	 M83l5mM57mdzC74SSqA9/9j19JkepNCo17D3ngkuJKpSki8o1VNNAAtJXnmLsygmK8
	 4IfqEl4Jky3XJ2neBoZGSHXv6wEDKoyRxWdCRj08=
Date: Thu, 10 Dec 2026 15:43:59 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125025505.343454-2-joseph.qi@linux.alibaba.com>
References: <20261125025505.343454-2-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-validate-chain-allocator-clusters-per-group.patch removed from -mm tree
Message-Id: <20261210234359.828151F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: validate chain allocator clusters per group
has been removed from the -mm tree.  Its filename was
     ocfs2-validate-chain-allocator-clusters-per-group.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: validate chain allocator clusters per group
Date: Wed, 25 Nov 2026 10:55:04 +0800

ocfs2_validate_inode_block() checks cl_count, cl_next_free_rec and
cl_bpc on a chain allocator dinode, but never cl_cpg, even though the
suballocator reads it straight off disk to size every new block group.
A crafted value therefore survives all of the read time checks.

cl_cpg of 0 makes ocfs2_bits_per_group() return 0.  The cluster
reservation then succeeds with ac_bits_wanted of 0, and
__ocfs2_claim_clusters() trips BUG_ON(ac->ac_bits_given >=
ac->ac_bits_wanted) on the same open(O_CREAT) path that extends a
metadata allocator.

Reject a bits_per_group below 2 or above
ocfs2_suballoc_bits_per_block(sb) on every chain allocator but the
global bitmap, which is exempted exactly as in
ocfs2_dinode_has_bad_chain_bpc().  The lower bound is the invariant
the group extend relies on: bit 0 of a new group is its own
descriptor, so a group of fewer than two bits has nothing to hand
out.

The upper bound is the bitmap a suballocator group descriptor can
actually hold, the same limit ocfs2_validate_gd_parent() enforces on
bg_bits.  A larger product still fits the u16 bg_bits store, but lets
ocfs2_test_suballoc_bit() index past the end of the single-block group
buffer, since it bounds i_suballoc_bit by ocfs2_bits_per_group() alone,
and makes ocfs2_block_group_fill() commit a descriptor that
ocfs2_validate_gd_parent() then rejects.

No valid volume is affected.  mkfs writes the same cl_cpg into the
initial groups it creates, and geometry that did not fit the group
bitmap or left no allocatable bit would have made the allocator
unusable from the start.

The dinode is now rejected at read time, so iget fails and the
operation returns an error instead of reaching the suballocator.

Link: https://patch.msgid.link/20261125025505.343454-2-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-validate-chain-allocator-clusters-per-group
+++ a/fs/ocfs2/inode.c
@@ -254,6 +254,27 @@ static bool ocfs2_dinode_has_bad_chain_b
 		le16_to_cpu(di->id2.i_chain.cl_bpc) != bpc;
 }
 
+static bool ocfs2_dinode_has_bad_chain_cpg(struct super_block *sb,
+					   struct ocfs2_dinode *di)
+{
+	u32 bits_per_group = (u32)le16_to_cpu(di->id2.i_chain.cl_cpg) *
+		(u32)le16_to_cpu(di->id2.i_chain.cl_bpc);
+
+	/*
+	 * A block group holds cl_cpg * cl_bpc bits, the first of which is its
+	 * own descriptor, so fewer than two leaves nothing to allocate.  A
+	 * suballocator group descriptor is a single block, so the count must
+	 * also fit the bitmap size ocfs2_validate_gd_parent() enforces on
+	 * bg_bits.  The global bitmap is exempt as in the bits-per-cluster
+	 * check above: it never grows, and its group size comes from
+	 * ocfs2_group_bitmap_size() rather than from cl_cpg.
+	 */
+	return OCFS2_SB(sb)->bitmap_blkno &&
+		OCFS2_SB(sb)->bitmap_blkno != le64_to_cpu(di->i_blkno) &&
+		(bits_per_group < 2 ||
+		 bits_per_group > ocfs2_suballoc_bits_per_block(sb));
+}
+
 static bool ocfs2_dinode_has_refcount_without_loc(struct ocfs2_dinode *di)
 {
 	return (le16_to_cpu(di->i_dyn_features) & OCFS2_HAS_REFCOUNT_FL) &&
@@ -1919,6 +1940,12 @@ int ocfs2_validate_inode_block(struct su
 					 le16_to_cpu(cl->cl_bpc));
 			goto bail;
 		}
+		if (ocfs2_dinode_has_bad_chain_cpg(sb, di)) {
+			rc = ocfs2_error(sb, "Invalid dinode %llu: clusters per group %u\n",
+					 (unsigned long long)bh->b_blocknr,
+					 le16_to_cpu(cl->cl_cpg));
+			goto bail;
+		}
 	}
 
 	if (ocfs2_dinode_has_refcount_without_loc(di)) {
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are


