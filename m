Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065557;
	b=W7bkw3UbSAopTdRxDxm4ac/ielV3EJtjFrpqH7IOEC4shGuPdsRhgbvInP5mBGeHxEoj
	 xe3hIbdmyybQiikiLx8Op1wtiTit+F46IxcljxKItXh5OmGIJIz2ZxaoTMAbJvzGjQgry
	 zvxlEmM4UYstbUKspgifh1XelsFPa7DS22BO8QcJsKtBtgXu7V/r23OrhwpwFXc+4GIuD
	 uvxKQ9vc7Pr7H3e7Mad8lDmPLJdXVd6sHkWu7sCk0cszy8S1kMK2w+keaLkrL4R+bfd8y
	 EalymPo5VJhOKYTLtKxFc++Jsvb4UatnT4tJ7dfCevEX6Yb6aI59u4s3NfHShzkt7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065557;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=dRjhDEnPcipB4j085lxUzhmVi20wdVF9RZ+O8jhcD6k=;
	b=HNwLhqm48RpDbQGYDW5W33JTU7uARaXL59DBAQTjYOP3XI7Cky+acMvVaq3RKhfWGqRj
	 ftWHirSupHkwjbuo8E/WPYaXHkTkNr09vi7LvbRo0Ef9JNBFNoPITvU8PllAZlbaYgXr4
	 ShXvAUGFT2ba3g7bPiaF8OdrENDZLLOmUxBwBpIV4OH3FmsyUsh0QSOJrebTdqqjx5L6F
	 TD6w4XmZ/NXbaPvEmXQcmZVSPzToBCF/kWQ2oSIT3+rSG3F6LkqYhXP9f5/ueXX+nLWYj
	 6q42Zv1B1ZtLPmT/Nr3zhKZ8R+D0YxMfNgTbdmXHeZV3Kk919mMw/fJmfW438qS6zHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AXnJuXKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEA5606A327
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AXnJuXKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0922B1F00936;
	Sat, 12 Dec 2026 08:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065557;
	bh=dRjhDEnPcipB4j085lxUzhmVi20wdVF9RZ+O8jhcD6k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AXnJuXKht3yHui72SETwCzV24HqpoFEkFEMHvS+EJBbstPpLO9Lc5u+UT4izznSbI
	 Gf3070dc5+9wIN6vWOpOJyAOx07pHdUfxcOEa7p2vQ75QRng2A3wvFsjrf7/YRTS14
	 0v/jytCSdo3pzzGZP5GXvShqKXtUBat5wyiei4r4=
Date: Sat, 12 Dec 2026 00:52:36 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ljs@kernel.org,
	david@kernel.org,pocj8ur4in@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
References: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
Subject: [merged mm-stable] mm-secretmem-keep-locked-memory-accounting-until-inode-eviction.patch removed from -mm tree
Message-Id: <20261212085237.0922B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/secretmem: keep locked memory accounting until inode eviction
has been removed from the -mm tree.  Its filename was
     mm-secretmem-keep-locked-memory-accounting-until-inode-eviction.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


