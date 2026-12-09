Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837037;
	b=Zzs1wPm1QAScxWYBvx4PeVqBYZTQIW8ysmlROgNNFyslIdT8Q0ArOEasdiqEDpdd3FsL
	 HbQVF30t2Fw1hk5sNisBWzC+Bqc0WSD2jpEu60M5AQ9iTJTjN5Oz27hQlOlSRaNIjVVl+
	 FT76k9O3KgK5Sk6SBfV5iswZAUrwJKoRkSwLRhag++TWQEqbDBXvjunkPH8IwWHByj22f
	 wa60pBF/QfQYg1YGj44X6DU0/CqY12K9uWmq6d+bfnj5Be5T4nMA0hZ8d7TS4MWjNCWw8
	 QJe98OO7QzwJ+YxGWm/FLKEz/IE52RPqHg69U2X5pTTIAnPN7pfIDjOTSVXTjxKc9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837037;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=iMiG7LheGJDcq+bGPIqZPkbj8M2oxB91FCk1EqvzjzU=;
	b=kiPC8AuojZ+SaOlrl4FqVN+h08/8ZAv8mzUbxROdgxjx/8RBpqFkaG2VxRa5rpN4WbuG
	 3y/O+depyZqAhw3Jlwb/xumQUk9RoNdF9EybvdMjd9vzj728b4ITuvYFm3C0Plob2Jd4R
	 liXoXA7FmRQ2B1VdhocLXMQ3lULRe2KBHqp2jqjktDps/P17Zy9e9rzIn3vdic0OVriIO
	 2v3xDh3reY2XOUHdAgWR3ywr8/T/zQFLh0DpQKmJnts9ya8jjV5eo4PFrLxgoxmPtizKD
	 BczhuyjgMwM22QcGVxXjXKt1/zVo/zFH75hh1r/Vy6SkFpOobnRJQUjty/ViHCcFxJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NjH2ekqv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0032B606A335
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NjH2ekqv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3961F0092B;
	Wed,  9 Dec 2026 17:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837036;
	bh=iMiG7LheGJDcq+bGPIqZPkbj8M2oxB91FCk1EqvzjzU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NjH2ekqvMYq3qUFl+ECPBElulzo9hbJBS2+8K1Nescuo7pXW4Bdd0+jmwdEE0YjFo
	 0Km4D+ZlJ03569K7RCyZgyKqca59Hy/h91ttB0IKNaMH5bRWYWP0dy7SmCSUljS5EJ
	 fn4v098CT1oVWlghiHRZjsjbnkm6DumaqPaWORtw=
Date: Wed, 09 Dec 2026 09:23:56 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-25-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-25-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-dinode-suballoc-slot-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261209172356.BF3961F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check dinode suballoc slot in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-dinode-suballoc-slot-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check dinode suballoc slot in online filecheck
Date: Mon, 09 Nov 2026 20:21:14 +0800

Wire both suballoc slot predicates into the filecheck validator.  An
OCFS2_INVALID_SLOT on a non-system inode and an out-of-range slot keep
their separate messages, so the log still distinguishes the two.

The range predicate excludes OCFS2_INVALID_SLOT, so system inodes
created by mkfs.ocfs2 from the global allocator are still accepted.

Link: https://patch.msgid.link/20261109122121.21473-25-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-dinode-suballoc-slot-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2029,6 +2029,24 @@ static int ocfs2_filecheck_validate_inod
 		goto bail;
 	}
 
+	if (ocfs2_dinode_has_invalid_suballoc_slot(di)) {
+		mlog(ML_ERROR,
+		     "Filecheck: invalid dinode #%llu: suballoc slot %u for non-system inode\n",
+		     (unsigned long long)bh->b_blocknr,
+		     le16_to_cpu(di->i_suballoc_slot));
+		rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+		goto bail;
+	}
+
+	if (ocfs2_dinode_has_out_of_range_suballoc_slot(sb, di)) {
+		mlog(ML_ERROR,
+		     "Filecheck: invalid dinode #%llu: suballoc slot %u\n",
+		     (unsigned long long)bh->b_blocknr,
+		     le16_to_cpu(di->i_suballoc_slot));
+		rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+		goto bail;
+	}
+
 	if (!ocfs2_valid_inode_mode(le16_to_cpu(di->i_mode))) {
 		mlog(ML_ERROR,
 		     "Filecheck: invalid dinode #%llu: mode 0%o has unknown file type\n",
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

