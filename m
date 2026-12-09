Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837027;
	b=BPPuHWCCIWPD0TdXDraVwzPmtiFkdKRdKE4BBHj9NqSq3GoGAuSkZ+z3dhabhvTB5/g4
	 1VpyeaeL6Jrzy3teTzfEN2tuXhGi5YRuVrOJzes8Nkm2Pxr2beVu27L8YUY33XoZ5L+cp
	 Qd26459DL4+P3C92GCyzeIjsKGpCpC2nir8lZiUpjyv9SecWXYtIAJ23GZR79QHDt0glY
	 J8qW81weSE7ZW9DVXD9D8rVys8pXxO0rCuco94NbVb36J+s1F7A8kHZoUEQGJyksbCvL6
	 5zz9YcOG9ABC28RErwMVQJiTXc0EAW9M6bAKwPgo9GSrYm+2Ff+cDbZRymNHPTn9suw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837027;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rUQecqOlFSDhdjb5XgVvZnETe8Q5OERAkkIqavbts1Y=;
	b=J5MlBZrpBeqLs2Jt6b0xURzEaINIlBwucOxIkU2qloaAyG/4IV6sLD/Wrobm+lL3AFwn
	 BkKEJrW/w+GGgtQcnCRMKKtDz4qT8Y9MQYR9yTj7NVaWF1euTwT4NdN27X20mnezivmte
	 rPF75/b3Phz3uOw853B1u8fgBn4YHUEPS3b0nMKOswXbtf/ZEgFfpI8ItJafz7eaq7Jen
	 CzICbc9QPmtlguyuf8R/BdFDpwF/twaBGSA/5h51zpVaWrnt8rFUwSekwZH2CEa0tXmmq
	 dA3yhTAJIJnKF+LUqBPE9a64lBFmYuuIjhwpVTjvjfVEqG7OjJnoH0t4w8fwPYOjN+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jCiJ5Kuw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD3B606A336
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jCiJ5Kuw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F2F1F0092B;
	Wed,  9 Dec 2026 17:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837027;
	bh=rUQecqOlFSDhdjb5XgVvZnETe8Q5OERAkkIqavbts1Y=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=jCiJ5Kuw7LYEicYm9j2jV/X+z+U5Ijt46msgqYBBUgv1w1Cbg0qCEl9DwutC7jz6A
	 XZHU3FimZsiUb2RvnjF4iI/Q3bCmKZMiOzeSLFPBRKuc0ZMgVJ82T/2LCXvOr5Jr/6
	 nEyj0M07+vdIbhgsrk82iKUBLRUhw+MJPio2psBU=
Date: Wed, 09 Dec 2026 09:23:47 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-18-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-18-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-chain-list-bits-per-cluster-check.patch removed from -mm tree
Message-Id: <20261209172347.A7F2F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the chain list bits per cluster check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-chain-list-bits-per-cluster-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the chain list bits per cluster check
Date: Mon, 09 Nov 2026 20:21:07 +0800

Fold the cl_bpc test into a predicate that computes the expected bits per
cluster itself, and drop the u16 bpc local from
ocfs2_validate_inode_block().  No log message prints it, so keeping it at
the call site would leave an unused variable.

The two bitmap_blkno conditions are preserved: the global bitmap inode
itself is exempt from the bits-per-cluster check.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-18-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-chain-list-bits-per-cluster-check
+++ a/fs/ocfs2/inode.c
@@ -244,6 +244,16 @@ static bool ocfs2_dinode_has_bad_chain_n
 		le16_to_cpu(di->id2.i_chain.cl_count);
 }
 
+static bool ocfs2_dinode_has_bad_chain_bpc(struct super_block *sb,
+					   struct ocfs2_dinode *di)
+{
+	u16 bpc = 1 << (OCFS2_SB(sb)->s_clustersize_bits - sb->s_blocksize_bits);
+
+	return OCFS2_SB(sb)->bitmap_blkno &&
+		OCFS2_SB(sb)->bitmap_blkno != le64_to_cpu(di->i_blkno) &&
+		le16_to_cpu(di->id2.i_chain.cl_bpc) != bpc;
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1860,8 +1870,6 @@ int ocfs2_validate_inode_block(struct su
 
 	if (ocfs2_dinode_has_chain_list(di)) {
 		struct ocfs2_chain_list *cl = &di->id2.i_chain;
-		u16 bpc = 1 << (OCFS2_SB(sb)->s_clustersize_bits -
-				sb->s_blocksize_bits);
 
 		if (ocfs2_dinode_has_bad_chain_count(sb, di)) {
 			rc = ocfs2_error(sb, "Invalid dinode %llu: chain list count %u\n",
@@ -1875,9 +1883,7 @@ int ocfs2_validate_inode_block(struct su
 					 le16_to_cpu(cl->cl_next_free_rec));
 			goto bail;
 		}
-		if (OCFS2_SB(sb)->bitmap_blkno &&
-		    OCFS2_SB(sb)->bitmap_blkno != le64_to_cpu(di->i_blkno) &&
-		    le16_to_cpu(cl->cl_bpc) != bpc) {
+		if (ocfs2_dinode_has_bad_chain_bpc(sb, di)) {
 			rc = ocfs2_error(sb, "Invalid dinode %llu: bits per cluster %u\n",
 					 (unsigned long long)bh->b_blocknr,
 					 le16_to_cpu(cl->cl_bpc));
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

