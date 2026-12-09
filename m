Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837016;
	b=yIjJ8xNikchPjIMGxhp0AnCkszPQnFca9YW9pxjNSyZvnB138FMBOF7eMNu9SbFBOPsL
	 H92KJ2kgdDr/smN4r/aQ5hbug74N6IMxrD/j8DL+U69ykgTfN3wNR10IGXhe6cFpLjLbQ
	 NPpi/jbm73HTcPa4IoeH1GZ0DN3w7cFdlqpzA8vYsQIs0yA1+uqHfBE29a9qIqqPoV44w
	 iY0OpEiq75qJ1GbryhndewjWpEFyF3K+9BFlBmYh2DaAv+W2JgCJWwMTwNsql7+drhzd0
	 XdYO3Uj/U2LDZoYHIUvpSYcEWcFvAbWww2JqyFW73DsmZbo3ZRweSjkGFRo4gmVWXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837016;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=C4hVIyPA/02PPAg7dRc2C3q9FI0TW52R3KHAdCeBoy0=;
	b=pWMsExkPT1yi9v3rDOh/ZWBgUdljnrZBmwjxshAMhccX5QZcYGnq5200vzoVft9VpSa8
	 ebKE7gIK+jOYJwYo5KDxYsYGcYHI96tFgWHW+L+Blyfn1R+ytEFP3GDZjIpEYkg3gg2rY
	 r5P+lWrFadHjM/rVSksfWZmt5b08r5b7bdsEGAuY8TxBgov5F6NB47v/nNk8/1q4c2pfM
	 v/3gNHqSFm1iWLtHEvgfveErldaqdCoSOwb27GhVAl6B/5QWICa++6CIBjv8Db7WapNTu
	 EsM75WnF3pIZMKKh4IDXCvuBRagEIj3lv1g2qfqNsmU3vJp6yfBsQaF9XjD4GOVf0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WuLp4bhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41403606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WuLp4bhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0681F0092B;
	Wed,  9 Dec 2026 17:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837016;
	bh=C4hVIyPA/02PPAg7dRc2C3q9FI0TW52R3KHAdCeBoy0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WuLp4bhP9lercFbXq2x8mg+CA/xWohdP36TcjUG39TakuC5dJHR74Pb2XoourYVOy
	 6gQSwIjUcnWMYPAXu8Qvz+GYsj7rL6c3M4gCCJOZofI7Yyh+VtKzMHAOG1gbFh/hBG
	 hVEFEJtVBgj8N888EIT0N78zWCo9rnVEg1P3xeu4=
Date: Wed, 09 Dec 2026 09:23:35 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-9-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-9-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-dinode-orphaned-slot-check.patch removed from -mm tree
Message-Id: <20261209172336.0C0681F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the dinode orphaned slot check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-dinode-orphaned-slot-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the dinode orphaned slot check
Date: Mon, 09 Nov 2026 20:20:58 +0800

Fold the OCFS2_ORPHANED_FL guarded i_orphaned_slot range test into a
predicate.  The flag test stays inside it: i_orphaned_slot is only
meaningful when the inode is actually orphaned, so a bare range test
would reject valid inodes whose orphaned slot field is stale.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-9-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-dinode-orphaned-slot-check
+++ a/fs/ocfs2/inode.c
@@ -117,6 +117,13 @@ static bool ocfs2_dinode_has_bad_suballo
 	return le16_to_cpu(di->i_suballoc_bit) >= ocfs2_suballoc_bits_per_block(sb);
 }
 
+static bool ocfs2_dinode_has_bad_orphaned_slot(struct super_block *sb,
+					       struct ocfs2_dinode *di)
+{
+	return (le32_to_cpu(di->i_flags) & OCFS2_ORPHANED_FL) &&
+		le16_to_cpu(di->i_orphaned_slot) >= OCFS2_SB(sb)->max_slots;
+}
+
 static bool ocfs2_valid_inode_mode(umode_t mode)
 {
 	return fs_umode_to_ftype(mode) != FT_UNKNOWN;
@@ -1614,8 +1621,7 @@ int ocfs2_validate_inode_block(struct su
 		goto bail;
 	}
 
-	if ((le32_to_cpu(di->i_flags) & OCFS2_ORPHANED_FL) &&
-	    le16_to_cpu(di->i_orphaned_slot) >= OCFS2_SB(sb)->max_slots) {
+	if (ocfs2_dinode_has_bad_orphaned_slot(sb, di)) {
 		rc = ocfs2_error(sb, "Invalid dinode %llu: orphaned slot %u\n",
 				 (unsigned long long)bh->b_blocknr,
 				 le16_to_cpu(di->i_orphaned_slot));
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

