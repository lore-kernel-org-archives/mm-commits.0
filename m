Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837031;
	b=FYU7OcSlyjVJKcIq4nw89g5tBdlfpVx5Vin9xhS6xmmJUGqpJnpV26u4SnnQXbJ+tEml
	 7wPM3JmY5hGOoHPqX0dv5JqxBpKVsC6aBE9FHVg/a4e20rN3WFtw3emCmyuARD2hX3HdL
	 U15kzKEpteFfQ/KwKLJfISdzxo6V2KcD84UgnZyLJhHOQc8ZaHWQfYRM5to2yKgPRM1v4
	 rKFM92kO2me9OmNwmHuY08NgkXUNsNBH8SIobQtOgxMZcVv6u9Z23VH4iDmN68/2bNuHh
	 B9LJgs1344TWTTFqIDTW5UyCNachF/NREXsxDirIof7y4hcGdDaSrXaxQuwUgwOuDEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837031;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=GJGY/9WZ9Q6TYDEDHIzvKovM854xKmb0ymlzoerPSr0=;
	b=zBN54ZTTt8RIUEVFRZ+51UL7tiu7l7TWxax+R3gE4w7JUKo32N16Jd1K/TvJEnhN1N8p
	 oktFKLXuNR8UsMgVRSUAWe52jeVOTkoqOE3G9NtRry3wV0bEuSJfwlQY5sUcHr/Db4xIj
	 R/NmbJ6lnaSKvSa63TV0YQNkeEdKAYTFGLRvVhQc2ryG9B1kIWAMZmxjwpxhNmuJqXnIK
	 XAxC5ZoLewp5dTjBImH9qzUTZidWvKThFMIfJb+5ilB8O0MxvAM1t8AxxZY4JrBupOtP5
	 c6RQJeu+KuzJiVs5h8gvDntCE+7KR6/sSz+GSeJcRy2xuj4GPiUWw5hUkYgm3/mgIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="pptB/0aI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EF8606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pptB/0aI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905AD1F0092B;
	Wed,  9 Dec 2026 17:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837031;
	bh=GJGY/9WZ9Q6TYDEDHIzvKovM854xKmb0ymlzoerPSr0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=pptB/0aIqpJh+4YXeeR5tbiciJedXiqBWS0YxA+R41L5F7EOcKHrtHJ1g+8bzoWZI
	 lYBo7mgUNPNDeJU69v6y9VhYyK1dufd80Ktn9YH2eWq4yRNJB4hDeXqp1mkQD0/3rl
	 f1VIIiZ9rKUnc443EIUBPQtBq5Qc/z40maYisVNk=
Date: Wed, 09 Dec 2026 09:23:51 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-21-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-21-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-oversized-extent-list-count-check.patch removed from -mm tree
Message-Id: <20261209172351.905AD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the oversized extent list count check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-oversized-extent-list-count-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the oversized extent list count check
Date: Mon, 09 Nov 2026 20:21:10 +0800

Fold the l_count against ocfs2_extent_recs_per_inode() test into a
predicate.

Move the rationale for using the no-xattr maximum into the predicate,
next to the bound it explains, rather than leaving it at the call site
where the bound is no longer computed.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-21-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-oversized-extent-list-count-check
+++ a/fs/ocfs2/inode.c
@@ -265,6 +265,19 @@ static bool ocfs2_dinode_has_zero_extent
 	return le16_to_cpu(di->id2.i_list.l_count) == 0;
 }
 
+static bool ocfs2_dinode_has_oversized_extent_count(struct super_block *sb,
+						    struct ocfs2_dinode *di)
+{
+	/*
+	 * The exact capacity depends on i_xattr_inline_size, another
+	 * unvalidated on-disk field. Inline xattrs only shrink the list, so
+	 * the no-xattr maximum is a safe upper bound that a valid l_count
+	 * never exceeds.
+	 */
+	return le16_to_cpu(di->id2.i_list.l_count) >
+		ocfs2_extent_recs_per_inode(sb);
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1919,13 +1932,7 @@ int ocfs2_validate_inode_block(struct su
 					 (unsigned long long)bh->b_blocknr);
 			goto bail;
 		}
-		/*
-		 * The exact capacity depends on i_xattr_inline_size, another
-		 * unvalidated on-disk field. Inline xattrs only shrink the
-		 * list, so the no-xattr maximum is a safe upper bound that a
-		 * valid l_count never exceeds.
-		 */
-		if (count > ocfs2_extent_recs_per_inode(sb)) {
+		if (ocfs2_dinode_has_oversized_extent_count(sb, di)) {
 			rc = ocfs2_error(sb,
 					 "Invalid dinode %llu: extent list l_count %u exceeds max %u\n",
 					 (unsigned long long)bh->b_blocknr, count,
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

