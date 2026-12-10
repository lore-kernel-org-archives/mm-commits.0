Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946241;
	b=oWpV6lCnmUsSbHdNSYO+tAaMl0eP0ECmaP/A0agaIZ7K9r5scGaEuJ5nkcR2Hk95RsYw
	 0gebDU9xh7FfhZzOmATTDY9mNPf6ZRYOQQwtTUclLJfHfLo6IfaDCMfe10+wuQeBTC7er
	 phVroSNKSWuISnmKmIU8XLbB9w1e0/u4tbc4NrByvAGyRXP0WajvRWrjyol0+POczS9mR
	 eG64TMuwRwJXiU+OTikatCSIP+ob8EYfhV5m2i7Ezak10jKDbMLSQMNiQVW/kqlMD7B7t
	 z2TSqj7y/uaSC+MwQE3wwxgv7L4dx61SRL1r7Siw/UTFRs0AHacAWpm2L7zNqPqMtFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946241;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rEEY0lpGaCpiakYcxRfDGCUA3wIFFfa2KmtKDg+1W1o=;
	b=RgRIK9ObYov1u8i6MwMjO5ODtzsxs3vcXb1SVYY7yInXLrr8fH/GeE0zMfHl7T65GNSD
	 ARV698i9hAvMwk1g/MLGaCIZzMTjd8SNyeEiin7suBrzRPODlxhx3RO+CoMZ0tS3SEGG/
	 U7FEJ45AfLLXvhsg+/Ux4sSZK8v0mztI2zoucfNt/g0diw0dujIPS4NIMmeFQAxJJhWNx
	 fiN9yY7++0ua18dSrjqkQ9D/+ZSFRuBMei7Nu4rMNkvdlpxelkjnJrb1GwJ7w+ihSPO+Z
	 Ehh1E5QP6K6b1kX3QWYuoQI87SXoxK2+GLvozoG1mPwSCNbhZUg4vP7zNtRBe7AfrUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kx9RPm2G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E92606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kx9RPm2G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFFE71F0092B;
	Thu, 10 Dec 2026 23:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946240;
	bh=rEEY0lpGaCpiakYcxRfDGCUA3wIFFfa2KmtKDg+1W1o=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=kx9RPm2GgGdKwIWhFRZjqYVKeXV9ZhyFvKNJ5LVrbtudLoW5NLEsULfqw6zhkg8Xw
	 /egH5+L8OVDuguzLReDdli5HU85F39MYjEFdbP5jzIpHbwu/hPu7rN1+s8rgBHKmj+
	 3jDYCq3RVUB0wbYfx3zyT3IUzFrFNSJJWAtEiTkE=
Date: Thu, 10 Dec 2026 15:44:00 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125025505.343454-3-joseph.qi@linux.alibaba.com>
References: <20261125025505.343454-3-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261210234400.AFFE71F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check chain allocator clusters per group in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check chain allocator clusters per group in online filecheck
Date: Wed, 25 Nov 2026 10:55:05 +0800

The online filecheck validator reports every dinode condition that
ocfs2_validate_inode_block() checks, with its own message and an
-OCFS2_FILECHECK_ERR_INVALIDINO code instead of ocfs2_error().

Add the clusters per group check there too, so a corrupt cl_cpg is
reported by the filecheck interface as well rather than only being
discovered when the suballocator extends the allocator.  As for the
other chain list conditions this is not repairable, so it reports
INVALIDINO and leaves the block untouched.

Link: https://patch.msgid.link/20261125025505.343454-3-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2221,6 +2221,15 @@ static int ocfs2_filecheck_validate_inod
 			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
 			goto bail;
 		}
+
+		if (ocfs2_dinode_has_bad_chain_cpg(sb, di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: clusters per group %u\n",
+			     (unsigned long long)bh->b_blocknr,
+			     le16_to_cpu(cl->cl_cpg));
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
 	}
 
 	if (ocfs2_dinode_has_refcount_without_loc(di)) {
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are


