Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151497;
	b=09rOo9NCxecjGHPI3RYMqbU9+OS/FRfalffFXhktK8Sabki1AjW7FO0HgJu183skzfQw
	 kfFLaCVl1P0mm9JRehWEeZVtDgVZTlcWg+sygUc8ITtjraMG9A4LQTfmArp6yCcHTNw4g
	 qVzvqbdM1sWOJN92gCsQAbbfVxm1/J2Tms6NDXUEWsugYT3xDxyNIReGRlDOaW+06Djep
	 Oxdqw8OFggDEIiBoFlLIePyzG+UTl39fQ0TkHwLfZQJcxn8XmYinXtCTA+zO6woM9ic64
	 Dm0UmTBdbaPPNI7afAiFjKoHxsE8ZCBf5xv912+rdM5PszRvoEre/dpLyfmeGOZKvAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151497;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uh69EDfBbDalzgZzpmUce7V/T3brpeNPOEmdAe5MeM8=;
	b=QZjTmL4lQnVn5bjTkSBlOUetuKPkPZksqjVyXYI6B3LDixi0uLXPnC2/FvQUW/m6HBvG
	 ZW/sW21ep1IKgBUj30ccGQL77eSBB1mh79LrRiVEh54eYFAfjnkD2F8aGY2S6/Pqedw/C
	 V+aZPYzGcAMurFoqZgYfXBuyxni9sk2+XQwIOV0rsUp3Cl+3IzBjir2AS1bd16gVAfd7Q
	 TmTUhTdKUTlZ8phtJll0EpEVCz95oObSRZrw4rQufoA6nNaMY31x4AXxJpCFFjVrXSxUJ
	 cwNexICmCfRp4fLgGLaCW/0ssc1UcuIsS2Rc/M79INZ+6MYZ1+RpEydEIUEdkmpkhKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZhLbiUPr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE9B606A31A
	for <mm-commits@vger.kernel.org>; Tue,  1 Dec 2026 18:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZhLbiUPr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B592C1F00897;
	Tue,  1 Dec 2026 18:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796151496;
	bh=uh69EDfBbDalzgZzpmUce7V/T3brpeNPOEmdAe5MeM8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZhLbiUPr7XgQ62LQFGnyrwB+bEw9X8T6xZ0OXGyDJ9liHVCztlG3gld65vsYor56P
	 n9qCYC7RjFJm8j7fKrVJdUzRC078Tv8I7EvFBOoOWFZAOPsymce0kUJXXcwJeILrFC
	 5q8o+VYwlPqu7Tu7rHcXWgUnF60T0ANDmDxAoxH0=
Date: Tue, 01 Dec 2026 10:58:16 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ljs@kernel.org,
	david@kernel.org,pocj8ur4in@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
References: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
Subject: + mm-secretmem-keep-locked-memory-accounting-until-inode-eviction.patch added to mm-new branch
Message-Id: <20261201185816.B592C1F00897@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/secretmem: keep locked memory accounting until inode eviction
has been added to the -mm mm-new branch.  Its filename is
     mm-secretmem-keep-locked-memory-accounting-until-inode-eviction.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-secretmem-keep-locked-memory-accounting-until-inode-eviction.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
From: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Subject: mm/secretmem: keep locked memory accounting until inode eviction
Date: Mon, 30 Nov 2026 12:20:21 +0900

A secretmem inode can outlive its original file.  An O_PATH descriptor
opened through /proc/self/fd keeps the inode and its unevictable folios
alive after the mapping and original descriptor are closed.  The file
release path nevertheless drops the locked-memory charge, allowing the
same user to reuse RLIMIT_MEMLOCK while those folios remain allocated.

Move private-state and locked-memory accounting cleanup to inode eviction,
after truncating the page cache.  Keep secretmem_users active over the
same lifetime so the hibernation guard covers retained secret pages.

Initialize private state after creating the secure inode.  The filesystem
root and an inode evicted before state attachment have no private state,
so skip private cleanup in those cases.  Once state is attached, iput()
handles file-creation failures and releases the user reference on
eviction.

Link: https://patch.msgid.link/179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com
Fixes: 97d34aa65c29 ("mm/secretmem: properly account locked pages")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>

 mm/secretmem.c |   30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

--- a/mm/secretmem.c~mm-secretmem-keep-locked-memory-accounting-until-inode-eviction
+++ a/mm/secretmem.c
@@ -189,14 +189,7 @@ static void secretmem_destroy_inode_priv
 	free_uid(state->user);
 	kfree(state);
 	inode->i_private = NULL;
-}
-
-static int secretmem_release(struct inode *inode, struct file *file)
-{
 	atomic_dec(&secretmem_users);
-	secretmem_destroy_inode_priv(inode);
-
-	return 0;
 }
 
 static int secretmem_mmap_prepare(struct vm_area_desc *desc)
@@ -216,7 +209,6 @@ bool vma_is_secretmem(struct vm_area_str
 }
 
 static const struct file_operations secretmem_fops = {
-	.release	= secretmem_release,
 	.mmap_prepare	= secretmem_mmap_prepare,
 };
 
@@ -274,6 +266,7 @@ static int secretmem_init_inode_priv(str
 
 	state->user = get_uid(current_user());
 	inode->i_private = state;
+	atomic_inc(&secretmem_users);
 	return 0;
 }
 
@@ -296,7 +289,7 @@ static struct file *secretmem_file_creat
 				 O_RDWR | O_LARGEFILE, &secretmem_fops);
 	if (IS_ERR(file)) {
 		err = PTR_ERR(file);
-		goto err_free_priv;
+		goto err_free_inode;
 	}
 
 	mapping_set_gfp_mask(inode->i_mapping, GFP_USER);
@@ -309,11 +302,7 @@ static struct file *secretmem_file_creat
 	inode->i_mode |= S_IFREG;
 	inode->i_size = 0;
 
-	atomic_inc(&secretmem_users);
-
 	return file;
-err_free_priv:
-	secretmem_destroy_inode_priv(inode);
 err_free_inode:
 	iput(inode);
 	return ERR_PTR(err);
@@ -335,6 +324,20 @@ SYSCALL_DEFINE1(memfd_secret, unsigned i
 	return FD_ADD(flags & O_CLOEXEC, secretmem_file_create(flags));
 }
 
+static void secretmem_evict_inode(struct inode *inode)
+{
+	truncate_inode_pages_final(&inode->i_data);
+	clear_inode(inode);
+	/* The root has no state; failed setup can call iput() before attachment. */
+	if (inode->i_private)
+		secretmem_destroy_inode_priv(inode);
+}
+
+static const struct super_operations secretmem_super_ops = {
+	.statfs		= simple_statfs,
+	.evict_inode	= secretmem_evict_inode,
+};
+
 static int secretmem_init_fs_context(struct fs_context *fc)
 {
 	struct pseudo_fs_context *ctx;
@@ -342,6 +345,7 @@ static int secretmem_init_fs_context(str
 	ctx = init_pseudo(fc, SECRETMEM_MAGIC);
 	if (!ctx)
 		return -ENOMEM;
+	ctx->ops = &secretmem_super_ops;
 
 	return 0;
 }
_

Patches currently in -mm which might be from pocj8ur4in@gmail.com are

mm-secretmem-keep-locked-memory-accounting-until-inode-eviction.patch

