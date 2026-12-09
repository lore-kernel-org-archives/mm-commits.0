Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795158;
	b=Bb/43G7b2LVWxQVSKsnql/BaPEbACYkzwerQ6SyXddFqPNLd+kCyQeNnZcEn7z7Qmha/
	 8ol7NWOUIgIIcry+IgfLCOycyDn4m4nCc2PAWblDuC6w+KiSBcZsEqFZy2uKaCAK3cI+3
	 x4syAOeGTJBnXOjpCNH1ZLjDDyxrwJUqgL7raGcge95HHBnsRUqPcqFTrlL873uV6L+q/
	 nc0AQO6jYQSXUtFC0ey0qUUngytn4tFYJDGUP7DV3QZr8Ycpe5XFiqGPTNOpm0FIdzKjR
	 ms8Oe2tPKzyMfFtv0DffzlL1OZaM84XH0bpg4kWOpNnJ6XDBKmsyWgUOeXz8QZNkeBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795158;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4Ew7QtoBZ1nNQdqXL24xnVRExxo6vQgITUHH90+EnrA=;
	b=UWVynpn7gwvnHZuRDFWUBkavvuS8YzfiUMuVf0c7DdnXxvjdFwDIBksW2JUayrAtizMy
	 rCN/I0yoNdCHkOB0ptImnk01GefdG4QJQHnNA43VA55CIrq9RpS5m4iM4kr4+uG9DTcCU
	 uosfHRuBQ65sL/PO5plL/iRLUUT+bZTRnHoz6dzaxkmp+pDUEvXMWp8Sc2KVnwBRUUELr
	 EIzRsEp/TEasv6EDJaTFGmTx6Q5SSGT2jKfKMeb0gpangwyUTQoz1W/2MEnNUSrONU96B
	 Nd9ioGuaPH5YCM03AhTNuRVzFY3Q0QcCU8ltGreHmc5ZY/eW2NxY8Cl01wSjdIehGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xoMmMACo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B00B606A333
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xoMmMACo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9F8E1F0092B;
	Wed,  9 Dec 2026 05:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795158;
	bh=4Ew7QtoBZ1nNQdqXL24xnVRExxo6vQgITUHH90+EnrA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xoMmMACouZLVlB/P6casK01yYYnw58nVKZEGB8JBIn8MWY5YG8xqzVO8ol7mmBsOS
	 Ml4cyXiLpgbtkqGE76GSSrOXiNVUFaGgGhaEh+ISE+akYu9uNVw3S8xkzmu8v+OeM7
	 4MJKqtXjfv2eiZB0bEEKiMmtMiwODBkNbYaW9Zvg=
Date: Tue, 08 Dec 2026 21:45:57 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,xueyuan.chen21@gmail.com,
	richardycc@google.com,nphamcs@gmail.com,minchan@kernel.org,
	hannes@cmpxchg.org,bgeffon@google.com,senozhatsky@chromium.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111064707.2568433-12-senozhatsky@chromium.org>
References: <20261111064707.2568433-12-senozhatsky@chromium.org>
Subject: [merged mm-stable] zsmalloc-populate-new-zspage-outside-class-lock-in-zs_store.patch removed from -mm tree
Message-Id: <20261209054557.E9F8E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zsmalloc: populate new zspage outside class->lock in zs_store()
has been removed from the -mm tree.  Its filename was
     zsmalloc-populate-new-zspage-outside-class-lock-in-zs_store.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zsmalloc: populate new zspage outside class->lock in zs_store()
Date: Wed, 11 Nov 2026 15:46:34 +0900

A new zspage is not on class fullness lists and is not movable until
zs_store() calls insert_zspage() and SetZsPageMovable(), so neither other
zs_store() callers nor compaction and page migration can see it.  Nobody
else has the handle yet either.

So for a new zspage allocate the object and copy the data before we take
class->lock, and don't take zspage read lock.  This makes class->lock
critical section shorter and saves a zspage lock/unlock.

Link: https://patch.msgid.link/20261111064707.2568433-12-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 mm/zsmalloc.c |   20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

--- a/mm/zsmalloc.c~zsmalloc-populate-new-zspage-outside-class-lock-in-zs_store
+++ a/mm/zsmalloc.c
@@ -1323,8 +1323,12 @@ int zs_store(struct zs_pool *pool, struc
 		/* Now move the zspage to another fullness group, if required */
 		fix_fullness_group(class, zspage);
 		class_stat_add(class, ZS_OBJS_INUSE, 1);
+		zspage_read_lock(zspage);
+		spin_unlock(&class->lock);
 
-		goto out;
+		obj_write(class, zspage, obj, src, size);
+		zspage_read_unlock(zspage);
+		return 0;
 	}
 
 	spin_unlock(&class->lock);
@@ -1333,8 +1337,15 @@ int zs_store(struct zs_pool *pool, struc
 	if (!zspage)
 		return -ENOMEM;
 
-	spin_lock(&class->lock);
+	/*
+	 * New zspage is not in class->fullness_list or movable yet, so we
+	 * can allocate the object and copy data before taking class->lock
+	 * and without zspage_read_lock().
+	 */
 	obj = obj_malloc(pool, zspage, handle);
+	obj_write(class, zspage, obj, src, size);
+
+	spin_lock(&class->lock);
 	newfg = get_fullness_group(class, zspage);
 	insert_zspage(class, zspage, newfg);
 	atomic_long_add(class->pages_per_zspage, &pool->pages_allocated);
@@ -1343,13 +1354,8 @@ int zs_store(struct zs_pool *pool, struc
 
 	/* We completely set up zspage so mark them as movable */
 	SetZsPageMovable(pool, zspage);
-out:
-	zspage_read_lock(zspage);
 	spin_unlock(&class->lock);
 
-	obj_write(class, zspage, obj, src, size);
-	zspage_read_unlock(zspage);
-
 	return 0;
 }
 EXPORT_SYMBOL_GPL(zs_store);
_

Patches currently in -mm which might be from senozhatsky@chromium.org are

zsmalloc-free-a-zspages-pages-in-one-batch.patch
zram-keep-the-hot-statistics-per-cpu.patch
zram-do-not-modify-cont-sysfs-store-buffers.patch
zram-avoid-rollback-uaf-in-zcomp_cpu_up_prepare.patch
zram-publish-streams-under-lock-in-zcomp_cpu_up_prepare.patch
zram-allocate-comp-only-if-it-is-supported.patch
zram-validate-level-before-allocation-in-zstd_setup_params.patch
zram-defer-wb_ctl-allocation-in-writeback_store.patch
zram-remove-out-label-in-recompress_store.patch
zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch
zram-respect-80-cols-limit-in-zram_meta_alloc.patch
zram-rename-mark_idle-to-mark_slots_idle.patch
zsmalloc-fix-spdx-license-identifier.patch
zram-use-spdx-license-identifier.patch
maintainers-add-mm-and-block-lists-to-zram-entry.patch

