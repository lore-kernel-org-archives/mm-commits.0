Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795128;
	b=f1aoK3BPxkESKInI+PpfsyeJUYdygLX2WW/X1KgiqQKe2mYJSom4G4okS1bfx7HHxU70
	 wo7d88yabcvKlSz4XB9+AwSumPN+PLLeNwvIOHQciOhTRbpxItkrLvX2WcOnPpR8ydMTB
	 sg4abWQqbxDMdalgJuUBfVs8QP2OMPxTmgT5gq+m8MdCT9GwFvFBx1WRx3dx7zChv2Q+G
	 hWT0GDENPzUwFh98SyyUqbd3f6W/dVyFbbVDUXQydImKJpi8J7gU3+xMb3CYQJjDPh4Fc
	 wlZbNCybEA2m1T6uxnovH/MdLHg8Cz2p38pLP40SkVrN7bNSo+jyWo3dIE0nt+dTIJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795128;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=vxPcjNb7DfLgZJ1qpFpxx7JRFXW82ojbvDC+y7sOQ7c=;
	b=ILdIB9fG41bi6yBtmljehzc7/2CKnDRu2rPb5e/YY3uZKS5eO24t2Ty8aZK2YgTZPRVz
	 7nSP9ImRe6Izwg3TlfWWX1Rm4MCVIUNq+qeSnznBIJfIeO30kv3kQU0HXM4LRrq72hPSa
	 dmHU3AQVI6kVk6xGD7EHRTm66Gt9U/8vRHPqNNBFONMZLfrSpYYIBiBkTHhJlXR9kQoC1
	 91kRUEdHdN72+5VMJ8JymKcw3CwtAX1vA94LF/2DLPUSMACXHqTBAx0WRBglCglO1o5If
	 k6z/3EAu3Zd9QAD9O0vWlAriEequmlvfxF/VUH8KxZ1C9fgu3oVJPpkwWRVG46bevVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="ZEzXHD/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EE0606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZEzXHD/p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C191F0092B;
	Wed,  9 Dec 2026 05:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795127;
	bh=vxPcjNb7DfLgZJ1qpFpxx7JRFXW82ojbvDC+y7sOQ7c=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZEzXHD/p1e8ThCzR7Q4dSBweGsuPv8uJMRoU7DSdR6pCtaU4sZk2IhI31brPRVKFc
	 vljlf6DQy3dwnI4goIurJ1HjZ3p7XxyFxqxTgyCjI+DzyDTVLtGuCzLiWVJlssE9Ed
	 PfEm5ag8UAMwZoJAgKcvjpThXFxpuB43YS/8KwIY=
Date: Tue, 08 Dec 2026 21:45:27 -0800
To: mm-commits@vger.kernel.org,zhangbo56@xiaomi.com,richardycc@google.com,
	minchan@kernel.org,hdanton@sina.com,bgeffon@google.com,baohua@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261025021839.1542805-2-senozhatsky@chromium.org>
References: <20261025021839.1542805-2-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-prefix-backends-printk-s.patch removed from -mm tree
Message-Id: <20261209054527.B4C191F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: prefix backends printk-s
has been removed from the -mm tree.  Its filename was
     zram-prefix-backends-printk-s.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: prefix backends printk-s
Date: Sun, 25 Oct 2026 11:18:17 +0900

Patch series "zram: redesign zcomp and rework backends", v7.

The series has a number of memory usage optimisations and fixes that
result in savings from double digits KB to triple digits KB
per-context/per-CPU, depending on backend and its configuration.  More
details are in the corresponding commit messages.

The zcomp redesign and backend rework happen in the final five patches. 
zcomp part, basically, attempts to address the priority inversion problem,
that is seen on some setups.  In zcomp, we have always kept Read and Write
contexts together in per-CPU streams.

With preemptible zram this becomes a bit of a problem, as a higher
priority Reader can preempt a Writer, which may hold a stream lock, but
since the compression stream is locked by the preempted Writer, the Reader
gets blocked on the very same stream lock.

However, we don't have any reasons to have Read and Write contexts share
and compete for the stream, because Read (decompression) and Write
(compression) paths are completely independent, they never touch each
other's buffers.  Thus, we can split compression streams into per-CPU Read
streams and per-CPU Write streams (Barry Song), so that Readers and
Writers don't block each other anymore.

Decoupling Reads and Writes results in noticeable performance improvements
on synthetic tests.  The Reader vs Reader priority inversion is still
possible.  To attack this problem we introduce shared decompression stream
(Brian Geffon) which can be used when decompression is stateless.  There,
however, stateful backends (zstd, deflate) that cannot have shared
decompression contexts.  For those backends, we introduce a remote CPU
borrowing of idle exclusive decompression contexts, if an exclusive Reader
get preempted on current CPU.  We also now allocate a per-request (Read)
bounce buffer for linearisation of spanning zsmalloc objects, so stateless
decompression contexts do not block each other.

