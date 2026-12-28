Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426539;
	b=LMYvVvziha7fpo+3SwoZv8+L3UN3KwPMmlvpNhMW8ev689OlwNaCqGzOc9EWyPFj5CAc
	 bifouoX73agKxH8F2Nt7vDJYm3/2KsM+MB5Zf20qTSjcfgualzUAMh+pI7DWcR5CmFNyU
	 SA/gsWx7b4A8hXygkclWGYBjaDU4FDfskJuVUCOVQrMKmqhCz4jAoCxFWLs0bDri2Svlo
	 ePMin2G3MRkgk9t7dZLMZibokdiNJRyyVdKx/6FgCuspY8XkJHOsthgLcEw3v3ExPm4G7
	 ex1F7juwm7umGOqlaGHoNT2K7ZvWpCMQq4BQB7Rd31U/+SX7sxie5MW6/mDBO9f061A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426539;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=N5J6guQY2NlgDOmuIGeja1FBwKC6F0dQ0z2ZHejtemk=;
	b=LWMS6aApALjCn5Zgr4UX+QkJdu5VylTmhjS3qcZOwKJZ1RsomRrejqMhHbPINRvXh0Q0
	 +WSVeKkfIQ5QaF7SWDw4Y9PZ22eUiu2JGsUnpisErFcKDClb4/RCm6uOrWnwQI1PFBATb
	 Rt1zOUDsxSqqW09xzBmxCfm/1MGZlCaXYvNA3vQp56pCQhKUqCNEfZLIaZuZPnmdWFskE
	 r67GobnIYhLM15ZnyCoGnELeixJ3NcQYnpMXOazJCqOvDsM+1UQl92B5TvnovaSvRxvu9
	 8yvVfOd6wWaVl25HprDC4lK/AYUN8+Wjgb8SOmKbCvXcwY9VzOPlflA1XOLeDPle9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=N6OZfrH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8780606A682;
	Mon, 28 Dec 2026 02:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=N6OZfrH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259371F000DA;
	Mon, 28 Dec 2026 02:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798426539;
	bh=N5J6guQY2NlgDOmuIGeja1FBwKC6F0dQ0z2ZHejtemk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=N6OZfrH1ffIaKeYV1AQpXXw8GN56jqB31mrOe3yMVt8khsqNb60vEHzeEL7r9hkE5
	 hTc2dTvXuSxN/08bcB6fOjdiEIjKeFRPYRraL4kAQt4um2ZKVUvixw+UVwYzOAgpMR
	 Z4jSErJjEGGohdQFdCI66ap1Z0MeVW/TgUCm3J5E=
Date: Sun, 27 Dec 2026 18:55:38 -0800
To: mm-commits@vger.kernel.org,tytso@mit.edu,stable@vger.kernel.org,
	mark@fasheh.com,jlbec@evilplan.org,jack@suse.cz,huk23@m.fudan.edu.cn,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
References: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
Subject: + jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261228025539.259371F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: jbd2: guard j_sb_buffer in jbd2_journal_update_sb_errno()
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch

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
Subject: jbd2: guard j_sb_buffer in jbd2_journal_update_sb_errno()
Date: Sat, 19 Dec 2026 10:42:56 +0800

journal_fail_superblock() clears journal->j_sb_buffer when the journal
superblock cannot be validated or reset, so that jbd2_journal_destroy()
will not write back a bogus superblock.  jbd2_journal_destroy() guards
j_sb_buffer before writing the superblock, but it first calls
jbd2_journal_abort() when jbd2_check_fs_dev_write_error() reports a
writeback error, and jbd2_journal_abort() ->
jbd2_journal_update_sb_errno() dereferences j_sb_buffer unconditionally:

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
mount error path destroys the journal and, if a fs-dev writeback error is
recorded, aborts it and dereferences the NULL j_sb_buffer.

Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is NULL;
there is no superblock buffer to update in that case.  This also covers
the ext4 caller.

Link: https://patch.msgid.link/20261219024256.504843-1-joseph.qi@linux.alibaba.com
Fixes: 62ec1707cb07 ("jbd2: replace journal state flag by checking errseq")
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
Closes: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: <stable@vger.kernel.org>

 fs/jbd2/journal.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/fs/jbd2/journal.c~jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno
+++ a/fs/jbd2/journal.c
@@ -2057,6 +2057,10 @@ void jbd2_journal_update_sb_errno(journa
 	if (!journal->j_sb_buffer)
 		return;
 
+	/* j_sb_buffer is NULL after journal_fail_superblock(); nothing to write */
+	if (!journal->j_sb_buffer)
+		return;
+
 	lock_buffer(journal->j_sb_buffer);
 	errcode = journal->j_errno;
 	if (errcode == -ESHUTDOWN)
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-reserve-extend-credits-in-ocfs2_add_refcount_flag.patch
jbd2-fix-null-superblock-deref-and-lost-error-on-journal-load-failure.patch
jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch
ocfs2-uncache-and-release-quota-block-on-extension-error-path.patch

