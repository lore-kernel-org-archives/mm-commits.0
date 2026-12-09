Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837025;
	b=PNnxsU7j9tURk+ppKe6i6fk9mc1IjxdcClcUptQ3Gp1cUx4m0K0tqHjmCPi3BSxTbSf3
	 W/PdP1tvUPAA0zAK+AWnmP9Pgt5Dcb8KWEIBgIAF0nZfzrJpuhQRoz3DWBNMrFwwRw7hz
	 ttw23OmeAxzag0dXFh4C5NxW4nLOuL4XLdI9l58y3UE52GTxw1AZrVNvNSvJwqeVOF6bR
	 WRqx3OcaQ7HEIe4t0H8IBAj9MDAFPF1uhssQm/j/DReuwVQcIT6vgJlrI94qMOw6tjP4S
	 7+jzSiLBSXGjxt9uDretinYnxfmTWvM57bAUSOJ2s6Ot27Xlqy8YePWfW+UJD+Njtrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837025;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EqAnHDAC4POBy21Sys6VCElDhDpt5yWTCTtY3aSnmT4=;
	b=sZm8CWP8HB1EKbQI5CQytIJHcV6PEhfXtSKjAV40EHe3oVIFyFqtGfk8k/H/j4HFO3Tt
	 4ofOPxAOVjF4cEzd4oHEi8VnoRZdeTqTmG86XWjHLY+3Ah2lxrFnVbG9J2iKYoNsw1SSN
	 APQf1oKPRh5gn9dTzBlkyFJcn14awoA07Esy0V3zEUndqvo3Ar2ZjF2QHY/lePEWjFRed
	 ct01iUbo05v4A7Hxu66vk7pb4rpeqadJDz0FKuzdNHekE4dM9Jzju8/D/bkjDm+hT5IB/
	 RYIfgyurD1vF1wfnJ1Hz+dRk5Y4t/Dr1XPhVhrRIA9XIQv3Bq7cpR9Q+9AiYYZF6Mug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="F/y50gUS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4283E606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=F/y50gUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031881F00936;
	Wed,  9 Dec 2026 17:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837025;
	bh=EqAnHDAC4POBy21Sys6VCElDhDpt5yWTCTtY3aSnmT4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=F/y50gUSSygWWpALAJKSlyYKcbHr2Nc3hnUnaOXgVgBmVrN4CNOSL8TKi44egcHoT
	 nZLp6eATUDE2VdCHJ0XzoW9l5w8PHNvRvshdtE+Yt/ZbpRpqw30TvVzkxbddSJ4uhk
	 c8e0TzGaQbs7pTgCWB5YndaXxQ8QKMiQrAbVmJA8=
Date: Wed, 09 Dec 2026 09:23:44 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-16-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-16-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-chain-list-dinode-guard-and-count-check.patch removed from -mm tree
Message-Id: <20261209172345.031881F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the chain list dinode guard and count check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-chain-list-dinode-guard-and-count-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the chain list dinode guard and count check
Date: Mon, 09 Nov 2026 20:21:05 +0800

Introduce ocfs2_dinode_has_chain_list() for the OCFS2_CHAIN_FL test that
selects the id2.i_chain union arm, and ocfs2_dinode_has_bad_chain_count()
for the cl_count against ocfs2_chain_recs_per_inode() test.

This mirrors the guard predicates already used for the inline-data and
fast symlink groups, and ocfs2_dinode_has_extents() for the extent list
group.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-16-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-chain-list-dinode-guard-and-count-check
+++ a/fs/ocfs2/inode.c
@@ -226,6 +226,18 @@ static bool ocfs2_dinode_has_unterminate
 	return strnlen((char *)di->id2.i_symlink, i_size + 1) != i_size;
 }
 
+static bool ocfs2_dinode_has_chain_list(struct ocfs2_dinode *di)
+{
+	return le32_to_cpu(di->i_flags) & OCFS2_CHAIN_FL;
+}
+
+static bool ocfs2_dinode_has_bad_chain_count(struct super_block *sb,
+					     struct ocfs2_dinode *di)
+{
+	return le16_to_cpu(di->id2.i_chain.cl_count) !=
+		ocfs2_chain_recs_per_inode(sb);
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1840,12 +1852,12 @@ int ocfs2_validate_inode_block(struct su
 		}
 	}
 
-	if (le32_to_cpu(di->i_flags) & OCFS2_CHAIN_FL) {
+	if (ocfs2_dinode_has_chain_list(di)) {
 		struct ocfs2_chain_list *cl = &di->id2.i_chain;
 		u16 bpc = 1 << (OCFS2_SB(sb)->s_clustersize_bits -
 				sb->s_blocksize_bits);
 
-		if (le16_to_cpu(cl->cl_count) != ocfs2_chain_recs_per_inode(sb)) {
+		if (ocfs2_dinode_has_bad_chain_count(sb, di)) {
 			rc = ocfs2_error(sb, "Invalid dinode %llu: chain list count %u\n",
 					 (unsigned long long)bh->b_blocknr,
 					 le16_to_cpu(cl->cl_count));
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

