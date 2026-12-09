Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837026;
	b=yNqkXYYvCsRVKcZq3/o0+IlwcrB6cOABQTWT4mZYeGYovZUrCu1wDP5o3Hdi3QuAicR0
	 L4e9xKExR4pE0gkAWYBa/5GujjXnYz8yjfA0ZnYAJJjpEB70oYLzgbAZ6uJCbiLm+VFgb
	 rIwD/gfXVfdbaBAvrts/vspCAHGjnX/LcAUVIRDygxhBf1QfqWU+l/002GpWOH8yshYH1
	 xGoTZ0kNNrrf1f2s60SuLnoUMk6pvNQlf4KxY/KmGnGVp/WtSup0i2lMNFZRT1zhjKglG
	 FMtH7eq5y+csK9fXH3fvjRjoKYIB3nxgllAhJ9w/3Nv6L63dIRBfgduvk/kUXH9JCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837026;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=oJz3sm/bzXqlwOv5S9iV89IwG9ZZ7G9nrH5wtvLJjig=;
	b=h397U8M7JRVOpjFabKYpEhjrtXqiK/R7wdLsZ92Wt9FTB4pXbHtpbxBUXyJLd4DmHeus
	 Pmu03O/DjIlyjH0kIQIKXdQJ6UIa9u9Lx9xLVI6+MZ8qI1PkBZNOb4vjl9POoXO55/UR3
	 pH2Eo2gtfYnIu0UTcgSCM8zHJQ5t9g9U39tvF8/1oAzF9NiulujmBmCW/AKGDfmovHgXJ
	 7ux1fDqKb/njOFHCMKIOGma04RB4Ra+QofHGvWS1ELtSPmRPuXKxvs9fbvdKat8kgnZPU
	 an46m1HnbLh/b5NQ1UXeEt4fWKjemxIsUlBKwluTaiw/8y5nNQIaUlRNnVmwawG1R4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EltGqGCT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D4A606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EltGqGCT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58C011F0092B;
	Wed,  9 Dec 2026 17:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837026;
	bh=oJz3sm/bzXqlwOv5S9iV89IwG9ZZ7G9nrH5wtvLJjig=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EltGqGCTNfrImwmbXmnTampwR0z3JfFahJZp6PhuJRe7pparybWYLhbiTNWcGCtQF
	 vXnvm/3UNxRJNn9Nj6kGrrWtXQfs539zgLP/pM/iutJfUuUCJT0I6HC2m6O/NWcBPX
	 wkft+jVY7g5/jx3hTUU+x0WCX2gvp0bOvE3ej2kc=
Date: Wed, 09 Dec 2026 09:23:45 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-17-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-17-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-chain-list-next-free-record-check.patch removed from -mm tree
Message-Id: <20261209172346.58C011F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the chain list next free record check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-chain-list-next-free-record-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the chain list next free record check
Date: Mon, 09 Nov 2026 20:21:06 +0800

Fold the cl_next_free_rec against cl_count test into a predicate.

ocfs2_claim_suballoc_bits() in suballoc.c open-codes a similar test that
also rejects cl_next_free_rec == 0.  It is left alone because this
predicate is not equivalent to it.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-17-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-chain-list-next-free-record-check
+++ a/fs/ocfs2/inode.c
@@ -238,6 +238,12 @@ static bool ocfs2_dinode_has_bad_chain_c
 		ocfs2_chain_recs_per_inode(sb);
 }
 
+static bool ocfs2_dinode_has_bad_chain_next_free(struct ocfs2_dinode *di)
+{
+	return le16_to_cpu(di->id2.i_chain.cl_next_free_rec) >
+		le16_to_cpu(di->id2.i_chain.cl_count);
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1863,7 +1869,7 @@ int ocfs2_validate_inode_block(struct su
 					 le16_to_cpu(cl->cl_count));
 			goto bail;
 		}
-		if (le16_to_cpu(cl->cl_next_free_rec) > le16_to_cpu(cl->cl_count)) {
+		if (ocfs2_dinode_has_bad_chain_next_free(di)) {
 			rc = ocfs2_error(sb, "Invalid dinode %llu: chain list index %u\n",
 					 (unsigned long long)bh->b_blocknr,
 					 le16_to_cpu(cl->cl_next_free_rec));
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

