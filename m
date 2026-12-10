Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946196;
	b=Gf9umfTGKgC/hFnamPZXmjygLyrQ6kLVCbulAXszbNE6Qx/ns+JXX/kRvx+ojRqAYxW4
	 VglBVcrNg/ETAdljtbyccMojnrxWBs11Za6APnax+W8IYMfId4UhTir2No2RG8DBZzXAj
	 VoHvJ7sOTV3dKHmhBC3gfE/0by0T15TjrtSvpYSVlGG+WcUPbW9jH6F16K2IbFCKk/gaN
	 HN34xOZLcV1ZoD9qtHyFv8CBjeJ2Vhzp82g1Zm5Ich6K38RcJmgr2YU8zbgdEbpuNY5s6
	 2Zgc79BC85lBk74kDWEpfgS3OwqzKegBOk+udZG2OHW2P4W+QjvD2iTbrK5Kfsqo07Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946196;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ghjlt19t9ZD27wE9mFQ5zI4y5L8aR93Do3T3hXOGNyE=;
	b=BoJ0mgW1ZapfO24f7Kg0kPbRigP7DZIeCWJuF5W+XXDOF01Rfmn76DIqXSGffYGjfW5y
	 af5IeNOicVOGEKW3zSzLFebVoCenBO225dgjSgQOOFZ0we5tGqUg31YYTElyteqAb3p3R
	 3UsgNJkGrcaVrpWVcf7ADbKK3J+woKS14Kkt+6YlBIPTdV8mCOVJIHXqHmxZ6cqqdMDMR
	 0k7P/fQjnUWsPJRMtVMr16+2TUfEO3xDFlvWRwPuCM98LgFMZG7chemaz+Zrnvu2Kx6GU
	 VP4mpbqArBIPTMUcz4RAGIGjz1mujkNVdA1ROQyAZIhYVitVKvcVkgpdyPTi+LgejGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MKByEhxM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA9A606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MKByEhxM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21AD1F0092B;
	Thu, 10 Dec 2026 23:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946195;
	bh=Ghjlt19t9ZD27wE9mFQ5zI4y5L8aR93Do3T3hXOGNyE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MKByEhxMUGwXN0N50uB5+T3lfg0YYlq43bfvRxzA8uYRBodfOseJD+A0MehmP23rF
	 cfqpi9SXv4ljE8LRdAdJc+z7cycqsLrv01SIE4fuTK5V9vHrP4NHWW4bfLkDEWSash
	 TkYH+wgHUTP6AFWrrVBESgv7SQ7EHYNW7VI5ndT4=
Date: Thu, 10 Dec 2026 15:43:15 -0800
To: mm-commits@vger.kernel.org,
	syzbot+3f66416993279938e957@syzkaller.appspotmail.com,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	ngocthang2710.1999@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261115104656.210945-1-ngocthang2710.1999@gmail.com>
References: <20261115104656.210945-1-ngocthang2710.1999@gmail.com>
Subject: [merged mm-nonmm-stable] ocfs2-dont-reuse-single_depth_nesting-for-unpublished-inode-ip_alloc_sem.patch removed from -mm tree
Message-Id: <20261210234315.A21AD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: don't reuse SINGLE_DEPTH_NESTING for unpublished inode ip_alloc_sem
has been removed from the -mm tree.  Its filename was
     ocfs2-dont-reuse-single_depth_nesting-for-unpublished-inode-ip_alloc_sem.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Subject: ocfs2: don't reuse SINGLE_DEPTH_NESTING for unpublished inode ip_alloc_sem
Date: Sun, 15 Nov 2026 17:46:56 +0700

Commit c204bf5ac3ee ("ocfs2: fix deadlock in inline-data truncate
transactions") made ocfs2_xattr_set_handle() take ip_alloc_sem of a
not-yet-published inode inside the create transaction, under subclass
OCFS2_IP_ALLOC_SEM_UNPUBLISHED = 1, so lockdep records:

  sb_internal -> j_trans_barrier -> ip_alloc_sem/1

But subclass 1 is SINGLE_DEPTH_NESTING, which ocfs2_remap_file_range()
already uses for the destination inode, and the remap then starts a
transaction in ocfs2_duplicate_inline_data():

  ip_alloc_sem/1 -> sb_internal

Lockdep merges the two and reports a circular dependency.  It cannot
deadlock, since the unpublished inode is unreachable by anyone else, but
the warning hides real reports.

Give the unpublished subclass its own value past SINGLE_DEPTH_NESTING.

Link: https://patch.msgid.link/20261115104656.210945-1-ngocthang2710.1999@gmail.com
Fixes: c204bf5ac3ee ("ocfs2: fix deadlock in inline-data truncate transactions")
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+3f66416993279938e957@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=3f66416993279938e957
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/xattr.c~ocfs2-dont-reuse-single_depth_nesting-for-unpublished-inode-ip_alloc_sem
+++ a/fs/ocfs2/xattr.c
@@ -3867,10 +3867,11 @@ out:
  * ip_alloc_sem there adds a transaction -> ip_alloc_sem order that would
  * form a lockdep cycle with the ip_alloc_sem -> transaction order used
  * elsewhere, if not for this separate subclass.  The inode is unpublished
- * so the acquisition can never contend.
+ * so the acquisition can never contend.  It must not collide with the
+ * SINGLE_DEPTH_NESTING subclass ocfs2_remap_file_range() uses.
  */
 enum {
-	OCFS2_IP_ALLOC_SEM_UNPUBLISHED = 1,
+	OCFS2_IP_ALLOC_SEM_UNPUBLISHED = SINGLE_DEPTH_NESTING + 1,
 };
 
 /*
_

Patches currently in -mm which might be from ngocthang2710.1999@gmail.com are


