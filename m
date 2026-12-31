Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686780;
	b=Fzp/R6nQlaEd/JUVaY28QnfmdgsXscp8rSM0Xs/C4+IOgbjG1yY4M226OP39ZKXgrhOh
	 5BmLzxXSl5ri5plAu+WyHaOFhsCMI2xdbbffGCglLuOzd44fEPBAvDbcn2UiBkEyDk4ee
	 HFGQ17UmDRNlBkdUJETqLzqNCESM7lcyWs4uHY2H4QavjLQPERNJ31kOBUJbgKlXi4SsJ
	 3Uv2M+NZiBuxivQptivEN9jrOmXmTWnLtc+cwcWEgHMPf71ti9t8yhZevMWcHYHuwk3Oq
	 NmTP0uXzz2o6ZeR1uMMlx7vxhjz77RGR/ocDimQPqE/5vSSEk4Be7zEHy6TbJ6BfhhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686780;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=jaH5GujxvrZnhH2RJcibTSoRe8zWYN6Li5jJR4/G8n0=;
	b=uMJ0Nrcv7P3KGI+O6CW3+ThvzAajsZmWDTPKGFh0DlIpO5F/tw5H0ar7hBQuYWLGd+ql
	 N6AoFVLR6lmFaTAsowTQncPR8PljwSnIpoxrlFTm6xBEQz0n8PftwyvGmOmHTLi1dxgQY
	 U+mzcyC6B6L8Fv7TVjVYTz84XUVQRsvPPC1CeUKtkQlBKEUT2C8nKUapyLVXoKyqiFDj+
	 jxwy0g96SlIT8NBZKTI8rIM4oMCGpvCO4pjwWIlflC/90nHa3u7oxeBuaZIOdoLZ778Qw
	 6ByfeSFpt3xXEJdy5Wppem7pqsea+uiTd+M8bi33+8reoFlZ9oShxH71OlDD4TPesZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xBHmqHiJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9535F606A31F;
	Thu, 31 Dec 2026 03:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xBHmqHiJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0209B1F000DA;
	Thu, 31 Dec 2026 03:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798686780;
	bh=jaH5GujxvrZnhH2RJcibTSoRe8zWYN6Li5jJR4/G8n0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xBHmqHiJBfFe2m1KoGEMRImKiwEVol8EvP9PUELQ2nZzEjWMmrrzPfQmkqqeLsm7r
	 kDyjnDjm3BPx/oQnYk1XaadSw32aHM4BY9GoPd4pDH9JKcHA+RBA3KiLy69xrgVvRI
	 L97xWBMiizt1DD7tUn5mcRD4qTWz/HsBao1QBR6A=
Date: Wed, 30 Dec 2026 19:12:59 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	jlbec@evilplan.org,heming.zhao@suse.com,cucdylandeng@gmail.com,
	joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261231030116.1879066-1-joseph.qi@linux.alibaba.com>
References: <20261231030116.1879066-1-joseph.qi@linux.alibaba.com>
Subject: + ocfs2-dont-retry-an-indexed-xattr-set-after-value-growth-failed.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261231031300.0209B1F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: don't retry an indexed xattr set after value growth failed
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     ocfs2-dont-retry-an-indexed-xattr-set-after-value-growth-failed.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-dont-retry-an-indexed-xattr-set-after-value-growth-failed.patch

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
Subject: ocfs2: don't retry an indexed xattr set after value growth failed
Date: Thu, 31 Dec 2026 11:01:16 +0800

ocfs2_xa_prepare_entry() sets ctxt->set_abort when it cannot grow an
external xattr value, so that the caller does not try the set again with
an allocation context that has already been partly consumed. 
ocfs2_xattr_block_set() and __ocfs2_xattr_set_handle() honour the flag,
but the two indexed helpers only test for -ENOSPC and retry anyway.

