Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648538;
	b=unB5mkVHDk0ubX6qsxuOJKWj/6pAR5ZeQ27HH81aPu6u3zlepsi4zJviiLfkE0yvYVbf
	 4WMYXxBjaIpreWHav3jmX2qoMonjpRwZ2j0/nGCOZh17/nWPQhQOkz/hmOpyq8PpKHBSa
	 DHIp1C3fNO8gM3NQljO02Uyon102/7xxpDhvpqSA4YftKceCKEc0x1XFra4hOIx9BKGce
	 fFcZw1P5CF/T13336M6aQJD7lKSUoKxoEb7VDzDC1S6/+XFZMUa01Re6ta2xDBCHten9V
	 PK+d4hrU7XZEj8c6KGEiz2gQmy55YMmjhDJgTNh3RlwZUGmwXGWLrQUfmxbMwTdTowg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648538;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=c8Gvi0MLqCf7DyqXh0qd90eVAsk17fofzhBudCpyEhw=;
	b=LGwSzWRj9em9IkLKyu2j8b3G0/1Gy5jSU4olLO7xXzZr74qKyw2gwcK41F12F3LNWo+w
	 V1fL+rGA5wZfysb0tDEbTANLGYn5iujgeGFx8q7rSYWdsWV6tfN9Hj3gjvBWP2yKOnWMT
	 TcGnjtTqkpLNYgzpS8Te1WERwFSX/QnbtNH9WDkSKlRTyHSai8bviKgF+W+PQqK4Q0vSq
	 rcsLXA8hJ3PFV0dFOiNE+UvK/IjOVFQWrAqMNdl/NhwDGvAG3LVCrqliNH2LFRYV8IBNw
	 VPSBwoXk9ELZG71jyQoJa6CwljdALzkDhTrXU8k7oVvrom1jK9hdQ0a3Lw0CGi3j0MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JrpXuGK6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BE2606A32D;
	Sat, 19 Dec 2026 02:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JrpXuGK6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E651F000D9;
	Sat, 19 Dec 2026 02:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797648537;
	bh=c8Gvi0MLqCf7DyqXh0qd90eVAsk17fofzhBudCpyEhw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JrpXuGK6It/YRu6aH597nnGCFB2zGxVcyItrOEwe2WOqH1kcHaavrrWSlXCUlOqHi
	 CzDzA9nnUCG2mQqODKnxfQ3ruoBfM6F3Vg+Y1sJwWIvu9FrFXi5+xZTV/3IB4BtJj7
	 kxyyNVeZ0dKtYr7wj41VrbcTZ3AJPW/7AZ9IEspQ=
Date: Fri, 18 Dec 2026 18:48:57 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	jlbec@evilplan.org,heming.zhao@suse.com,cucdylandeng@gmail.com,
	joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261219024024.495494-1-joseph.qi@linux.alibaba.com>
References: <20261219024024.495494-1-joseph.qi@linux.alibaba.com>
Subject: + ocfs2-uncache-and-release-quota-block-on-extension-error-path.patch added to mm-nonmm-unstable branch
Message-Id: <20261219024857.C9E651F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: uncache and release quota block on extension error path
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-uncache-and-release-quota-block-on-extension-error-path.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-uncache-and-release-quota-block-on-extension-error-path.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: uncache and release quota block on extension error path
Date: Sat, 19 Dec 2026 10:40:24 +0800

ocfs2_extend_local_quota_file() marks the newly mapped quota block
uptodate in the inode metadata cache before it starts the journal
transaction.  When ocfs2_start_trans() or a later step fails, the error
path returns without uncaching the block and without advancing
oinfo->dqi_blocks.  The i_size growth has already been committed in its
own transaction, so the next quota allocation maps the same logical
block to the same physical block, and ocfs2_set_new_buffer_uptodate()
hits

  kernel BUG at fs/ocfs2/uptodate.c:509!
  BUG_ON(ocfs2_buffer_cached(ci, bh))

