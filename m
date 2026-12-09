Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795160;
	b=gDUV6OJJhyVGu+Gllx5SJtlDSVnCmewRk7R2CRcI+nZb+n9CIKrHusDMeTOh+njhRkF7
	 14bjcJ3cVPpB7Cli9S7P6IxQsWH9rfTYvadQR7LivsLyff5p1a6q+b0p/Z+UnDvJU9TZE
	 YcqmyMYEGiYuqs4eoxVBx1HChBuFZfFRcAUYNY6f5T6TKl9W8vWJobz5YCXiML1D+YVIG
	 wHXODziZFBi7L19k9zUFrwdp7DxXQlIO4W51JzK9nayjE/rD9QKSKXR7Phl32EBIpa1NE
	 SejWKo58cpb18bwrOdZjLH5v6GnFdjC++EZFL3sI6ZURmzXhCJbaCl/nWrI+GtDGjRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795160;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZJmIDFfYC6gZTvLOdSToRyJ03AJmqJhjSmhlEEKsgM4=;
	b=KG7wN41zdT78OZ/M8vCfYjCc5Y3vG3QvUfPI2gwiX/QUcJ95X/YGIT6xZ0KbqQi1xkS+
	 f7FhElEv1TfNPc3JtYwvMpL3NOFtQMWNqR/lp77R+peCfytA/Y7Vr2GJBvmNo1gU8Jhuc
	 Yt2612NoSWA8/yqQzAN62+YuiA8gBS5eu4Qa5UHSEjd+pqFFSbxuHs3zeFiO5XuZp1v7h
	 JoZe/fd90gX0iLw3uP+8rLXi/dWeb+mvS2ssgyIGcnK8CQ9ozqavwU868DMP0h3YUmfvJ
	 7MrDgkLJMFHpkp4QQSZOYUEyNy3mpOEDMgK94dsl13LNvdEQ2zSGvYKTHo/jXI55o3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oYiFvs5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91983606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oYiFvs5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CE741F00936;
	Wed,  9 Dec 2026 05:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795160;
	bh=ZJmIDFfYC6gZTvLOdSToRyJ03AJmqJhjSmhlEEKsgM4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=oYiFvs5GymIpgKL665+QGtukh9dLeg0zlQP89IExVctKDdJ8TUnicDbeMWsCpYNKv
	 dS7zapbxT4BxvtxtwTTwJ7F8ujffZGSKlg9OvFvi/VJl+oiYQ16QIIcGafNMST51r1
	 Qyy0nRWAaubDZQF2mOEObPLMDkmb2yHN7j5QQubw=
Date: Tue, 08 Dec 2026 21:45:59 -0800
To: mm-commits@vger.kernel.org,senozhatsky@chromium.org,richardycc@google.com,
	minchan@kernel.org,bgeffon@google.com,axboe@kernel.dk,josef@toxicpanda.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <f2ac22a731e507e90217a5e9cf29c987ec24e2b0.1793333729.git.senozhatsky@chromium.org>
References: <f2ac22a731e507e90217a5e9cf29c987ec24e2b0.1793333729.git.senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-lz4-lz4hc-accept-dictionaries-of-more-than-64-kib.patch removed from -mm tree
Message-Id: <20261209054600.5CE741F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: lz4/lz4hc: accept dictionaries of more than 64 KiB
has been removed from the -mm tree.  Its filename was
     zram-lz4-lz4hc-accept-dictionaries-of-more-than-64-kib.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Josef Bacik <josef@toxicpanda.com>
Subject: zram: lz4/lz4hc: accept dictionaries of more than 64 KiB
Date: Fri, 30 Oct 2026 13:16:50 +0900

LZ4_loadDict() and LZ4_loadDictHC() only use the last 64KiB of a
dictionary and return how much they used, which the zram backends take for
an error.  Expect that instead.

Link: https://patch.msgid.link/f2ac22a731e507e90217a5e9cf29c987ec24e2b0.1793333729.git.senozhatsky@chromium.org
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/backend_lz4.c   |    4 +++-
 drivers/block/zram/backend_lz4hc.c |    4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

--- a/drivers/block/zram/backend_lz4.c~zram-lz4-lz4hc-accept-dictionaries-of-more-than-64-kib
+++ a/drivers/block/zram/backend_lz4.c
@@ -4,6 +4,7 @@
 
 #include <linux/kernel.h>
 #include <linux/lz4.h>
+#include <linux/sizes.h>
 #include <linux/vmalloc.h>
 
 #include "backend_lz4.h"
@@ -39,7 +40,8 @@ static int lz4_setup_params(struct zcomp
 		return -ENOMEM;
 
 	ret = LZ4_loadDict(dict_stream, params->dict, params->dict_sz);
-	if (ret != params->dict_sz) {
+	/* Only the last 64 KiB of a dictionary are of use */
+	if (ret != min_t(size_t, params->dict_sz, SZ_64K)) {
 		vfree(dict_stream);
 		return -EINVAL;
 	}
--- a/drivers/block/zram/backend_lz4hc.c~zram-lz4-lz4hc-accept-dictionaries-of-more-than-64-kib
+++ a/drivers/block/zram/backend_lz4hc.c
@@ -4,6 +4,7 @@
 
 #include <linux/kernel.h>
 #include <linux/lz4.h>
+#include <linux/sizes.h>
 #include <linux/vmalloc.h>
 
 #include "backend_lz4hc.h"
@@ -46,7 +47,8 @@ static int lz4hc_setup_params(struct zco
 
 	LZ4_resetStreamHC(dict_stream, params->level);
 	ret = LZ4_loadDictHC(dict_stream, params->dict, params->dict_sz);
-	if (ret != params->dict_sz) {
+	/* Only the last 64 KiB of a dictionary are of use */
+	if (ret != min_t(size_t, params->dict_sz, SZ_64K)) {
 		vfree(dict_stream);
 		return -EINVAL;
 	}
_

Patches currently in -mm which might be from josef@toxicpanda.com are

mm-hugetlb-keep-surplus-folios-when-the-pool-shrinks.patch