The first attempt can legitimately claim some clusters and then fail. 
ocfs2_reserve_suballoc_bits() validates the reservation against the
allocator's i_total - i_used, while each candidate bit is also filtered
through ocfs2_test_bg_bit_allocatable(), which rejects bits still present
in jbd2's b_committed_data.  With min_bits of 1 a short claim is allowed,
so on a nearly full filesystem the value growth claims part of what it
asked for and then returns -ENOSPC.  ac_bits_given is never rolled back,
and ocfs2_xa_cleanup_value_truncate() deliberately leaves the claimed
clusters alone.

ocfs2_xattr_set_entry_bucket() then defragments the bucket and calls
ocfs2_xa_set() again, and ocfs2_xattr_set_entry_index_block() adds a
bucket and calls the bucket helper again.  Because
ocfs2_add_clusters_in_btree() passes the requested length straight to
__ocfs2_claim_clusters() without clamping it to the reservation remainder,
the retry asks for the full length again and trips

  kernel BUG at fs/ocfs2/suballoc.c:2084!
  BUG_ON(bits_wanted > (ac->ac_bits_wanted - ac->ac_bits_given))
  ocfs2_claim_suballoc_bits
  __ocfs2_claim_clusters
  ocfs2_add_clusters_in_btree
  ocfs2_xattr_value_truncate
  ocfs2_xa_value_truncate
  ocfs2_xa_set
  ocfs2_xattr_set_entry_bucket
  ocfs2_xattr_set_entry_index_block
  ocfs2_xattr_block_set
  __ocfs2_xattr_set_handle
  ocfs2_xattr_set

With a 16 KiB value on a 4096 byte block and cluster size the reservation
is six clusters; three get claimed, and the retry asks for four against a
remainder of three.

Honour set_abort in both gates.  Both are needed: with only the bucket
gate fixed, the index helper still adds a bucket, which spends another
cluster, and its retry re-enters the bucket helper whose first
ocfs2_xa_set() asks for the full length again.  With only the index gate
fixed, the panic above still happens inside the first bucket call, before
that gate is reached.

Bailing out early is safe.  ocfs2_xa_cleanup_value_truncate() has already
restored the value, no new bucket or cluster has been allocated, and
-ENOSPC propagates to ocfs2_xattr_set(), which commits the transaction and
frees both allocation contexts.

Link: https://patch.msgid.link/20261231030116.1879066-1-joseph.qi@linux.alibaba.com
Fixes: 5f5261acb059 ("ocfs2: Don't retry xattr set in case value extension fails.")
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Closes: https://lore.kernel.org/ocfs2-devel/20261230155512.2852332-1-cucdylandeng@gmail.com/
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/xattr.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/xattr.c~ocfs2-dont-retry-an-indexed-xattr-set-after-value-growth-failed
+++ a/fs/ocfs2/xattr.c
@@ -6162,7 +6162,7 @@ static int ocfs2_xattr_set_entry_bucket(
 		xs->here = loc.xl_entry;
 		goto out;
 	}
-	if (ret != -ENOSPC) {
+	if ((ret != -ENOSPC) || ctxt->set_abort) {
 		mlog_errno(ret);
 		goto out;
 	}
@@ -6240,7 +6240,7 @@ static int ocfs2_xattr_set_entry_index_b
 	ret = ocfs2_xattr_set_entry_bucket(inode, xi, xs, ctxt);
 	if (!ret)
 		goto out;
-	if (ret != -ENOSPC) {
+	if ((ret != -ENOSPC) || ctxt->set_abort) {
 		mlog_errno(ret);
 		goto out;
 	}
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-reserve-extend-credits-in-ocfs2_add_refcount_flag.patch
jbd2-fix-null-superblock-deref-and-lost-error-on-journal-load-failure.patch
ocfs2-fix-inline-xattr-space-accounting-for-fast-symlinks.patch
ocfs2-dont-retry-an-indexed-xattr-set-after-value-growth-failed.patch
ocfs2-uncache-and-release-quota-block-on-extension-error-path.patch