This is the same bug class that commit 737f34137844 ("ocfs2: uncache
inode which has failed entering the group") fixed in ocfs2_group_add();
the local quota paths never got the same treatment.  It triggers on a
clean mkfs.ocfs2 image with no on-disk corruption, so the mount-time
count validation in commit b10ef5d2c208 ("ocfs2: validate chunk and
block counts of the local quota file") does not cover it.

ocfs2_local_quota_add_chunk() has the same stale-cache problem: its
error path releases bh/dbh but never uncaches them, so a failure after
ocfs2_set_new_buffer_uptodate() but before dqi_blocks is advanced leaves
the blocks cached for the next attempt.

Uncache the block(s) on the error paths of both functions, mirroring
737f34137844.  In ocfs2_extend_local_quota_file() also start the
transaction before caching the block, initialize bh to NULL and brelse
it on the success path (it was leaked on every call).  In
ocfs2_local_quota_add_chunk() brelse dbh on success as well; only bh is
retained as the chunk header.

Link: https://patch.msgid.link/20261219024024.495494-1-joseph.qi@linux.alibaba.com
Fixes: 0e7f387bf386 ("ocfs2: Initialize blocks allocated to local quota file")
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Closes: https://lore.kernel.org/ocfs2-devel/20261218074937.3364500-1-cucdylandeng@gmail.com/
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/quota_local.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/quota_local.c~ocfs2-uncache-and-release-quota-block-on-extension-error-path
+++ a/fs/ocfs2/quota_local.c
@@ -1112,10 +1112,15 @@ static struct ocfs2_quota_chunk *ocfs2_l
 	list_add_tail(&chunk->qc_chunk, &oinfo->dqi_chunk);
 	chunk->qc_headerbh = bh;
 	*offset = 0;
+	brelse(dbh);
 	return chunk;
 out_trans:
 	ocfs2_commit_trans(OCFS2_SB(sb), handle);
 out:
+	if (bh)
+		ocfs2_remove_from_cache(INODE_CACHE(lqinode), bh);
+	if (dbh)
+		ocfs2_remove_from_cache(INODE_CACHE(lqinode), dbh);
 	brelse(bh);
 	brelse(dbh);
 	kmem_cache_free(ocfs2_qf_chunk_cachep, chunk);
@@ -1135,7 +1140,7 @@ static struct ocfs2_quota_chunk *ocfs2_e
 	struct ocfs2_local_disk_chunk *dchunk;
 	int epb = ol_quota_entries_per_block(sb);
 	unsigned int chunk_blocks;
-	struct buffer_head *bh;
+	struct buffer_head *bh = NULL;
 	u64 p_blkno;
 	int status;
 	handle_t *handle;
@@ -1178,7 +1183,6 @@ static struct ocfs2_quota_chunk *ocfs2_e
 		mlog_errno(status);
 		goto out;
 	}
-	ocfs2_set_new_buffer_uptodate(INODE_CACHE(lqinode), bh);
 
 	/* Local quota info, chunk header and the new block we initialize */
 	handle = ocfs2_start_trans(OCFS2_SB(sb),
@@ -1189,6 +1193,8 @@ static struct ocfs2_quota_chunk *ocfs2_e
 		mlog_errno(status);
 		goto out;
 	}
+	ocfs2_set_new_buffer_uptodate(INODE_CACHE(lqinode), bh);
+
 	/* Zero created block */
 	status = ocfs2_journal_access_dq(handle, INODE_CACHE(lqinode), bh,
 				 OCFS2_JOURNAL_ACCESS_CREATE);
@@ -1230,10 +1236,15 @@ static struct ocfs2_quota_chunk *ocfs2_e
 		goto out;
 	}
 	*offset = chunk_blocks * epb;
+	brelse(bh);
 	return chunk;
 out_trans:
 	ocfs2_commit_trans(OCFS2_SB(sb), handle);
 out:
+	if (bh) {
+		ocfs2_remove_from_cache(INODE_CACHE(lqinode), bh);
+		brelse(bh);
+	}
 	return ERR_PTR(status);
 }
 
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-uncache-and-release-quota-block-on-extension-error-path.patch

