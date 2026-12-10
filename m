Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946219;
	b=S+36HiczwzckKRMMHBoM0Mh4HIcvKqQA7T1kIrqTsTXbpl/U2xQ7jUypG2q5gr9Cwjp0
	 Cl2yHMPxXu1ZUu2yTpgNeM/oBnN1dGDXJIaWlaHf9ypR0PgmsfZ85fPt4cCHWZiADTqSH
	 It3KC2tjFWD1PtVbjt9uw06z0Glf4f/2/ItYzPYW/ESeB2RWm8SHWvXKsE37wsCmGG/+o
	 AAsCxWm9wUpeactw9Ue12F1nuzOZzCa+0Zmig6Duv6uwlSfS+enIjaaRJWkD13mwPNfoK
	 PP3eY0dz4EkLeWbH9RfHmIIe5gAUjkNB/P+VkmFl8qmb5RacW2Dr6xeVtWjXGL7JsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946219;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QOEfnj34xvwQmycvh+js8U5GZiCs7hc1S3E4o6Hw/R0=;
	b=y0NE0MOWWXbAFaUclTUPCuO9OQWnNUtWkdsG6VtEXRJgOfHiwMXGvVpWNQz6cffDkP1F
	 vhyxaOHXINc+zdIEKXUMvt19RAGVEcc1iIXOtByLnZrMC5PYQztLniBlaYOPagjwPT37E
	 fT9T1evLaBSdu60dscZfqPKNN7hITy8c4F/YMpe4AGQqVxNb0k9v0kKWPWvbeh5jWmuGB
	 zJWUsuZ521oDEta9V3mvr0mvROfE177Lp4evt6xJkhyaPLRaNClYL1r8KCKYlSFWiFbUw
	 u+H9GOWlbdkbEHgLGjmZh9adS/Xn0Q6+9tnP9j7dSep9jTucPudNJdeOs6waLZUruKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CDdAPX+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946F5606A331
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CDdAPX+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3621F0092B;
	Thu, 10 Dec 2026 23:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946219;
	bh=QOEfnj34xvwQmycvh+js8U5GZiCs7hc1S3E4o6Hw/R0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=CDdAPX+YZu4BWA3U8zj3uUUirXlI2X47OO2hrZXFEvtdk8XtP3xFosNEXp9kpwDAb
	 MO74CXVrC7qPz3RZx63QIif5dNDnnNoZEkGafC9FyPEAQRA1C2SH0+T9HNsG1XUSlI
	 chGrhbWU0O/H8Ap64hywB5VqMP4Ck+WXxImg6G/w=
Date: Thu, 10 Dec 2026 15:43:38 -0800
To: mm-commits@vger.kernel.org,minchan@kernel.org,senozhatsky@chromium.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <80d88d3679dd0b67afe634562e1520aac6686a91.1795061575.git.senozhatsky@chromium.org>
References: <80d88d3679dd0b67afe634562e1520aac6686a91.1795061575.git.senozhatsky@chromium.org>
Subject: [merged mm-nonmm-stable] zram-use-spdx-license-identifier.patch removed from -mm tree
Message-Id: <20261210234339.5E3621F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: use SPDX license identifier
has been removed from the -mm tree.  Its filename was
     zram-use-spdx-license-identifier.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: use SPDX license identifier
Date: Thu, 19 Nov 2026 13:13:52 +0900

Replace the license text with the matching SPDX identifier, (GPL-2.0-only
OR BSD-3-Clause).  The copyright notices stay as they are.

Link: https://patch.msgid.link/80d88d3679dd0b67afe634562e1520aac6686a91.1795061575.git.senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>

 drivers/block/zram/zram_drv.c |    8 +-------
 drivers/block/zram/zram_drv.h |    8 +-------
 2 files changed, 2 insertions(+), 14 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-use-spdx-license-identifier
+++ a/drivers/block/zram/zram_drv.c
@@ -1,15 +1,9 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause)
 /*
  * Compressed RAM block device
  *
  * Copyright (C) 2008, 2009, 2010  Nitin Gupta
  *               2012, 2013 Minchan Kim
- *
- * This code is released using a dual license strategy: BSD/GPL
- * You can choose the licence that better fits your requirements.
- *
- * Released under the terms of 3-clause BSD License
- * Released under the terms of GNU General Public License Version 2.0
- *
  */
 
 #define pr_fmt(fmt) "zram: " fmt
--- a/drivers/block/zram/zram_drv.h~zram-use-spdx-license-identifier
+++ a/drivers/block/zram/zram_drv.h
@@ -1,15 +1,9 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause) */
 /*
  * Compressed RAM block device
  *
  * Copyright (C) 2008, 2009, 2010  Nitin Gupta
  *               2012, 2013 Minchan Kim
- *
- * This code is released using a dual license strategy: BSD/GPL
- * You can choose the licence that better fits your requirements.
- *
- * Released under the terms of 3-clause BSD License
- * Released under the terms of GNU General Public License Version 2.0
- *
  */
 
 #ifndef _ZRAM_DRV_H_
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

