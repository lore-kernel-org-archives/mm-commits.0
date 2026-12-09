Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837022;
	b=ygsh3olmVpEG6rJkAdTqDtdl330+8xw8HJ8Cd8Oq3RsG9cllkQxsXv+gQEgsJLd5H8AK
	 YpgiZGg36TaucPSPgZRxdPeDcZ5+p6TLHq3+XH/lu5yXz3jtfxkTblsEfLtCXIQqHTKaO
	 Dyv5yCQWMzTzOu9LG+o6wKZBE6LBX94ProfgROFq2UolCVAB6PpYYRV/oAvMuvlReN/uj
	 lhgWJYv9GvYxQnKYFmnHBwXd8xiqyxgT5Ek7xWBA/aDtfhhGxn29T9n8o9/Ocib1yiqqD
	 XwFJzqk4AiPgleYjsA7xq0Pg8YkxMSCAxUI4D0hxsFDM8lCNhyq6A2O46aI0/A1PnfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837022;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=e6kUuTBm78ZdxH7TIJPdmqsB3wtjoJSyp8ySjG1DSHc=;
	b=dpHK6C6tYvY9l/hyovikfSa5CiuPFFNNJufgMTfA8WnQVLHStNruGd73uFrXWKxI0gFx
	 DFcjShqKt66x7A4WIgNdyqIpYJ/TdWtHK7YweFTgphlKe4AYVlP55+A13jnEqkCYxZfVo
	 nwwPnsMWuZZUUHTkukr1vwHZvozK9m/5s6W4Bc3dYTwnlsz+q8sjihId9MWoEISLSvv9e
	 YYQ+NYMi07O594Hdx+4So/DCfbmOiqvp8C5GresIj13ngRzDEHAtGnrMsAXFKvBGww+bl
	 dGEptFNE9cDp0+FC8bDobp5jnojgCyD9AvPwqSEKBYjcwLiK8xjuCxiR78GbFg/YMZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IjmRFQMk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ABD606A336
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IjmRFQMk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EA81F0092B;
	Wed,  9 Dec 2026 17:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837022;
	bh=e6kUuTBm78ZdxH7TIJPdmqsB3wtjoJSyp8ySjG1DSHc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=IjmRFQMklG+lyBA/+ebfCDYWQobz7nn0m+D+xVFsu9sh5J0rMopAZUYBsvExuc7nK
	 R8l9MlwtCywXEi09ThMwWQoMVHoo4qfyuqFF1OHiCjou4IcsfYCY0+o35Q9BohVexf
	 9NV3P5XhVjpU0KBC2tO98TfzXZwGEz04F3In2aa8=
Date: Wed, 09 Dec 2026 09:23:42 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-14-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-14-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-fast-symlink-dinode-guard-and-size-check.patch removed from -mm tree
Message-Id: <20261209172342.69EA81F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the fast symlink dinode guard and size check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-fast-symlink-dinode-guard-and-size-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the fast symlink dinode guard and size check
Date: Mon, 09 Nov 2026 20:21:03 +0800

Introduce ocfs2_dinode_is_fast_symlink() for the S_ISLNK with no
allocated clusters test that selects the id2.i_symlink union arm, and
ocfs2_dinode_has_oversized_fast_symlink() for the i_size bound.

The guard is deliberately not shared with the similar test inside
ocfs2_dinode_has_extents(), which additionally requires a non-zero
i_size.  A zero-length, zero-cluster symlink currently falls through to
the extent list checks, and reusing one predicate for both would change
that.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-14-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-fast-symlink-dinode-guard-and-size-check
+++ a/fs/ocfs2/inode.c
@@ -192,6 +192,21 @@ static bool ocfs2_dinode_has_inline_size
 	return le64_to_cpu(di->i_size) > le16_to_cpu(di->id2.i_data.id_count);
 }
 
+/*
+ * Unlike the similar test in ocfs2_dinode_has_extents(), this does not require
+ * a non-zero i_size: a zero-length fast symlink is still validated here.
+ */
+static bool ocfs2_dinode_is_fast_symlink(struct ocfs2_dinode *di)
+{
+	return S_ISLNK(le16_to_cpu(di->i_mode)) && !le32_to_cpu(di->i_clusters);
+}
+
+static bool ocfs2_dinode_has_oversized_fast_symlink(struct super_block *sb,
+						    struct ocfs2_dinode *di)
+{
+	return le64_to_cpu(di->i_size) >= ocfs2_fast_symlink_chars(sb);
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1784,12 +1799,11 @@ int ocfs2_validate_inode_block(struct su
 		}
 	}
 
-	if (S_ISLNK(le16_to_cpu(di->i_mode)) &&
-	    !le32_to_cpu(di->i_clusters)) {
+	if (ocfs2_dinode_is_fast_symlink(di)) {
 		int max_inline = ocfs2_fast_symlink_chars(sb);
 		u64 i_size = le64_to_cpu(di->i_size);
 
-		if (i_size >= max_inline) {
+		if (ocfs2_dinode_has_oversized_fast_symlink(sb, di)) {
 			rc = ocfs2_error(sb,
 					 "Invalid dinode #%llu: fast symlink i_size %llu exceeds max %d\n",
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

