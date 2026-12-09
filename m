Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837029;
	b=DQ/a3T3ZVQjcsNwp64Drp5S77IqmzuCyFlYJ9+5+dXyVZx/LH3UTZUG/frfGuhTeye1q
	 CNOGWaLhK3I8UJZzfcQj3B83jbj3V9poNkgxsgF72XHhtfX9799EKMF7Ag52sdrNS06cy
	 BH31KCsy70ndHvCSNj1gHVzDVqT3S4KHxYq3E93nHOvhazNa9PwKCFHF9UUDgd37OEmvh
	 JU/bUjHHmtEHUCWAVupOsTRq1EWeftGdVk8hg+1db2SPAKvOOK/JhYepSH9pnzZhQODum
	 GrTyrV1bDVjmBA28H2ZNz3+tEy+KOTo0hyFb6M8AXyyStvmTh/dCigAGWw+FqpatJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837029;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MotzT5aW0ydepIQc6fcHecGKXIayQWRw856cvfXhmAg=;
	b=MalD4pEj57Map2Dr0gLA5hz/VdBRzu+drY0khbdE7K4mGJw6iYQUiWRR+cQmUyDCAs5c
	 CCe+3sh51BcKfaLXCZz8PEGz+WQOlvA7hi50oZhUVi8ysPPdUtzPptQdFkYFCcYBge+KH
	 gHYb+PanRuCFJ7qSBV3eeEtC740QzH7RbWmgPajv9/NntqFiBR3SXBioG288Q9qvibKM8
	 D7Uo+/W0sLkOPgZpkGPOHEMGNzDXLJxoEEHMQLIhz72CySJMwpWbkJYLwshB4ii9jD7Hq
	 1EvyT1mdqRWTxPxP4B+xcJielNoqR6RX3fyA1uWDefbk9JNPHRzHBr+w14d7L22/z9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BYfCBGi8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3386D606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BYfCBGi8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23081F00936;
	Wed,  9 Dec 2026 17:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837029;
	bh=MotzT5aW0ydepIQc6fcHecGKXIayQWRw856cvfXhmAg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BYfCBGi8LOlUh1HrQAk+/Cs9gXasRZpqeYxrPhkdDqqMgKuHpws0dlMMCM0s7FvNm
	 qzwqKKZMz9E9LyeOPn6Jo7n26r6dXI2BA4zhfuHcPJlW70fZTUP+JfG37wQCeKYSFt
	 zN+6Zt3SPVJ241qnXWrpNwq5XNL5N4ttVLOT60Ts=
Date: Wed, 09 Dec 2026 09:23:48 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-19-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-19-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-dinode-refcount-location-check.patch removed from -mm tree
Message-Id: <20261209172348.F23081F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the dinode refcount location check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-dinode-refcount-location-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the dinode refcount location check
Date: Mon, 09 Nov 2026 20:21:08 +0800

Fold the OCFS2_HAS_REFCOUNT_FL without i_refcount_loc test into a
predicate.  The flag test stays inside it, since i_refcount_loc is only
meaningful for a reflink-capable inode.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-19-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-dinode-refcount-location-check
+++ a/fs/ocfs2/inode.c
@@ -254,6 +254,12 @@ static bool ocfs2_dinode_has_bad_chain_b
 		le16_to_cpu(di->id2.i_chain.cl_bpc) != bpc;
 }
 
+static bool ocfs2_dinode_has_refcount_without_loc(struct ocfs2_dinode *di)
+{
+	return (le16_to_cpu(di->i_dyn_features) & OCFS2_HAS_REFCOUNT_FL) &&
+		!di->i_refcount_loc;
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1891,8 +1897,7 @@ int ocfs2_validate_inode_block(struct su
 		}
 	}
 
-	if ((le16_to_cpu(di->i_dyn_features) & OCFS2_HAS_REFCOUNT_FL) &&
-	    !di->i_refcount_loc) {
+	if (ocfs2_dinode_has_refcount_without_loc(di)) {
 		rc = ocfs2_error(sb, "Inode #%llu has refcount flag but no i_refcount_loc\n",
 				(unsigned long long)bh->b_blocknr);
 		goto bail;
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

