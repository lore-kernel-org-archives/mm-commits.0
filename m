Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837007;
	b=iF7GExVFOwOla1iw68SAvrzARUtH9T6HzFCwbOMFaN2SGXczpSk+9pFx82sA+lX35wUN
	 tdA0mV2s2UYupWKAr3YAuKcfWz0srV1IJP0yBOYuEnAMReqBidOZgqt0jhM/+WfVlqf20
	 3EqPG2DlaAF3jk4qavlGoWvlBzm60UljwmllMbvQegabS+A+vNT6u4wgg0kMAtBB811JF
	 Js8wHK5q2GNkGZT36t+KssQqcRvVvPRnJz2QP9bjtqN6VfpenNGLux26+flgY1M/8QOx4
	 rDEcX7Xbnge31XBclSXYOGuksF4O67UqIL7m5oPJ4DmTmnwveAsW90qRwhTyH5f5lcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837007;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4l6sIfbJ/tR3KpJTsVG/NtEyqbyw6w2Waf0RgT5w+3E=;
	b=NV1CIxL+AdA43rozX1nr2uZUFlKHjyk2Z6v4mPtpYe0WJCSdql2Vy0ToWd66Ivm+pjQ0
	 TFvsIJBMm3rSk4QeQKHsQalfzUjU0Pmq7m8/IJe3l7PCCVeN/OtEYSMmvjxcY8BAGgkae
	 WKH8gn10bVssq7VMEdMGDIlrLYV1QAazu7md/PKm+Yh0CxWlqWh5KNeh/84HvlM2N7rol
	 cfdEKIcUNHYZ4a5hhPp6QLq3affoZ6pPgZ4FjOrE/lEgVGrcJEE1v0H9GeEvOVXRk12QO
	 gzZx19ynEokcQEQl+G79m0/E8Y9GMuCAGZUUfJaA6AjPqSV/dFtTDxKMSWjSuQuegNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OievAvE3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766AE606A31D;
	Wed,  9 Dec 2026 17:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OievAvE3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BB81F0092B;
	Wed,  9 Dec 2026 17:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837007;
	bh=4l6sIfbJ/tR3KpJTsVG/NtEyqbyw6w2Waf0RgT5w+3E=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OievAvE3PMpYIkqvfUa+mM5zujZAjkbXau1qV2hbFsD7lXhT2qcjFHkUjhTpNiN63
	 xQdZn7rTCQcolfXZd4vunq1LL3QPs5npLJEx+DirQDUlDEraftTyWRGYdK9NTaqpE0
	 NkjF1nN1ZhFZywFJXePIIqymQQuzAvmcC/vRcd8A=
Date: Wed, 09 Dec 2026 09:23:26 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	jlbec@evilplan.org,heming.zhao@suse.com,joseph.qi@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-2-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-2-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-exempt-orphaned-dinodes-from-the-zero-nlink-check.patch removed from -mm tree
Message-Id: <20261209172327.07BB81F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: exempt orphaned dinodes from the zero nlink check
has been removed from the -mm tree.  Its filename was
     ocfs2-exempt-orphaned-dinodes-from-the-zero-nlink-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: exempt orphaned dinodes from the zero nlink check
Date: Mon, 09 Nov 2026 20:20:51 +0800

Patch series "ocfs2: split dinode validation into shared predicates", v3.

ocfs2_validate_inode_block() is a flat sequence of about twenty open-coded
dinode checks.  The filecheck variant duplicates eight of them but reports
differently: mlog() plus an OCFS2_FILECHECK_ERR_* code instead of
ocfs2_error(), which can force the filesystem read-only.  The duplicated
conditions had drifted apart, and filecheck silently skipped the rest.

Patch series summary

  01      Bug fix.  Exempt orphaned dinodes from the zero nlink check.
          An open-unlinked inode legitimately has nlink 0 on disk with
          OCFS2_VALID_FL still set, so the check rejects valid inodes.
          Orphan recovery then skips the resulting bad inode, so the
          orphan is never wiped and its space leaks.  Fixed at the root
          first, so the refactor stays behaviour preserving.

  02-21   Pure refactor, one check per commit.  Each condition becomes a
          static bool ocfs2_dinode_has_*() predicate, following the four
          helpers already in inode.c.  Return codes and log messages stay
          at the call sites, so no ocfs2_error() call site moves and the
          two reporting paths remain distinct.

  22      Bug fix.  filecheck fix reported SUCCESS on corruption it cannot
          repair.  Revalidate and return the residual code, snapshotting
          the block before validation so a failed repair rolls back to
          what was read from disk instead of leaving a dirty buffer or a
          stray ecc fixup behind.

  23-31   Wire the remaining predicates into filecheck.  All reuse
          OCFS2_FILECHECK_ERR_INVALIDINO, so no new error code and no
          change to the userspace-visible names in ocfs2_filecheck_errs[].

The inline xattr check is still not shared: ocfs2_validate_inode_xattr()
calls ocfs2_error() through its helpers in xattr.c, so reusing it needs a
reporting flag threaded into that file.  Left for a follow-up.

Testing

