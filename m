Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946218;
	b=Q49M4jnB/Z7WQz/Eqe093KNiAeXvRomWVV4IkrJwAaYvNXej8yF5VvLz0qb5+BgJy5NR
	 tLW1sCLQG/E8M/IlCpTqtTs/VwDpQRUd+d8vMqJ4DiDhF/+dC7ROTdpvgjcwow7Wy1Bv9
	 BtELK4IAlUGn2PM4A6QxMQhSv44pHQW9UXRYC8Hh29Yr8YwdXBOq4dWhMMQwEQ45L4GpX
	 qkS65We/cUBAZJF/r16goJVqTQfCg7fZWb6vvpQuExq4CFcau5TvBB+Sj2obfMLUzISYF
	 UIvEUtjxfyZFo15+CkQgjikoQ4Mwlg01flbzLn+awAhgSfdhJqDObpGiehdVg4HeirA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946218;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=APCuyRVl//87krpXX5tvTRFTt0skkGvBpmO7YvBJNDk=;
	b=i7lO5og/wsv0RR9YiipleK2wkO01oraaUSeiX0/iNTIkZDp9HJNBmlLOwMGhpNXTjys6
	 02YsNNz3yLwoItybuP5w3WmEUE6732qrMM8QArOiX4Z/Wep11sssTs68eVCKC36ec69tn
	 x4obbnqt+3xIJxLaBpBLxMQNuZUoL3zYEQwW5Y07grpSQiFkTg6eEb2pDUj9pY7wjtFxn
	 4lNMwCW816I88S7Gndz2KUGI3LyJwCQdmMdePaw7bkC75ZwUJBXtexxJw7k8BsbAT8DTp
	 JUIpuFhDBU27S+iprSXz3hoU3ratf1Qrz6IFMUKU98/zz1n3Gxu19yBdYoNJTovurmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Oo/2qAP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55B9606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Oo/2qAP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324C91F0092B;
	Thu, 10 Dec 2026 23:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946218;
	bh=APCuyRVl//87krpXX5tvTRFTt0skkGvBpmO7YvBJNDk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Oo/2qAP/FQ/WJBXjSd1CLUMYk5+dUzvuNJR0ea+/zI24PXNoKhyU1GM3R4cgoNlE6
	 LbJBItpCXdgnzM6puKOnxj+bwwmp5VCP/wp/QqfQV79Yqw9q9ikpwWmFLLOTDfe4XR
	 nyLs7gJ5DR94FUgm4SV3ao2vrPrHL39vOLwuJmCo=
Date: Thu, 10 Dec 2026 15:43:37 -0800
To: mm-commits@vger.kernel.org,minchan@kernel.org,senozhatsky@chromium.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <39f6056e0c8834fc3eca2001fcb44f3b6048f74d.1795061575.git.senozhatsky@chromium.org>
References: <39f6056e0c8834fc3eca2001fcb44f3b6048f74d.1795061575.git.senozhatsky@chromium.org>
Subject: [merged mm-nonmm-stable] zsmalloc-fix-spdx-license-identifier.patch removed from -mm tree
Message-Id: <20261210234338.324C91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zsmalloc: fix SPDX license identifier
has been removed from the -mm tree.  Its filename was
     zsmalloc-fix-spdx-license-identifier.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zsmalloc: fix SPDX license identifier
Date: Thu, 19 Nov 2026 13:13:51 +0900

zsmalloc is released under MODULE_LICENSE("Dual BSD/GPL") so the existing
SPDX license identifier is incorrect.

Use the matching identifier, (GPL-2.0-only OR BSD-3-Clause), and drop the
license text that it replaces.  The copyright notices stay as they are.

Link: https://patch.msgid.link/39f6056e0c8834fc3eca2001fcb44f3b6048f74d.1795061575.git.senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>

 include/linux/zsmalloc.h |    7 +------
 mm/zsmalloc.c            |    8 +-------
 2 files changed, 2 insertions(+), 13 deletions(-)

--- a/include/linux/zsmalloc.h~zsmalloc-fix-spdx-license-identifier
+++ a/include/linux/zsmalloc.h
@@ -1,14 +1,9 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause) */
 /*
  * zsmalloc memory allocator
  *
  * Copyright (C) 2011  Nitin Gupta
  * Copyright (C) 2012, 2013 Minchan Kim
- *
- * This code is released using a dual license strategy: BSD/GPL
- * You can choose the license that better fits your requirements.
- *
- * Released under the terms of 3-clause BSD License
- * Released under the terms of GNU General Public License Version 2.0
  */
 
 #ifndef _ZS_MALLOC_H_
--- a/mm/zsmalloc.c~zsmalloc-fix-spdx-license-identifier
+++ a/mm/zsmalloc.c
@@ -1,16 +1,10 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause)
 
 /*
  * zsmalloc memory allocator
  *
  * Copyright (C) 2011  Nitin Gupta
  * Copyright (C) 2012, 2013 Minchan Kim
- *
- * This code is released using a dual license strategy: BSD/GPL
- * You can choose the license that better fits your requirements.
- *
- * Released under the terms of 3-clause BSD License
- * Released under the terms of GNU General Public License Version 2.0
  */
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
_

Patches currently in -mm which might be from senozhatsky@chromium.org are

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

