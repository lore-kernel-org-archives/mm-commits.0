Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946285;
	b=DACjfiuILfSM+o0U3qiefMk4X4yQe9dCcLDuNG1uyH7Tq4U7CIdUvVai+43mI6ItmKar
	 XiBU+gSUg3KKHjSu6Q7F9CVE4f7Wt3/z51Y8YVpVK/aEckjahSbQgEESV7x7yUKHTbBlr
	 ikCSqq9RvgaYfZHK48/q3MpDlAzKv/ipQ++u611YfGXDmlLGWuxnx3FrRhCqp/5IvdpRB
	 Yu/p+klbDpXibslUmClCEVAaW3BR+G3edocrBYV3rxC9TAUDh8uHFCb3jDjNIdmT3vedd
	 3Fw+1ZIxVSIo1wu6bsPwIVC8T4mXDES6915cGFy9b7gXmf2X/ksJMrpZCeDDq+uSxaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946285;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=i0SaBu8HAyyFutHBurNPp/B5prCBLgrgVfXb+K2T6Ms=;
	b=A+nDXEKnuyDB42tD1C58aMWBMk6ftYWH9N2GpxXt94yNeRwyLYT0Z9mIIoFy0azQvyzl
	 IYAOKagsoWil92ydxHPGvnI5lybFC7MWJOROm6FRBOyOGZKmDpR2uIvKu9KNaETAmUpJA
	 cGZXdEHwPusCjLR0THa7OxxMX4w6IguXOywXuwbDSlcHTePkIKVvHz7evxlpaneDpkbaw
	 HALvvse0kV9Jyvs8M2WoKm+5lPNjd21oIdwtEHlgU5nIIs7Xmn56WNrqbeMpQoGo5ZNr4
	 7DbP3TBM7Nq4tDHSgEktgX4ii5Mo4be+UtKCLb6gW0WzGpgSy1oPVyseBXa+us+Nh3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HApN8YR9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A202606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HApN8YR9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623CF1F0092B;
	Thu, 10 Dec 2026 23:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946285;
	bh=i0SaBu8HAyyFutHBurNPp/B5prCBLgrgVfXb+K2T6Ms=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HApN8YR9NwWPmsCp4DYtVlkwqWkX+rHq6phIL2isEAkUqYcavrMyHwlipiTYZp/ZQ
	 HTplnYELdobNyeQM18PKIJdmxX4TRR9Ry0QwVz4mnqUNnryWR8u3fH3ZZNjjYTWI4H
	 1B77qF5G322loAV6jYujumWXnFl7+FLmllc0YWfQ=
Date: Thu, 10 Dec 2026 15:44:44 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,hch@lst.de,heming.zhao@suse.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205143959.704982-6-joseph.qi@linux.alibaba.com>
References: <20261205143959.704982-6-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-record-the-fsync-transaction-when-cow-makes-clusters-writable.patch removed from -mm tree
Message-Id: <20261210234445.623CF1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: record the fsync transaction when CoW makes clusters writable
has been removed from the -mm tree.  Its filename was
     ocfs2-record-the-fsync-transaction-when-cow-makes-clusters-writable.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Heming Zhao <heming.zhao@suse.com>
Subject: ocfs2: record the fsync transaction when CoW makes clusters writable
Date: Sat, 05 Dec 2026 22:39:54 +0800

ocfs2_make_clusters_writable() changes the extent tree to break a
refcount sharing, but it does not record the transaction in the inode's
datasync tid.  A subsequent O_DSYNC or fsync that relies on
i_datasync_tid can therefore consider the CoW already committed and skip
waiting for it.

Record it before committing, at out_commit, so the error exits after the
transaction started record it too: earlier loop iterations may already
have dirtied extent tree buffers that ocfs2_commit_trans() will write.

Link: https://patch.msgid.link/20261205143959.704982-6-joseph.qi@linux.alibaba.com
Fixes: 2931cdcb4919 ("ocfs2: improve fsync efficiency and fix deadlock between aio_write and sync_file")
Signed-off-by: Heming Zhao <heming.zhao@suse.com>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/refcounttree.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/fs/ocfs2/refcounttree.c~ocfs2-record-the-fsync-transaction-when-cow-makes-clusters-writable
+++ a/fs/ocfs2/refcounttree.c
@@ -3360,6 +3360,8 @@ static int ocfs2_make_clusters_writable(
 	}
 
 out_commit:
+	ocfs2_update_inode_fsync_trans(handle, context->inode,
+				       context->get_clusters == ocfs2_di_get_clusters);
 	ocfs2_commit_trans(osb, handle);
 
 out:
_

Patches currently in -mm which might be from heming.zhao@suse.com are


