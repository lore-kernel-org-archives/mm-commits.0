Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426295;
	b=1CWEYDetLpj7i597F+KjY4vObejNOhETJFKRYbu9hbt8piRzt4JjpKpCMYK/IJmOq+1I
	 HaZLMSxDm+8cdpKh9ebKbL2hMkZ9TCrySzE65uHMLmLv6U1hP8n5UztNJiGxeMb4eIOaD
	 B3QuSd/qzJFI/2PuQmRw3+4yo7yVEqSTrtn4aAwSkA7ZkZPJIKFYxiaYgbQJVQEPJl+OJ
	 dYtaKl+eD+nYetkQSX5NxFxFlKAXRovYDK7H/d+lW5inYi57K9g9AGSV0IQyFmeptHBjR
	 HE+dLRonu7VjgKZVw129kfc8pPjQfECSzrYvzC96/HV3Za9z4qrHBGNZqD69njbXq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426295;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tf9z+SwHUjvochOU1hsgzkDKN4jSfxpUwM0NukktIoo=;
	b=aBdxmPQpVjMwnK6RHxXvs9z/a1+1nO29xYOPzyrFB+YwwN4Nr8viByxCEeJaOXFhfS7t
	 8bkhcm9xoRfTh1QF1sUjwNtBccKubLQDfirCJZwDSJP5AQsnkfT7zVsvEjOZ2heAOgEHq
	 95qwGufx9Tz6n/+pH6Xj1HYHZXt6O/C1nHEuoj7r49YBvkhOOYT0tTdx7BkkDOAIQJA4g
	 mNNeZ8FgtT2LUGLhYUKfcS0OCF4UNptdFM9iT95fMW+/2BfcoCTQ30MooiAk87MvtNKCl
	 fjuQk1ir1BrqdgpaOzB7ZwhPrCrdSXjtHXpvUjl1p00Z85uiFRqKM2QDiGcoATSEoCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=erBXQXVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B531606A31F;
	Mon, 28 Dec 2026 02:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=erBXQXVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B7C31F000DA;
	Mon, 28 Dec 2026 02:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798426295;
	bh=tf9z+SwHUjvochOU1hsgzkDKN4jSfxpUwM0NukktIoo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=erBXQXVwk8kOeSx96AVsz78DPeuqc7gzRbzOHTBsiWB+M/ut6MeHoPNVY9+JVp+da
	 +npOLWxt5HvOZYcRpEwgG1qS5dOIg4h4iKAONGfTm9QWAKfOF4SLP1L+mYOhR2UP1P
	 fKGyUN86XIxJfZiNyfl53n0RML0qJ3Cqw+chow3k=
Date: Sun, 27 Dec 2026 18:51:34 -0800
To: mm-commits@vger.kernel.org,tytso@mit.edu,stable@vger.kernel.org,
	mark@fasheh.com,jlbec@evilplan.org,jack@suse.cz,huk23@m.fudan.edu.cn,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
References: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
Subject: + jbd2-fix-null-superblock-deref-and-lost-error-on-journal-load-failure.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261228025135.0B7C31F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: jbd2: fix NULL superblock deref and lost error on journal load failure
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     jbd2-fix-null-superblock-deref-and-lost-error-on-journal-load-failure.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/jbd2-fix-null-superblock-deref-and-lost-error-on-journal-load-failure.patch

This patch will later appear in the mm-nonmm-hotfixes-unstable branch at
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
Subject: jbd2: fix NULL superblock deref and lost error on journal load failure
Date: Sat, 19 Dec 2026 15:29:58 +0800

journal_fail_superblock() clears journal->j_sb_buffer when the journal
superblock cannot be validated or reset, so that jbd2_journal_destroy()
will not write back a bogus superblock.  Two problems remain on that path.

First, jbd2_journal_destroy() calls jbd2_journal_abort() when
jbd2_check_fs_dev_write_error() reports a writeback error, before it
checks j_sb_buffer.  jbd2_journal_abort() ->
jbd2_journal_update_sb_errno() dereferences j_sb_buffer unconditionally,
so a NULL j_sb_buffer crashes:

  BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno
  Write of size 8 at addr 0000000000000000
  jbd2_journal_update_sb_errno (fs/jbd2/journal.c:2056)
  jbd2_journal_abort (fs/jbd2/journal.c:2628)
  jbd2_journal_destroy (fs/jbd2/journal.c:2179)
  ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
  ocfs2_mount_volume (fs/ocfs2/super.c:1817)

This is reachable when mounting a corrupted ocfs2 image:
ocfs2_journal_init() marks the journal loaded, then jbd2_journal_load() ->
journal_reset() fails with "Journal too short" and NULLs j_sb_buffer; the
mount error path destroys the journal and aborts it on a recorded fs-dev
writeback error.  Gating that abort on the fs-dev errseq, rather than the
checkpoint IO error flag, is what lets it fire on mount failure.

Second, that writeback error is passed to jbd2_journal_abort() but not to
the return value, and the only other place setting err (-EIO) is inside
the if (journal->j_sb_buffer) block.  With j_sb_buffer NULL,
jbd2_journal_destroy() returns 0 even though it aborted the journal. 
ocfs2_journal_shutdown() then treats the destroy as successful and calls
ocfs2_journal_toggle_dirty(osb, 0, 0), clearing the dirty flag so the next
mount skips recovery that should have run.

Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is NULL
(there is no superblock buffer to update; this also covers the ext4
caller), and propagate the writeback error to jbd2_journal_destroy()'s
return value so the caller does not mark the journal clean after a failed
writeback.

Link: https://patch.msgid.link/20261219072958.1277992-1-joseph.qi@linux.alibaba.com
Fixes: 62ec1707cb07 ("jbd2: replace journal state flag by checking errseq")
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
Closes: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
Reviewed-by: Jan Kara <jack@suse.cz>
Tested-by: Kun Hu <huk23@m.fudan.edu.cn>
  Link: https://lore.kernel.org/4BA2885F-BB3A-4197-BBC0-BBCD51B4E279@m.fudan.edu.cn
Cc: Theodore Ts'o <tytso@mit.edu>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: <stable@vger.kernel.org>

 fs/jbd2/journal.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/fs/jbd2/journal.c~jbd2-fix-null-superblock-deref-and-lost-error-on-journal-load-failure
+++ a/fs/jbd2/journal.c
@@ -2053,6 +2053,10 @@ void jbd2_journal_update_sb_errno(journa
 	journal_superblock_t *sb = journal->j_superblock;
 	int errcode;
 
+	/* j_sb_buffer is NULL after journal_fail_superblock(); nothing to write */
+	if (!journal->j_sb_buffer)
+		return;
+
 	lock_buffer(journal->j_sb_buffer);
 	errcode = journal->j_errno;
 	if (errcode == -ESHUTDOWN)
@@ -2175,8 +2179,10 @@ int jbd2_journal_destroy(journal_t *jour
 	 */
 	if (!is_journal_aborted(journal)) {
 		int ret = jbd2_check_fs_dev_write_error(journal);
-		if (ret)
+		if (ret) {
 			jbd2_journal_abort(journal, ret);
+			err = ret;
+		}
 	}
 
 	if (journal->j_sb_buffer) {
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-reserve-extend-credits-in-ocfs2_add_refcount_flag.patch
jbd2-fix-null-superblock-deref-and-lost-error-on-journal-load-failure.patch
ocfs2-uncache-and-release-quota-block-on-extension-error-path.patch

