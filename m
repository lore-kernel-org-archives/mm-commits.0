Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795134;
	b=Spd8eEho1Ff6/v/7h3DJosvRMwrNsmB55ZRnvS124q+jThHp/2VFqwvV/MFVM9uAKi4x
	 11V+ii5jxU7oI+GQ8C525343pV/dGSAhpv8SJzmG3o8zOOCLmGMD1Bw3XFJv+pqRTv7vb
	 KWkLBwdey0EM0jJDz+LLrDgd55ol7BWBRfQOe+qWFgcYA2CdIQ8P5l/BBd3uEzonMme42
	 jsGxQVS6noeKLojh8Y22+GNrFlb4oSIPMolz6hY58kok2IiwRvZmm+g9BqFg9ykzoNYTq
	 zWXwFknpfd84/kY5qWuNs0d+FTH5Wof3/Fy2MyJavKuGJOiXBwGWxoTKs8hcIcB/LQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795134;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mDT5xGyJUoznTDFit1aXfFiWmZhHcKv7c3yxQHlVGBk=;
	b=twjQxs6+7I7CWOIDZFH8j601ItPPbsiJvOHLnRPD7nZ65Rdq+m3an/pOUaGQwp1jj1sA
	 fsLTWCdyx5PqjSzZtumyZiQd2iEes/yOAPfXmzv2o2ztaCQ2nEs5JI+DfZ3wdEAWfmwwc
	 Bgu1Bh4bY6lJ2HiLsL7Pry5WyGxwreElnwfbeGEMTu8ED5MGXvN+TmOT7gePAYK8p7/BS
	 kuVbVVv2zkswH79iO4O4B7QpoJJUVanrXiCX7lP7+YolmzOLMPBKRCeZfhuSHM0AnRCeP
	 0en1pg5q7dXPj1QpkMB4VhhyDqJLn9bBMcAKE11takgd50UnAi9yZTF3u432buYCWFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JeptOHUn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5233E606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JeptOHUn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8031F0092B;
	Wed,  9 Dec 2026 05:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795133;
	bh=mDT5xGyJUoznTDFit1aXfFiWmZhHcKv7c3yxQHlVGBk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JeptOHUn/p9R777/0XaIjsnEVlaGipRVMDd9aRFU/3caR4rUdYbmHUOGAPJP+9jOX
	 e/4iS+fOiVgdCeKVYBtVOWzDb/OpyVM4tQ1r5P6oTLYkxqg8aQhrhdirMjM6uvNQcF
	 sWCXizvMujYsQ8B1xJm0M17U+Pg7mJbvZaxh3sJY=
Date: Tue, 08 Dec 2026 21:45:33 -0800
To: mm-commits@vger.kernel.org,zhangbo56@xiaomi.com,richardycc@google.com,
	minchan@kernel.org,hdanton@sina.com,bgeffon@google.com,baohua@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261025021839.1542805-7-senozhatsky@chromium.org>
References: <20261025021839.1542805-7-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-zstd-do-not-allocate-empty-c-d-dictionaries.patch removed from -mm tree
Message-Id: <20261209054533.BE8031F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: zstd: do not allocate empty C/D-dictionaries
has been removed from the -mm tree.  Its filename was
     zram-zstd-do-not-allocate-empty-c-d-dictionaries.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: zstd: do not allocate empty C/D-dictionaries
Date: Sun, 25 Oct 2026 11:18:22 +0900

Do not zstd_create_cdict_byreference() / zstd_create_ddict_byreference()
C/D dictionaries when no dictionary was provided in the first place,
because zstd still allocates internal memory for such calls (~96 KB at
default level 3, and ~160 KB at levels 9+ on x86_64).

Link: https://patch.msgid.link/20261025021839.1542805-7-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hillf Danton <hdanton@sina.com>

 drivers/block/zram/backend_zstd.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/block/zram/backend_zstd.c~zram-zstd-do-not-allocate-empty-c-d-dictionaries
+++ a/drivers/block/zram/backend_zstd.c
@@ -76,6 +76,9 @@ static int zstd_setup_params(struct zcom
 	prm = zstd_get_cparams(params->level, PAGE_SIZE,
 			       params->dict_sz);
 
+	if (!params->dict || !params->dict_sz)
+		return 0;
+
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
 						  prm,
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

