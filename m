Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837021;
	b=JgmG1Cy0RKH6h+AAv8TkRVPdrNg0g0Hy6+9fUvItHV9WxlxpZOCL1cEHx/BDEOKx6a3t
	 0HC7jD2Fz5PJAdkRwdodLGTX+8EeD2KWhY/HhvY7DUAIL9wJOWvQhaN1HfnSaH2mmVpKy
	 kHAIPYAGTopEhJQHhzR7usZBNvw1ySn7UP4pfy9fNhlvgTzJjW/kmqOL+peuaAj8mp+gn
	 OqTym1RbPRMYW8OfJb19vC6uLiJESN5Qar7RJGl1mlKtidph81lho/9ldgWpr0oZjywH2
	 u7EAfaf0Aqrr63+V4cCJmVCe1xHmOJwHamqLVtP3IstAn9vlziegkftqvB0sQ5ozUrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837021;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=LY60tWeuDD8nBdl3dJJtNBSgvES62mSQxYKe5/znX9E=;
	b=rxRcYTDS1W/NDPG8WrecVpq/AvgBFzTzlaCmvI4b/YVjftEBU+mJRsKoaK9FOeutse9M
	 NwHQ4dmFApah2UMzGDfjItf55DKk9+9pSJgDUgAc3a4YGoq1INvv+F37+cQSCAkVlEFPe
	 xfQuDo8b2rviWSjdB69IByGD1wMU8GuJux4rY/18TsetUNRi9omfuK9cki5x2UaCQB7yb
	 oiBuCNfhGL3OSNQJjE1/AKQDheIFCBPwS6R8Ox3wH7sX9olOgRv07/B+IhwxcV2bSP97S
	 5tByej2yAz83kmS0D+KCbrHfCy5x2GwnBYlJpL9ChT7cDsLLjC6mrdZNF42rVJpZX/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JJftBrJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4C1606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JJftBrJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285231F00936;
	Wed,  9 Dec 2026 17:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837021;
	bh=LY60tWeuDD8nBdl3dJJtNBSgvES62mSQxYKe5/znX9E=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JJftBrJdoyqg/Vq/GFLGrIcr8t2suppFRJuUPqEhA0Z9CJct7L6dOZsGBK/6KbIsV
	 qIp0z6ACpa38Uq6ITTWNIiwackHDOBA6NrJGDWQczjhJFzNn2Q/8LiG6DeBfdtejOO
	 7B/9s7hJRN9zTblqP59l/evmNnXm2yOa09+icqdk=
Date: Wed, 09 Dec 2026 09:23:40 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-13-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-13-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-inline-data-i_size-bound-check.patch removed from -mm tree
Message-Id: <20261209172341.285231F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the inline data i_size bound check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-inline-data-i_size-bound-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the inline data i_size bound check
Date: Mon, 09 Nov 2026 20:21:02 +0800

Fold the i_size against id_count test into a predicate, completing the
inline-data group.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-13-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-inline-data-i_size-bound-check
+++ a/fs/ocfs2/inode.c
@@ -187,6 +187,11 @@ static bool ocfs2_dinode_has_oversized_i
 		ocfs2_max_inline_data_with_xattr(sb, di);
 }
 
+static bool ocfs2_dinode_has_inline_size_over_count(struct ocfs2_dinode *di)
+{
+	return le64_to_cpu(di->i_size) > le16_to_cpu(di->id2.i_data.id_count);
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1769,7 +1774,7 @@ int ocfs2_validate_inode_block(struct su
 			goto bail;
 		}
 
-		if (le64_to_cpu(di->i_size) > le16_to_cpu(data->id_count)) {
+		if (ocfs2_dinode_has_inline_size_over_count(di)) {
 			rc = ocfs2_error(sb,
 					 "Invalid dinode #%llu: inline data i_size %llu exceeds id_count %u\n",
 					 (unsigned long long)bh->b_blocknr,
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

