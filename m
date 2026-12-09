Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837040;
	b=Cgxqy286dtEDhHLbdKMhfQiG10gOas+9uYfu+EeVUmiko5N4J9hBhCNgnNv8neVA/byT
	 K6PMOFYDbINhnszkGKGFg9NM7PRyOWl/HT4s7clbVmRCRa58ETgUZECz54Gey9vZuZHZy
	 9J7DKbTvA7dDItMvvl8p1XBQaZ2ZPO5Pnq0USJ8J8P73ipnwAr1FGwbgIR1fJaAyKghEo
	 ZCN3OQPLH1g/6ZzWleKCrL/HMdbrCOumk+9mzdcDYizG/iw/Q3BOdwFwVn3oK+uJnxsy0
	 rer4ZsUGyBEYHJStFPwHl1hKA6a0YsCoE6DYGYOKyFGNJ7bJmPn5o9bRPIoEB27ElnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837040;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mqXzV8G6EtjXh5PLpL2bmRAf8/iRtBVhAUueKzxgaaY=;
	b=j3Em0SMCxyV5/6/sj8rqU8MOTPYsvkoSw4Cnd1iqG0EwuE+ELuzzV3gzsdOvm0zDj/4m
	 9f1IMkKIMayoki5kxm74a+tNCelbLuiGBFK+XGXoQipfYIcxFaydFobJAGYM330bEMdg0
	 jnYPCXhAIhINMSXGLgXKlM1Ffa4m7UZfhBVfMLbs9dnswP0qfs14CCeNvoRt6wuKV1Zwc
	 oMdaHSBkL75tVuLQRU7ConHVMnNa5/euoCUqyTqHm3m8+0TkrvxoKwlTjwrjcmQqLkV48
	 zuouidQo8MehODIr0y0UeJghsw8kP4scBZKLhs3TR60pdibgtM4bOuhjmfMe0BjnEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xhq2XOfq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABD7606A336
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xhq2XOfq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A555C1F00936;
	Wed,  9 Dec 2026 17:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837040;
	bh=mqXzV8G6EtjXh5PLpL2bmRAf8/iRtBVhAUueKzxgaaY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xhq2XOfqyrG3/esrPADPsxRn1pMSX+umii1+K2SRmmHEwXFs+mf1O+oCoU+UtijzI
	 ZWWmf9mAxBXfG/ggq1igcQd98+4ZEr8FoTZSNGrJNtDYC5L+829EtB6VNWNeR7wTm2
	 dbJRhKLLrGKgxP0qhzNfWKg0bmMDzRBAvv7K/NEU=
Date: Wed, 09 Dec 2026 09:24:00 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-28-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-28-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-inline-data-dinodes-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261209172400.A555C1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check inline data dinodes in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-inline-data-dinodes-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check inline data dinodes in online filecheck
Date: Mon, 09 Nov 2026 20:21:17 +0800

Wire the inline-data guard and its three sub-checks into the filecheck
validator: allocated clusters on an inline inode, an id_count beyond the
space available in the inode block, and an i_size beyond id_count.

The size-without-clusters check now needs an explicit goto bail.  It
previously fell through to the bail label because it was the last check;
with checks following it, a later failure would overwrite its INVALIDINO
code and report the wrong reason.

The id_count maximum stays a signed int in the message.
ocfs2_max_inline_data_with_xattr() subtracts the unvalidated
i_xattr_inline_size and can go negative on small block sizes.

Link: https://patch.msgid.link/20261109122121.21473-28-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-inline-data-dinodes-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2105,6 +2105,40 @@ static int ocfs2_filecheck_validate_inod
 			     (unsigned long long)bh->b_blocknr,
 			     (unsigned long long)le64_to_cpu(di->i_size));
 		rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+		goto bail;
+	}
+
+	if (ocfs2_dinode_has_inline_data(di)) {
+		struct ocfs2_inline_data *data = &di->id2.i_data;
+
+		if (ocfs2_dinode_has_inline_clusters(di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: %u clusters\n",
+			     (unsigned long long)bh->b_blocknr,
+			     le32_to_cpu(di->i_clusters));
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
+
+		if (ocfs2_dinode_has_oversized_inline_data(sb, di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: inline data id_count %u exceeds max %d\n",
+			     (unsigned long long)bh->b_blocknr,
+			     le16_to_cpu(data->id_count),
+			     ocfs2_max_inline_data_with_xattr(sb, di));
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
+
+		if (ocfs2_dinode_has_inline_size_over_count(di)) {
+			mlog(ML_ERROR,
+			     "Filecheck: invalid dinode #%llu: inline data i_size %llu exceeds id_count %u\n",
+			     (unsigned long long)bh->b_blocknr,
+			     (unsigned long long)le64_to_cpu(di->i_size),
+			     le16_to_cpu(data->id_count));
+			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+			goto bail;
+		}
 	}
 
 bail:
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

