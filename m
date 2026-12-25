Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161974;
	b=Db76chTRGI/9ARKDFhSU7x7X6gRaloR9PGZ2raETE9yMB6MTBSGyPL7MyigT6C4w7xVG
	 +CMY0JovhQyXVLMxg14uko4SM2LO+kqF93n8jIdk/N2gj6DM6tzLqHzGtxk0zd606cYrN
	 iYz5U9t2pP6bkaHaj/kotWwDSSPaaclXNHkFDMil/rsGBlNFtF/oAoMe/U6bLLejhs+f3
	 b43B9rt+Hpfv0QZd15NBG3ReVx0pEEQnBlbUf6O4mZO/slWD8UmwLepUZ57ezKjRPu7Re
	 54SZkCXstRW96qi4P1MOx9JUTRASw8hWwm+6RxCZv992C3sKfYxBFu9t6PMhEKHtI9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161974;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=r14VkehZx8cp7Y69/MTF5E3r8MPtBwZNkKogrrxWjZI=;
	b=IsIlH3MySSCd6SuTNg6VjVKt5kWA51FErzmfmafNOU2gEPK/rskNvS2v9rA9OX5+A990
	 UCKEM4x40OwwccPaXSAeXEzAO01SwJZaztXP6zm7TcUNzwq58yfyu5Dvx4355yRuRpWJ9
	 1tliv2reWLd/TfFDO17KqK+oR5loOn69bSVvf75Hjg8yd2QWlUp41j/3NjXeMVhlorQyY
	 p9IJi48FRm8xxT9/E4AhueKIJMIM5l3C5zUzqTOCyuZFN2KcLrMDM3qIx5He3xogxWdj4
	 v/ul0u1QSy6xqSGPjk84hyzIQeJRVpgNvpexwiBk6rkhqm46z8awnYcxr76IXYqjeTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RVNDcMi7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986B1606A31A;
	Fri, 25 Dec 2026 01:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RVNDcMi7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261601F000DA;
	Fri, 25 Dec 2026 01:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798161974;
	bh=r14VkehZx8cp7Y69/MTF5E3r8MPtBwZNkKogrrxWjZI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RVNDcMi7t4Dm0pNZKBIS7WTdKFIT2GrZC+1KspD0c7M1z7mj6du2qX0Kjm/gIX8SL
	 tw0KE4pRZgsLtSgy+osaNxop/0uc4TitixOvA/0lQPsl2PPNwcaZuFMVZ+mldqrtjC
	 RlIKvrVqTvmAguhKWVRG8Hqt+s9NNwA0B2h1K2C8=
Date: Thu, 24 Dec 2026 17:26:13 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	co+a87f9952fe94a8d8@bugs.sh,xmei5@asu.edu,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261223005851.2879646-1-xmei5@asu.edu>
References: <20261223005851.2879646-1-xmei5@asu.edu>
Subject: + ocfs2-bound-namelen-in-dlm_master_requery_handler.patch added to mm-nonmm-unstable branch
Message-Id: <20261225012614.261601F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: bound namelen in dlm_master_requery_handler
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-bound-namelen-in-dlm_master_requery_handler.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-bound-namelen-in-dlm_master_requery_handler.patch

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
From: Xiang Mei <xmei5@asu.edu>
Subject: ocfs2: bound namelen in dlm_master_requery_handler
Date: Tue, 22 Dec 2026 17:58:51 -0700

dlm_master_requery_handler() reads req->namelen, a u8 that comes straight
off the wire, and uses it as a length over req->name[], which is
O2NM_MAX_NAME_LEN (64) bytes:

	hash = dlm_lockid_hash(req->name, req->namelen);
	res = __dlm_lookup_lockres(dlm, req->name, req->namelen, hash);

Nothing bounds it first, so a node in the domain can set namelen to 255
and make the receiver read 191 bytes past the end of the array.  req->name
sits at offset 32 of the o2net receive page, a whole alloc_page(), so the
read stays inside the allocation and trips neither a fault nor KASAN.

The protocol maximum is DLM_LOCKID_NAME_MAX, and dlm_do_master_requery()
only ever sends res->lockname.len, which cannot exceed it, so conforming
requery traffic is unaffected.  Reject an oversized name, as the other
o2dlm receive handlers already do; this one is the exception.

Return DLM_LOCK_RES_OWNER_UNKNOWN rather than an error: it is the reply
the handler already gives for a name it does not know, and
dlm_do_master_requery() does BUG_ON(status < 0) on anything other than
-ENOMEM, so returning an error would panic the sender.

Link: https://patch.msgid.link/20261223005851.2879646-1-xmei5@asu.edu
Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <co+a87f9952fe94a8d8@bugs.sh>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/dlm/dlmrecovery.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/fs/ocfs2/dlm/dlmrecovery.c~ocfs2-bound-namelen-in-dlm_master_requery_handler
+++ a/fs/ocfs2/dlm/dlmrecovery.c
@@ -1718,6 +1718,13 @@ int dlm_master_requery_handler(struct o2
 		return master;
 	}
 
+	if (req->namelen > DLM_LOCKID_NAME_MAX) {
+		mlog(ML_ERROR, "%s: invalid name length %u in master requery\n",
+		     dlm->name, req->namelen);
+		dlm_put(dlm);
+		return master;
+	}
+
 	hash = dlm_lockid_hash(req->name, req->namelen);
 
 	spin_lock(&dlm->spinlock);
_

Patches currently in -mm which might be from xmei5@asu.edu are

ocfs2-bound-namelen-in-dlm_master_requery_handler.patch

