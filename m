Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837015;
	b=JiFmmSh3UA3rn3Cg/6CVvnI4w8CXlq7c54bP+UcZpCbDhPZuk52Rddh+UHCYEmj9JJ4U
	 LvmrGRwAXdVS5wwPCRdMMuEsywsr/dtauNAzM+tEW7LCfMRTLluoDIITa2mOkSzoi5RI7
	 e3gt3e8RvVc241wsiqX0oGS0qjyhUaWApbntKea/kaIDRtixX9nbEGLWLrRoKEgNNhcu3
	 yhRUgQ5g/oO68pPCLXGc2VJ96wcojjoqq6AuNJp0QHAvN+OMpc9Bwxu2tUKKcMoNYUUAE
	 tiIfEtEmJ+mXyWNcQ/ovn5T8EkzxLhklVioaZdElOQmPH9GPkmNzIRZB6cLkCy7btNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837015;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fPDIijB9RirBmGbhsZQGz+Vxnk2uxSWcG5DywmY/Pkc=;
	b=jS55h7rmJB2aAidv1wsDTtA3fcCxGK/OOg5O8JkChIHwtHbqi1zYVm8IDYuEZ5ub0RKR
	 PgZ4VenfogTqP7vgblU+g9YMwGKuYA2vkamK1xbmmq4bwx4l4SIvQPClLTw39xyuHn2Q6
	 oKveToa1e+qf2j64S6kzmMEnIeNeethikPV+s28BLGnyha4zk+rR7nU3XTrnyjBHtTP26
	 pLZD+7ah5onFAnUkFYi5bsC0r8BxFEqGmkfJaEYkaKipEg6FHHBtLI1NWCkDkjY5J3fnJ
	 nimhJOyr8ez23JZqoj5Y76DHzA9otgeJPOdUJWlmwqb7D5M4PgdGCXGteJj1MyooT/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wN+fdBEx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EF1606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wN+fdBEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9061F00936;
	Wed,  9 Dec 2026 17:23:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837014;
	bh=fPDIijB9RirBmGbhsZQGz+Vxnk2uxSWcG5DywmY/Pkc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wN+fdBExKZScdC+1PeAvRHASqtQ3fPKB/HiirISgZOQviblodmqgFOBCI6fuJViiE
	 zUOh4rTFXlI1KW3nAD3Ujfz8U2Jh3twY0+gV5kyD5FvKg91Yu94T0gDQHAlalXtNum
	 B1NYvp97lZdmAG+CWsab+iymM2z2PK4eoNtTVArA=
Date: Wed, 09 Dec 2026 09:23:34 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-8-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-8-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-dinode-suballoc-bit-check.patch removed from -mm tree
Message-Id: <20261209172334.BB9061F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the dinode suballoc bit check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-dinode-suballoc-bit-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the dinode suballoc bit check
Date: Mon, 09 Nov 2026 20:20:57 +0800

Fold the i_suballoc_bit against ocfs2_suballoc_bits_per_block() test into
a predicate.  The rationale comment stays at the call site, next to the
error it explains.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-8-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-dinode-suballoc-bit-check
+++ a/fs/ocfs2/inode.c
@@ -111,6 +111,12 @@ static bool ocfs2_dinode_has_out_of_rang
 		(u32)le16_to_cpu(di->i_suballoc_slot) > OCFS2_SB(sb)->max_slots - 1;
 }
 
+static bool ocfs2_dinode_has_bad_suballoc_bit(struct super_block *sb,
+					      struct ocfs2_dinode *di)
+{
+	return le16_to_cpu(di->i_suballoc_bit) >= ocfs2_suballoc_bits_per_block(sb);
+}
+
 static bool ocfs2_valid_inode_mode(umode_t mode)
 {
 	return fs_umode_to_ftype(mode) != FT_UNKNOWN;
@@ -1601,7 +1607,7 @@ int ocfs2_validate_inode_block(struct su
 	 * BUG_ON((count + start_bit) > ocfs2_bits_per_group(cl)), since any
 	 * group holds at most ocfs2_suballoc_bits_per_block() bits.
 	 */
-	if (le16_to_cpu(di->i_suballoc_bit) >= ocfs2_suballoc_bits_per_block(sb)) {
+	if (ocfs2_dinode_has_bad_suballoc_bit(sb, di)) {
 		rc = ocfs2_error(sb, "Invalid dinode %llu: suballoc bit %u\n",
 				 (unsigned long long)bh->b_blocknr,
 				 le16_to_cpu(di->i_suballoc_bit));
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

