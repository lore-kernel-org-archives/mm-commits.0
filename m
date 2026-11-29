Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795919374;
	b=aP4VNOYVQeUC/99p6tSubGfmDyIIrvC8gR5PilVOXPPGwXbu6RUalEq2bjb8ZsjsIimC
	 x3EULiq+l6JkCoud+q+H+3yPMYnjbH2YRpx12V1vdoYfY7tOlaJ4wyK0S7ScJEnWwZIsJ
	 1dAgcNhnwQG/al7uvV3Vc0hFTopeuc66hEjZSZN9C0Oh3MoFhMKrwNz6APZ8WgTBQJzTR
	 4oZVGM96yZlGcGftSxjZwuNd3ot/a6qCkdFDRw/6rYshn2i5KkK3/hDtDlAhGfLYpCHFD
	 wfMx11fV5iMv4gZlbtscbUbr2VkNxQVdwocHErN09AoB1vK5lySlnSWy9DRE4PxGTog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795919374;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=KWJmUBRFkBbgiFG/XWPWrm0aBK6xQcAr550cGLpY1Vo=;
	b=dB+hRDC3iJBAUU3/N85TNLYssi5gh0m/QDVVdDfJaMHV9uqCY3UrN+nYUesE12aw/QZA
	 UmbPWBRtIKjZHAAsr9/Yc7uTwkwSKWQALpDoUL/x1BwR+r5MKDIZDbCfb2YMrzREIwivA
	 j3eumZkkrtk3I5WLt+UxRpr0Exreelr5HCSTeUwTVaqceTKTprziB5aGz7dpnInz0vJVK
	 taEoyw6/dnyOFkCGOEORa+LFLao7/HoanCdRymAMhFJLJ2QPPzTWFE/1sY1OXS/2jSjyW
	 TZw4XjatWlzshjVCSM6E3WtS+8Mo8v5j6D9vIyHfNoFdqZP/OvCnx5kr3ZLOO6JxOig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GNjVYqCT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D3F606A31C
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 02:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GNjVYqCT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 763D61F000C1;
	Sun, 29 Nov 2026 02:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795919373;
	bh=KWJmUBRFkBbgiFG/XWPWrm0aBK6xQcAr550cGLpY1Vo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=GNjVYqCTWy0YSO7iVctDYeUKWQzVvuYZLaeOKlCGcRd1PmxYu85smvQ0V1Ml0H9eB
	 tI3QOlcAIXoRRtWU10xapMgqSv+FWGLWHMo+5WjVRv6iNe7XSGNyccm9EnwSqd8xXc
	 XB3Ok4R5kZelfhpiT8NisL+3TYaBAakI+V0ovKXo=
Date: Sat, 28 Nov 2026 18:29:33 -0800
To: mm-commits@vger.kernel.org,hirofumi@mail.parknet.co.jp,
	artem122novak@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261126213723.36535-1-artem122novak@gmail.com>
References: <20261126213723.36535-1-artem122novak@gmail.com>
Subject: + fs-fat-fix-typos-in-comments.patch added to mm-nonmm-unstable branch
Message-Id: <20261129022933.763D61F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: fs/fat: fix typos in comments
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     fs-fat-fix-typos-in-comments.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/fs-fat-fix-typos-in-comments.patch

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
From: Artem Novak <artem122novak@gmail.com>
Subject: fs/fat: fix typos in comments
Date: Thu, 26 Nov 2026 15:37:23 -0600

Correct spelling and grammar in two FIXME comments in the FAT inode and
FAT entry code.

Link: https://patch.msgid.link/20261126213723.36535-1-artem122novak@gmail.com
Signed-off-by: Artem Novak <artem122novak@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

 fs/fat/fatent.c |    2 +-
 fs/fat/inode.c  |    6 ++++--
 2 files changed, 5 insertions(+), 3 deletions(-)

--- a/fs/fat/fatent.c~fs-fat-fix-typos-in-comments
+++ a/fs/fat/fatent.c
@@ -376,7 +376,7 @@ int fat_ent_read(struct inode *inode, st
 	return ops->ent_get(fatent);
 }
 
-/* FIXME: We can write the blocks as more big chunk. */
+/* FIXME: We can write the blocks as a bigger chunk. */
 static int fat_mirror_bhs(struct super_block *sb, struct buffer_head **bhs,
 			  int nr_bhs)
 {
--- a/fs/fat/inode.c~fs-fat-fix-typos-in-comments
+++ a/fs/fat/inode.c
@@ -109,8 +109,10 @@ int fat_add_clusters(struct inode *inode
 	err = fat_alloc_chain(inode, &cluster, nr_cluster);
 	if (err)
 		return err;
-	/* FIXME: this cluster should be added after data of this
-	 * cluster is writed */
+	/*
+	 * FIXME: this cluster should be added after data of this
+	 * cluster is written
+	 */
 	err = fat_chain_add(inode, cluster, nr_cluster);
 	if (err)
 		fat_free_clusters(inode, cluster);
_

Patches currently in -mm which might be from artem122novak@gmail.com are

fs-fat-fix-typos-in-comments.patch

