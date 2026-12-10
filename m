Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884662;
	b=30C8oh392AxvLaley41BvTL0DnSyMuCIb9eOA+w2aFWu322WGAyn2a+scawnPpH3WATR
	 CKL0NutdpdDWdijueQ6HkFqDgtEPpMgqkRNZ6Tzov5GBRWDDyYD5fT4NFOZaI+No7NuAp
	 ApXKBAWNN0WKFJxwT8Jo1a7ckY//wAOn2f0v5z/DMw/aa/NY9mMONg82KJk/PmnNGV7+b
	 cPwzei9vVsNr2jm4rxix2T9T/MME05UdLOnCkAhTZp7sAV+XyIeuRg2wC2hM0MuSiyVY+
	 mTRsMtDhj1q3BjP0virMqRp6s94VX1uFiz55evL2b7prdGoJtNwl8Fl6v4Qp5gfbiHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884662;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=G2pJMuWADv7cPOf3Xo4gAwtOulg1EX9gz1/cMwnN3KA=;
	b=32nvjPUr+5Y0mJ/RaVUOoFTg8uhp6GTaCnRwdiyByeLpcelpWoeCbDw6lOzu5zC0ZYIS
	 meVmWyngGZ+ajD8WxEqAd9ckdofbd0RY4DJyh+uCTR8Ry3VmxiaA3YMpWRcTgpTJFpp6g
	 kvECNuJPxcquxTw7uHTZm2N1lclPSdPJRe0J5PrUSuguarHUV3LnjCKpwkYIE49N2IGW7
	 JoQq3ny8qNwVF8u5CxINBVaXDePLdJYgzeq7O/kzlsT65P/pzyCaQjVC36hXOK+WBmo+g
	 Nn5KrYRNWuYytMlf6+VCEPuh/6VYOFcHNgo89wTohcAG3sRw0+AwjIvl1kaRywI+gJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EgWG3XZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED85606A31A;
	Thu, 10 Dec 2026 06:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EgWG3XZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02CE1F00936;
	Thu, 10 Dec 2026 06:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796884661;
	bh=G2pJMuWADv7cPOf3Xo4gAwtOulg1EX9gz1/cMwnN3KA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EgWG3XZnf3p0MZDwDdbNxU+tbvxWYBmNRtBNfk1ZWgx+tKtlKfTRAiWeNe+KE8OBv
	 hcDY+mT6QqHP+NrMKx5e35UjJcfN2pFN3GB5616nBTHxZLsYw6VJmHRrgzt4QD/h8+
	 n0Lg+Gx2l7iCx/FZ+v+qE5C+y/uM+SZSInIeRQic=
Date: Wed, 09 Dec 2026 22:37:41 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	petegeeg@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209193359.c112a36fd1763c69@gmail.com>
References: <20261209193359.c112a36fd1763c69@gmail.com>
Subject: + ocfs2-check-target-superblock-in-ocfs2_reflink_ioctl.patch added to mm-nonmm-unstable branch
Message-Id: <20261210063741.D02CE1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: check target superblock in ocfs2_reflink_ioctl()
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-check-target-superblock-in-ocfs2_reflink_ioctl.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-check-target-superblock-in-ocfs2_reflink_ioctl.patch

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
From: Peter Graham <petegeeg@gmail.com>
Subject: ocfs2: check target superblock in ocfs2_reflink_ioctl()
Date: Wed, 09 Dec 2026 14:33:59 -0500

ocfs2_reflink_ioctl() resolves the user-supplied oldname and newname paths
and checks only that both reside on the same mount, without verifying that
they belong to the OCFS2 superblock of the ioctl file descriptor.  On an
OCFS2 mount with refcount support enabled, passing paths on another
filesystem causes ocfs2_reflink() to interpret the foreign superblock's
s_fs_info as struct ocfs2_super, resulting in a slab-out-of-bounds read in
ocfs2_refcount_tree() (or further type-confused superblock and inode
access if the refcount feature bit happens to be set).  Reject
cross-superblock paths with -EXDEV by checking old_path.dentry->d_sb !=
inode->i_sb alongside the mount check.

Link: https://patch.msgid.link/20261209193359.c112a36fd1763c69@gmail.com
Fixes: bd50873dc725 ("ocfs2: Add ioctl for reflink.")
Signed-off-by: Peter Graham <petegeeg@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/refcounttree.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/refcounttree.c~ocfs2-check-target-superblock-in-ocfs2_reflink_ioctl
+++ a/fs/ocfs2/refcounttree.c
@@ -4487,7 +4487,8 @@ int ocfs2_reflink_ioctl(struct inode *in
 	}
 
 	error = -EXDEV;
-	if (old_path.mnt != new_path.mnt) {
+	if (old_path.mnt != new_path.mnt ||
+	    old_path.dentry->d_sb != inode->i_sb) {
 		mlog_errno(error);
 		goto out_dput;
 	}
_

Patches currently in -mm which might be from petegeeg@gmail.com are

ocfs2-check-target-superblock-in-ocfs2_reflink_ioctl.patch

