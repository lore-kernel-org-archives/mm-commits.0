Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840846;
	b=0EXVXnKSZSfr5dKIkbdtrO4ExqlUXAtjwhn3IWMxpMWlHAY3QvA4xT6TwYhEDV2Wmh1s
	 CJVHfNgLkHzQBJaRPKrMQjbicoJMzCwU53r7sxlCt1K8ma7NO8I0Rpbg3603q9a5/VZLZ
	 YNcYDjTYSdCsFZIC5+106GMi5dc012XPvcIyLFEeTSHqcAOuSyCVif/XEVldEoUrCelF3
	 6lXa8e9JkejO2QIVoE2vpAL4LtEkLdq6sqfYVESjg/WdeGAmZ99P/+6QZvk/LywdAg1DV
	 C6C7KeoBQS4OqXagLU7XyXrAr3tfGEgZrRIifo7V69olrrd/qeqElk21CxF6R5IC4fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840846;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=IPgHooE51ESkQ146jJDJBEBFK+DbnApjsAogUQEwZEk=;
	b=yD3ejptc/+FKq+THC5iO2UXDNFk8LeWyJt5eq3V9OdF9FibRPzY3ohWtlS+cDqR1tgGz
	 hhYH1+nacQWlqClO5Om0lcmaMBqXT4qRA68l/5hQdrh9DFuYCtRQmD9yH/1wjsm4Cgtqm
	 guzackN9kFWiNiGfqU1p8zdC2Xcq4uoBDh61ellT6lLVaOfUM1rOBfZ8+2nKGZ3eVEKnH
	 CQGQLkmkzJIQNDtFBKQMKORSvqHfnAboeLc6qjplVnpK5Et+LmeZy0u1K/Y+2aTNa3MiR
	 Zqf/xe/DIxkpZxFo/gbjCHG9aWKSBlscI2sPIf4HgIjwI5NWJQZNcEEBYifGwS3p6QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fE5Ulfdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A7D606A336;
	Mon, 21 Dec 2026 08:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fE5Ulfdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26DFE1F000D9;
	Mon, 21 Dec 2026 08:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797840846;
	bh=IPgHooE51ESkQ146jJDJBEBFK+DbnApjsAogUQEwZEk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fE5Ulfdhb6/TFWljOxMim8tjhTAvv5HN0Ei4sFMcJie2QLGcmNCOJOonb+iZw0WJN
	 ll8U147XTQS/cOKoVK9NZGgXQ5ghmkfmgKOPAyFh8FxAwcIKtT5AG00scgrfm2F+9x
	 w733j6+zcOPY48FwlmqHI6UG5dcoIehgKqqqvyH4=
Date: Mon, 21 Dec 2026 00:14:05 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	jlbec@evilplan.org,heming.zhao@suse.com,cucdylandeng@gmail.com,
	joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
References: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
Subject: + ocfs2-reserve-extend-credits-in-ocfs2_add_refcount_flag.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261221081406.26DFE1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: reserve extend credits in ocfs2_add_refcount_flag()
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     ocfs2-reserve-extend-credits-in-ocfs2_add_refcount_flag.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-reserve-extend-credits-in-ocfs2_add_refcount_flag.patch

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
Subject: ocfs2: reserve extend credits in ocfs2_add_refcount_flag()
Date: Sat, 19 Dec 2026 21:39:50 +0800

ocfs2_add_refcount_flag() reserves metadata blocks for a data extent tree
split via ocfs2_extend_meta_needed(data_et->et_root_el), but starts the
transaction with only credits = 1 plus the refcount-tree credits from
ocfs2_calc_refcount_meta_credits().  It never adds
ocfs2_calc_extend_credits() for data_et itself.

ocfs2_mark_extent_refcounted() can split data_et and grow the tree
(ocfs2_grow_tree() -> ocfs2_shift_tree_depth() / ocfs2_add_branch()). 
When the extent list is full, dirtying the root, the edge blocks, the new
extent block and the suballocator bitmap consumes more credits than were
reserved, so jbd2_journal_dirty_metadata() hits
WARN_ON_ONCE(jbd2_handle_buffer_credits(handle) <= 0), returns -ENOSPC and
aborts the journal, forcing the filesystem read-only:

  WARNING: fs/jbd2/transaction.c:1598 at jbd2_journal_dirty_metadata
  ocfs2_journal_dirty (fs/ocfs2/journal.c:846)
  ocfs2_grow_tree (fs/ocfs2/alloc.c:1476)
  ocfs2_split_and_insert (fs/ocfs2/alloc.c:4990)
  ocfs2_split_extent (fs/ocfs2/alloc.c:5172)
  ocfs2_change_extent_flag (fs/ocfs2/alloc.c:5269)
  ocfs2_add_refcount_flag (fs/ocfs2/refcounttree.c:3753)
  ocfs2_reflink_remap_extent (fs/ocfs2/refcounttree.c:4613)
  ocfs2_remap_file_range (fs/ocfs2/file.c:2788)
  vfs_copy_file_range (fs/read_write.c:1581)

This is reachable on a clean refcount-enabled volume with no fault
injection: a file whose inode extent list is full, reflinked in a way that
splits an extent.

Initialize credits with ocfs2_calc_extend_credits(sb, data_et->et_root_el)
instead of 1.  That already accounts for the root_el / dinode update plus
the suballocator and extent-block updates, matching what
ocfs2_lock_refcount_allocators() does for ocfs2_add_refcounted_extent().

Link: https://patch.msgid.link/20261219133950.2368714-1-joseph.qi@linux.alibaba.com
Fixes: 110a045aca62 ("ocfs2: Add normal functions for reflink a normal file's extents.")
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Closes: https://lore.kernel.org/ocfs2-devel/20261219061426.3847801-1-cucdylandeng@gmail.com/
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/refcounttree.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/refcounttree.c~ocfs2-reserve-extend-credits-in-ocfs2_add_refcount_flag
+++ a/fs/ocfs2/refcounttree.c
@@ -3713,12 +3713,13 @@ int ocfs2_add_refcount_flag(struct inode
 {
 	int ret;
 	handle_t *handle;
-	int credits = 1, ref_blocks = 0;
+	int credits = 0, ref_blocks = 0;
 	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
 	struct ocfs2_alloc_context *meta_ac = NULL;
 
 	/* We need to be able to handle at least an extent tree split. */
 	ref_blocks = ocfs2_extend_meta_needed(data_et->et_root_el);
+	credits = ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el);
 
 	ret = ocfs2_calc_refcount_meta_credits(inode->i_sb,
 					       ref_ci, ref_root_bh,
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-reserve-extend-credits-in-ocfs2_add_refcount_flag.patch
ocfs2-uncache-and-release-quota-block-on-extension-error-path.patch