Reader vs Reader priority inversion tests (fg reader, average of
3 runs):

  exclusive zstd
  Metric           Base               Patched
  ----------------------------------------------------------
  Read IOPS        391k               1,064k        (+2.7x)
  Read clat max    3,208,867 us       5,881 us      (-546x)

  shared lz4
  Metric           Base               Patched
  ----------------------------------------------------------
  Read IOPS        972k               1,466k        (+50.9%)
  Read clat max    2,204,467 us       6,442 us      (-342x)

Writer vs Reader priority inversion tests (fg reader, average of
3 runs):

  lz4
  Metric           Base               Patched
  ----------------------------------------------------------
  Read IOPS        642k               1,472k        (+2.3x)
  Read clat max    2,393,767 us       5,711 us      (-419x)

Proxy execution was brought up during v6 review, so I re-ran the tests
with CONFIG_SCHED_PROXY_EXEC=y in both kernels, 21 runs per configuration
(lz4, zstd level 3, zstd level 12).  Per-patch commit messages have the
full tables.  In short: with proxy execution base catches up with patched
on IOPS in Reader vs Reader tests, and is still 26-28% behind in zstd
Writer vs Reader tests.  What proxy execution does not fix is the worst
case: out of 126 base runs (R-vs-R and W-vs-R combined), 108 had a read
stalled for over 100 ms and 47 for over 1 s.  Patched never exceeded 8.4
ms in 126 runs.  One thing to notice, Proxy execution is EXPERT-only
option; this series doesn't depend on it.

The final patch builds atop of decoupled Read and Write streams and
reworks the way secondary streams are handled.  Secondary compression
streams are only used from recompression, which is serialized by device
lock, IOW it's single-threaded.  However, we still allocated secondary
streams per-CPU (we needed to permit concurrent Reads of recompressed
objects).  Because we now have dedicated R/W streams, we can allocate a
singleton compression context (for recompression) yet still have per-CPU
decompression contexts.  This saves a notable amount of memory with some
backends and configurations (e.g.  zstd, deflate).


This patch (of 15):

Currently, zram backends prefix printk-s with their names, which may
look a little confusing, e.g. "zstd: alloc size 408128".  Prefix
backend names with "zram:" so it's clear that the message is coming
from a zram backend.

Link: https://lore.kernel.org/20261025021839.1542805-1-senozhatsky@chromium.org
Link: https://patch.msgid.link/20261025021839.1542805-2-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hillf Danton <hdanton@sina.com>

 drivers/block/zram/backend_842.c     |    2 +-
 drivers/block/zram/backend_deflate.c |    2 +-
 drivers/block/zram/backend_lz4.c     |    2 +-
 drivers/block/zram/backend_lz4hc.c   |    2 +-
 drivers/block/zram/backend_lzo.c     |    2 +-
 drivers/block/zram/backend_lzorle.c  |    2 +-
 drivers/block/zram/backend_zstd.c    |    2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

--- a/drivers/block/zram/backend_842.c~zram-prefix-backends-printk-s
+++ a/drivers/block/zram/backend_842.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
-#define pr_fmt(fmt) "842: " fmt
+#define pr_fmt(fmt) "zram: 842: " fmt
 
 #include <linux/kernel.h>
 #include <linux/slab.h>
--- a/drivers/block/zram/backend_deflate.c~zram-prefix-backends-printk-s
+++ a/drivers/block/zram/backend_deflate.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
-#define pr_fmt(fmt) "deflate: " fmt
+#define pr_fmt(fmt) "zram: deflate: " fmt
 
 #include <linux/kernel.h>
 #include <linux/slab.h>
--- a/drivers/block/zram/backend_lz4.c~zram-prefix-backends-printk-s
+++ a/drivers/block/zram/backend_lz4.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
-#define pr_fmt(fmt) "lz4: " fmt
+#define pr_fmt(fmt) "zram: lz4: " fmt
 
 #include <linux/kernel.h>
 #include <linux/lz4.h>
--- a/drivers/block/zram/backend_lz4hc.c~zram-prefix-backends-printk-s
+++ a/drivers/block/zram/backend_lz4hc.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
-#define pr_fmt(fmt) "lz4hc: " fmt
+#define pr_fmt(fmt) "zram: lz4hc: " fmt
 
 #include <linux/kernel.h>
 #include <linux/lz4.h>
--- a/drivers/block/zram/backend_lzo.c~zram-prefix-backends-printk-s
+++ a/drivers/block/zram/backend_lzo.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
-#define pr_fmt(fmt) "lzo: " fmt
+#define pr_fmt(fmt) "zram: lzo: " fmt
 
 #include <linux/kernel.h>
 #include <linux/slab.h>
--- a/drivers/block/zram/backend_lzorle.c~zram-prefix-backends-printk-s
+++ a/drivers/block/zram/backend_lzorle.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
-#define pr_fmt(fmt) "lzo-rle: " fmt
+#define pr_fmt(fmt) "zram: lzo-rle: " fmt
 
 #include <linux/kernel.h>
 #include <linux/slab.h>
--- a/drivers/block/zram/backend_zstd.c~zram-prefix-backends-printk-s
+++ a/drivers/block/zram/backend_zstd.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
-#define pr_fmt(fmt) "zstd: " fmt
+#define pr_fmt(fmt) "zram: zstd: " fmt
 
 #include <linux/kernel.h>
 #include <linux/slab.h>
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

