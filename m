Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837043;
	b=jd4suqlcfOEdG+fapq9lGkwiQYjAsrDCs337+ZZiWSwBLDMZD9xt724E3ma0YLI7Be3U
	 0BousbwXDxiBqYLYDZgjQI1gYUzHbDS52CTM41uwxnr/sCWHAmLWFSSJScdFegIwecex3
	 E6SLO0UWsfcObSF8RtoDYyvFPNPgL8Y/Qy4qMvgQbPy87jmZVLMflHmgLGaJTqdRyGaM2
	 KQkPIFlgsxxw80Y4gc4kPFVnI7QF7gGyrhWX0MFQk89Hfzx2LDa5yFWcR3cTx55en9IzR
	 6oRFTT/pnVBtWKriij7hRRsk1UKE/16ltXLRSbqePsC6CioMB7KcwkaA4YuLgbGrxSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837043;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=g/x90hhuwheofepIILlEN3j3zRWVVJpo3hfIp6PCeaQ=;
	b=uDTVX6yNNRn5xOfiT+eoviH4jIeH90T+/K0QU/uA8cL+sNtVn19VpUc1v7lUHaLRYYD4
	 Lz4svdMxvPH7N24h9OmUggiA6gbZLnCN5XBjyCruySLND0u/aXHozd1P9NFNoTxNocyUn
	 hSWCylR9pOzBder+uzXBep8Ej8sE6EOVP2PzaBNFJSeXb82otUWfhhE7nFsZlKS98b47O
	 MgndhraXC0HiMWT7+rvoNk55G91LfcwMXIOJTfaHrdeCgWtLG65uDxltJ4wrsog+VJDWP
	 6AM5UhYH0dzaNUNxCHpCyJUAVP6Gya0wOvBwMn28kuXcg/G16EXQpK9gl9/LggbwZjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RN70XK+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC34606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RN70XK+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491A41F00936;
	Wed,  9 Dec 2026 17:24:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837043;
	bh=g/x90hhuwheofepIILlEN3j3zRWVVJpo3hfIp6PCeaQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RN70XK+jr6Wcyto5NVeXHDGq/NXpKjKg4kgPYDFaNKqeWTOLsYpdhCuU5AnVxp1+g
	 h9KvXHSMjXTIfp+bK5okntjWBPJ5RjQTBi8UQS2y63P3jp6NqjsS03LVUud10T0bk8
	 KTKUADVamkw/haIwwUE38RRX4USvPyFPUOZX6xk4=
Date: Wed, 09 Dec 2026 09:24:02 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-30-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-30-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-chain-list-dinodes-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261209172403.491A41F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check chain list dinodes in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-chain-list-dinodes-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check chain list dinodes in online filecheck
Date: Mon, 09 Nov 2026 20:21:19 +0800

Wire the chain-list guard and its three sub-checks into the filecheck
validator: cl_count against ocfs2_chain_recs_per_inode(),
cl_next_free_rec against cl_count, and cl_bpc against the cluster to
block size ratio.

The bits-per-cluster predicate keeps the two bitmap_blkno conditions, so
the global bitmap inode itself remains exempt.

Link: https://patch.msgid.link/20261109122121.21473-30-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-chain-list-dinodes-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2165,6 +2165,37 @@ static int ocfs2_filecheck_validate_inod
 		}
 	}
 
+	if (ocfs2_dinode_has_chain_list(di)) {
+		struct ocfs2_chain_list *cl = &di->id2.i_chain;
+
+		if (ocfs2_dinode_has_bad_chain_count(sb, di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: chain list count %u\n",
+			     (unsigned long long)bh->b_blocknr,
+			     le16_to_cpu(cl->cl_count));
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
+
+		if (ocfs2_dinode_has_bad_chain_next_free(di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: chain list index %u\n",
+			     (unsigned long long)bh->b_blocknr,
+			     le16_to_cpu(cl->cl_next_free_rec));
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
+
+		if (ocfs2_dinode_has_bad_chain_bpc(sb, di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: bits per cluster %u\n",
+			     (unsigned long long)bh->b_blocknr,
+			     le16_to_cpu(cl->cl_bpc));
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
+	}
+
 bail:
 	return rc;
 }
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

