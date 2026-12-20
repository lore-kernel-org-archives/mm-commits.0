Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756348;
	b=NueRH/TGwWQTAu7tF6/o5F+iSw/9SfAxIsUwj7XOREkpGsdxGSbjDF2z+N37pe/UyfIf
	 C+ZlN2SJB3sRYEaK0/pwh6NonhRgaAD0qox2Okw0cUwDSZQbEOWFdxS4lhXAY/qEbVdgX
	 JLkK/eXLB7K/j+o46jKmHogUBGvo+QmbJnQxYhAuW/wA9Iara+MJuOoPiCygbWN6Y3O7x
	 pO291IgRz+0srHTynG1IVBlAA5sOFMbHBqT8Q3bklddVNgPcKKyOSiz+z0b4JL0SOWcYf
	 JwMSdTWRO0ss/e0iADJP7x/OeV0jZOFfKzJp02/1Ep9iAvsIeK1aHM2aB2RPiJweLDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756348;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=UrMBv73ztHF50qDtqs6ITDg1acNONtOdAdk+nSHyLVI=;
	b=dKLzKjqagFMctfnLLtIYHL1+pldwxhq7R/6oceLtq4pFcMBKgJPl7HXOjcd8G7tSACVb
	 pZwTkQgodcX4OJlSSOx1VBk9w5bBGKGR4dG+SUAXmOU4WUSRNAb+0riJHt02RjEgj2Sbi
	 2xtPN9JjaTTLmiBYOeXC6exjOzGTFdiU3U/nIkIHSbbAgijJkBMErplJcJrpe3Colj+Vo
	 vY0ckYsMox16u2CjwT8VR4ORSLa0N9KOASqf+7nIJd7kMwUn8oAVOkdE+nLiEj92gq9Yp
	 jhsyIrksqiDIIlb5W6uqlgr+IEvjFBSpg8S2vJctqVc3p5wtN0tbLaw/MaEv01F0kOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1NV3W6T5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD012606A31A
	for <mm-commits@vger.kernel.org>; Sun, 20 Dec 2026 08:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1NV3W6T5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3818B1F000D9;
	Sun, 20 Dec 2026 08:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797756348;
	bh=UrMBv73ztHF50qDtqs6ITDg1acNONtOdAdk+nSHyLVI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1NV3W6T5j6vmhKLEYftikwTEBWbZ19ntNv31a9qpdavTWWKCGVupCf+kuAt5aFdgp
	 fhdfB9yq2syXZgg2sKIFqU/+rtx00BfaE1KF539wrgrE1oHEhaDkvMf2ArgjSzFMOx
	 WmA3NkhfKO5JWVt4GLgS9Y8TmnEutFPkX+IdAVuc=
Date: Sun, 20 Dec 2026 00:45:47 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261219235049.3714362-1-sashal@kernel.org>
References: <20261219235049.3714362-1-sashal@kernel.org>
Subject: + ocfs2-dlm-fix-lock-order-inversion-in-dlm_reset_mleres_owner.patch added to mm-nonmm-unstable branch
Message-Id: <20261220084548.3818B1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2/dlm: fix lock order inversion in dlm_reset_mleres_owner()
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-dlm-fix-lock-order-inversion-in-dlm_reset_mleres_owner.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-dlm-fix-lock-order-inversion-in-dlm_reset_mleres_owner.patch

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
From: Sasha Levin <sashal@kernel.org>
Subject: ocfs2/dlm: fix lock order inversion in dlm_reset_mleres_owner()
Date: Sat, 19 Dec 2026 18:50:49 -0500

dlm_clean_master_list() calls dlm_reset_mleres_owner() with
dlm->master_lock held, and the __dlm_lookup_lockres() there takes
res->spinlock to test DLM_LOCK_RES_DROPPING_REF.  The documented order,
which dlm_master_request_handler() follows, is res->spinlock before
dlm->master_lock.  When a node dies during a lockres migration, lockdep on
a node that holds the lockres can report a circular dependency, and then
turns itself off:

  WARNING: possible circular locking dependency detected
  o2hb-hb8/377 is trying to acquire lock:
  (&res->spinlock){+.+.}-{3:3}, at: __dlm_lookup_lockres+0xb7/0x150
  but task is already holding lock:
  (&dlm->master_lock){+.+.}-{3:3}, at: dlm_clean_master_list+0x10a/0xbf0

Look the lockres up with __dlm_lookup_lockres_full(), which takes no
lockres lock, and test DLM_LOCK_RES_DROPPING_REF after dropping
dlm->master_lock.  As before, a lockres with that flag set counts as not
found and the walk goes on.  Update the comment in
dlm_clean_master_list(), which said that the walk restarts whenever a
lockres is found.

Found with slockdep.

Link: https://patch.msgid.link/20261219235049.3714362-1-sashal@kernel.org
Fixes: ba2bf2185121 ("ocfs2_dlm: fix cluster-wide refcounting of lock resources")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/dlm/dlmmaster.c |   19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

--- a/fs/ocfs2/dlm/dlmmaster.c~ocfs2-dlm-fix-lock-order-inversion-in-dlm_reset_mleres_owner
+++ a/fs/ocfs2/dlm/dlmmaster.c
@@ -3303,13 +3303,20 @@ static struct dlm_lock_resource *dlm_res
 	struct dlm_lock_resource *res;
 
 	/* Find the lockres associated to the mle and set its owner to UNK */
-	res = __dlm_lookup_lockres(dlm, mle->mname, mle->mnamelen,
-				   mle->mnamehash);
+	res = __dlm_lookup_lockres_full(dlm, mle->mname, mle->mnamelen,
+					mle->mnamehash);
 	if (res) {
 		spin_unlock(&dlm->master_lock);
 
-		/* move lockres onto recovery list */
 		spin_lock(&res->spinlock);
+		if (res->state & DLM_LOCK_RES_DROPPING_REF) {
+			spin_unlock(&res->spinlock);
+			dlm_lockres_put(res);
+			spin_lock(&dlm->master_lock);
+			return NULL;
+		}
+
+		/* move lockres onto recovery list */
 		dlm_set_lockres_owner(dlm, res, DLM_LOCK_RES_OWNER_UNKNOWN);
 		dlm_move_lockres_to_recovery_list(dlm, res);
 		spin_unlock(&res->spinlock);
@@ -3436,11 +3443,7 @@ top:
 			     "%u to %u!\n", dlm->name, dead_node, mle->master,
 			     mle->new_master);
 
-			/* If we find a lockres associated with the mle, we've
-			 * hit this rare case that messes up our lock ordering.
-			 * If so, we need to drop the master lock so that we can
-			 * take the lockres lock, meaning that we will have to
-			 * restart from the head of list. */
+			/* if a lockres was reset, the mle has been put */
 			res = dlm_reset_mleres_owner(dlm, mle);
 			if (res)
 				/* restart */
_

Patches currently in -mm which might be from sashal@kernel.org are

rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch
rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch
ocfs2-dlm-fix-lock-order-inversion-in-dlm_reset_mleres_owner.patch
ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file.patch
ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks.patch