linux-next 20261105, in a QEMU guest running the series.  Block device
buffers are flushed and caches dropped before each remount and before
each on-disk comparison, otherwise a corruption test can read a stale
buffer and appear to pass.

  - Refactor is behaviour preserving: all 27 messages, all return codes
    and all ocfs2_error()/mlog() call sites in the normal validator are
    unchanged, each predicate body was compared against the condition it
    replaced, and filecheck's disassembly is instruction identical apart
    from __LINE__.  The normal validator's disassembly also shows block
    rescheduling, so equivalence there rests on the source comparison
    rather than an instruction by instruction proof.

  - No false positives on 4K blocks with inline-data, refcount, sparse,
    usrquota, grpquota, xattr and indexed-dirs, over seventeen inode types
    plus all system inodes during mount and I/O; and on 512-byte blocks
    over five types.  Forcing i_xattr_inline_size up on 512-byte blocks
    drove the inline maximum negative and gave "id_count 312 exceeds max
    -88", confirming the comparison stayed signed.

  - Seven corrupted dinodes on a nometaecc volume were each detected with
    the expected message, with no escalation and the filesystem still
    read-write.

  - With metaecc on: a repairable field alone gives SUCCESS and is really
    written to disk; an unrepairable field alone, and a repairable plus
    unrepairable pair, both give INVALIDINO with the on-disk block byte
    identical afterwards and repeated checks reporting a real filecheck
    code rather than FAILED.  An orphaned dinode with nlink 0 reports
    SUCCESS, while the same dinode without OCFS2_ORPHANED_FL still reports
    INVALIDINO, so the exemption did not disable the check.

  - The stray bit ocfs2_block_check_validate() leaves behind when its
    hamming fixup fails was tested with a python model of that fixup,
    validated by checking it predicts the exact bit and the exact restored
    block for 99 single bit corruptions.  With the flip aimed at an
    unchecked timestamp byte, fix gives SUCCESS and the on-disk block
    matches the predicted repair byte for byte, differing from the input
    image only in i_blkno and i_check.  With the flip aimed at
    i_suballoc_slot, fix gives SUCCESS and repairs the ecc.  A recoverable
    single bit gives SUCCESS, increments ecc_recoveries and writes nothing
    back, so the legitimate in-place fixup is kept rather than rolled
    back.

The ocfs2 testsuite and xfstests were not run.

Link to v1: https://lore.kernel.org/ocfs2-devel/20261105094926.3203416-1-joseph.qi@linux.alibaba.com/
Link to v2: https://lore.kernel.org/ocfs2-devel/20261106111458.1467464-1-joseph.qi@linux.alibaba.com/


This patch (of 31):

An open-unlinked inode legitimately has a zero link count on disk.
ocfs2_unlink() drops the last link and writes it out with
ocfs2_set_links_count(), ocfs2_orphan_add() then sets OCFS2_ORPHANED_FL,
and OCFS2_VALID_FL is only cleared much later by ocfs2_remove_inode().
The zero nlink check added by the commit below rejects such an inode as
-EFSCORRUPTED even though it is perfectly valid.

That commit describes its own change as a check for "(i_mode == 0,
i_nlink == 0, non-orphan)", but the code it added has no orphan exemption
and ORs the two conditions rather than ANDing them, so a zero link count
alone is enough to fail even when i_mode is valid.  Add the exemption the
changelog describes.

Orphan recovery hits this on every pass.  OCFS2_FI_FLAG_ORPHAN_RECOVERY
clears can_lock in ocfs2_read_locked_inode(), so the block is read with
ocfs2_read_blocks_sync() and then validated by the explicit
ocfs2_validate_inode_block() call in that branch.  The read helper having
no validate callback of its own does not mean the path skips validation.
ocfs2_orphan_filldir() then ignores the resulting ocfs2_iget() failure
("Skip bad inodes so that recovery can continue"), so the orphan is never
wiped: its space is leaked permanently and the "Corrupt state" message is
logged again on every mount.

The same applies to an orphaned dinode read through
ocfs2_read_inode_block(), for example from ocfs2_delete_inode() once the
buffer has been evicted.

Note that a zero i_mode is already rejected by the later
ocfs2_valid_inode_mode() check, since fs_umode_to_ftype(0) is FT_UNKNOWN,
so the nlink arm was not what protected against the zombie inode the
original commit was fixing.

DIO orphans need no exemption: ocfs2_add_inode_to_orphan() is the only
caller that passes dio=true to ocfs2_orphan_add(), and it never drops a
link, so those inodes keep a positive link count.

Link: https://lore.kernel.org/20261109122121.21473-1-joseph.qi@linux.alibaba.com
Link: https://patch.msgid.link/20261109122121.21473-2-joseph.qi@linux.alibaba.com
Fixes: 7efb45f9685f ("ocfs2: invalidate inode if i_mode is zero after block read")
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/inode.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/inode.c~ocfs2-exempt-orphaned-dinodes-from-the-zero-nlink-check
+++ a/fs/ocfs2/inode.c
@@ -1482,7 +1482,15 @@ int ocfs2_validate_inode_block(struct su
 		goto bail;
 	}
 
-	if ((!di->i_links_count && !di->i_links_count_hi) || !di->i_mode) {
+	/*
+	 * An open-unlinked inode legitimately has a zero link count on disk:
+	 * ocfs2_unlink() drops the last link and ocfs2_orphan_add() sets
+	 * OCFS2_ORPHANED_FL, while OCFS2_VALID_FL is only cleared later by
+	 * ocfs2_remove_inode().  DIO orphans keep their link count, so they
+	 * need no exemption here.
+	 */
+	if (!(le32_to_cpu(di->i_flags) & OCFS2_ORPHANED_FL) &&
+	    ((!di->i_links_count && !di->i_links_count_hi) || !di->i_mode)) {
 		mlog(ML_ERROR, "Invalid dinode #%llu: "
 			"Corrupt state (nlink = %u or mode = %u) detected!\n",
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

