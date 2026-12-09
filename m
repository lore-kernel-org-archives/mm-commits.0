Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837046;
	b=aHBBVV5eqG/5nkZPPxULs2LfQA4AGA3FZq3fvT4HSQLS0SgrHnL3LFnJ4taBFkL4HX3q
	 TFgyESLOF3CaIXsMrLGQZogfo9QuNjbuQoSwtrSWQoUROzq8/JPDf3kadc1TLEtPuVlA4
	 kJWKDnU24djIzznQGptd8q5c5JaVQ7S5FQA9VL2ZVgnW4tNR4ipZ80XNJtHa/HwMOEtR8
	 8S0eQVltAzG3ll+r8DPXKt6vSMpCFIbSuh7mB1ti+cZkj8zXn+cCSvXIHPJOmnpXCSuiH
	 8Y+gFsBObjfuqGjedRjLKgp8oVRI0F8ABsfSdwus3F3OBrUXtYCo2LqLujQc7YiTOYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837046;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=z0l4xgur2/re2Sn+3ga6bLlrO4YMkMisuKlVHKQ/Y04=;
	b=A7ElPAhmSNkHGaY7v3Dh55PLq9R77QSggoLuo4oAd9UP8oM9PpZ9fzdfhPikQfzkBkCB
	 Y+syS2NO3f4yUhiD31hSoBqbMjIv9WbVOKVJvzX1Y8sgoD6b+mFu+L+zHEt97w3hvVU7q
	 awk+NHy5kIsolOiogZya6RLKpPp5wzQzGszX8LcRRx4YiVK0ESQMDLGKxBTJBxUAlUsWD
	 ZI8Ow33kep3yWeX2w8stzVsd2t16d0Eja+bQDh1p3BpnN5m2xAmELpxcjhX4CfI8DBjQg
	 Ve3WSg1EzT+Wl0KO4yDIY/z7WZpO+LdDPIJriIHlPeONcrKpRtZ6SWfZjzDF9xYht5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Hag5l9k4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EB3606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Hag5l9k4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9BC31F0092B;
	Wed,  9 Dec 2026 17:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837046;
	bh=z0l4xgur2/re2Sn+3ga6bLlrO4YMkMisuKlVHKQ/Y04=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Hag5l9k41uKXGlaZbFqXrjhw+YmSEScWYJWpkIyz6XFsuV/GTLUPYKc/ac5ClyfpU
	 pSK1+BgOO9qDpLcb2URegbTOW7w+811fbMk09v0vsHwW1FoSsArIer6EnYBaP8Ce3p
	 pDOjACgz74Zl/uaMS8UiEtGpqZEprlEl4R8T6nYE=
Date: Wed, 09 Dec 2026 09:24:05 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-32-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-32-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-extent-list-dinodes-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261209172405.D9BC31F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check extent list dinodes in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-extent-list-dinodes-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check extent list dinodes in online filecheck
Date: Mon, 09 Nov 2026 20:21:21 +0800

Wire the extent list guard and its three sub-checks into the filecheck
validator: a zero l_count, an l_count beyond ocfs2_extent_recs_per_inode(),
and an l_next_free_rec beyond l_count.

This brings the filecheck validator to parity with
ocfs2_validate_inode_block() for every dinode check except the inline
xattr one.  ocfs2_validate_inode_xattr() calls ocfs2_error() through its
helpers in xattr.c, so sharing it would mean threading a reporting flag
down into that file; it is deliberately left out.

The l_next_free_rec predicate is already used by the repair path, which
fixes that field, so a repair of it now revalidates cleanly.

Link: https://patch.msgid.link/20261109122121.21473-32-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-extent-list-dinodes-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2204,6 +2204,37 @@ static int ocfs2_filecheck_validate_inod
 		goto bail;
 	}
 
+	if (ocfs2_dinode_has_extents(di)) {
+		struct ocfs2_extent_list *el = &di->id2.i_list;
+		u16 count = le16_to_cpu(el->l_count);
+		u16 next_free = le16_to_cpu(el->l_next_free_rec);
+
+		if (ocfs2_dinode_has_zero_extent_count(di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: extent list l_count is zero\n",
+			     (unsigned long long)bh->b_blocknr);
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
+
+		if (ocfs2_dinode_has_oversized_extent_count(sb, di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: extent list l_count %u exceeds max %u\n",
+			     (unsigned long long)bh->b_blocknr, count,
+			     ocfs2_extent_recs_per_inode(sb));
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
+
+		if (ocfs2_dinode_has_bad_extent_next_free(di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: extent list l_next_free_rec %u exceeds l_count %u\n",
+			     (unsigned long long)bh->b_blocknr, next_free, count);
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

