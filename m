Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946212;
	b=ef9DVcEJaeNtGXeY/4I5c+LlYYFgWomybkCFnjV8wo66PORjvJz33BWQrYIaurR+dJEx
	 /rpjFCanzH01pdtv7ot75N9lefPZgYEigV8OMNFfo7QUAXGzsc0gKeofQrQApzhHCFVne
	 hJtCiyCAbzeLLk+UOldhXc1EqWM3BhZKNoOcZC3fggkUc+2mdSvsZHtcMefeUt7YRc/am
	 ranjJKwDk9eFvuahvyku4Sfjov8kB4vL348RRSqshG1msSl8nSs5GHcoeJd2Wl+qthCK9
	 tHbSGHV4eZeiJxiu0jPe0ccnNvLDc0cVECifItCf/8nzzYjJuMX3F/HYB0JcQM05DCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946212;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qVSaOFDhNtNpHL1WooNQZ1Vab/YRNWpn0OPhMkBX1gU=;
	b=uom2Fch7vdjfFELJOvvW9pbgjAOZLc7kf70xvIU4jqmzlZDG8bKS/yTWi1lLqZR/4O/0
	 KY8hQpG57Yi6wlMPG9WpuZ8msqWmc6H7B25DPqI2/3+dOI1vbaASSIzcUJrkLsCng99s4
	 i3M1Qx1oqj1xlo4m495lyqJD8Mmu6ulaYcDzIi++5Joz8ueRPKpfVwye30P6tQTzinMN7
	 n/pXrCN24h1x/CA8bqWjIfMPBdXQ/TRwjyvgJKyIyd4pXFarXYqkd0HunAdCQonlRhUvL
	 FOU9faH02JSF+kyjg3gUvf4prIcelAbKWVOyZPygXcse/jKQ7M5nocKOtR+0RfyuLPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=B2GEGOI6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBAB606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=B2GEGOI6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391841F00936;
	Thu, 10 Dec 2026 23:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946212;
	bh=qVSaOFDhNtNpHL1WooNQZ1Vab/YRNWpn0OPhMkBX1gU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=B2GEGOI6qkUsLcduNx6QxwBRz8otEUAnY90Suv34fKbGPs5CZhfJXN7arJb7FGKZ5
	 4ctnbct0HhyPwGir7anJnYkjiq5lY9O6tx8vlQa5bgRtH0hK58mWG0XwPXgdonYWUY
	 JwdeIfKx5NsvDSpZtqxi5/sawYOo81UVJwzSACho=
Date: Thu, 10 Dec 2026 15:43:31 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,zhiyuanzhang912@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261117145830.59864-1-zhiyuanzhang912@gmail.com>
References: <20261117145830.59864-1-zhiyuanzhang912@gmail.com>
Subject: [merged mm-nonmm-stable] ocfs2-fix-local_alloc_bh-leak-in-ocfs2_shutdown_local_alloc.patch removed from -mm tree
Message-Id: <20261210234332.391841F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: fix local_alloc_bh leak in ocfs2_shutdown_local_alloc()
has been removed from the -mm tree.  Its filename was
     ocfs2-fix-local_alloc_bh-leak-in-ocfs2_shutdown_local_alloc.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
Subject: ocfs2: fix local_alloc_bh leak in ocfs2_shutdown_local_alloc()
Date: Tue, 17 Nov 2026 14:58:30 +0000

ocfs2_shutdown_local_alloc() owns the buffer_head reference stored in
osb->local_alloc_bh, but only its success path drops it: after clearing
and journalling the local alloc inode it calls brelse() and clears the
pointer.  Every error exit after the local allocator has been enabled
returns with the reference still held:

  - failure to look up the local alloc or global bitmap system inode
  - ocfs2_inode_lock() failure on the global bitmap
  - ocfs2_start_trans() failure, e.g. on an aborted journal
  - kmemdup() of the local alloc dinode returning NULL
  - ocfs2_journal_access_di() failure

Nothing else releases it, so the buffer_head and its page stay pinned
after the unmount.

Drop the reference at the common out: label and clear the pointer there. 
The success path has already set osb->local_alloc_bh to NULL before it
reaches out:, so nothing is released twice.  The reservation path is not
affected: it takes its own reference with get_bh() and drops it in
ocfs2_free_ac_resource().  Also mark the local allocator unused when the
buffer is dropped, so that a NULL local_alloc_bh is never left behind with
the allocator still marked as in use.

Link: https://patch.msgid.link/20261117145830.59864-1-zhiyuanzhang912@gmail.com
Fixes: ccd979bdbce9 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/localalloc.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/fs/ocfs2/localalloc.c~ocfs2-fix-local_alloc_bh-leak-in-ocfs2_shutdown_local_alloc
+++ a/fs/ocfs2/localalloc.c
@@ -462,6 +462,17 @@ out_mutex:
 	iput(main_bm_inode);
 
 out:
+	/*
+	 * The success path has already dropped the reference and cleared
+	 * the pointer, so this is a no-op there.  Every error exit after
+	 * the local allocator was enabled used to leak local_alloc_bh.
+	 */
+	if (osb->local_alloc_bh) {
+		brelse(osb->local_alloc_bh);
+		osb->local_alloc_bh = NULL;
+		osb->local_alloc_state = OCFS2_LA_UNUSED;
+	}
+
 	iput(local_alloc_inode);
 
 	kfree(alloc_copy);
_

Patches currently in -mm which might be from zhiyuanzhang912@gmail.com are


