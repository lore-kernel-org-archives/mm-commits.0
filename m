Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946176;
	b=zPTi7p9V2JwYewaDtYLfINsYlnRHz4R7fjvV/CAS/e5IotyRmRAIX+YmHt5sB2u9sUOl
	 8Q0JFlKu0c/nHkg8qBAnM99lbhfL9XHHL8VmmHQ1jiy/2MXslPS/o8Qp9rY4routZVnpZ
	 6h0Ov6aDpQu22LbGprozWb2SVlRNxSDfc7pAPNCb8ZilYKSu7Wzx8OykpbD9IIwtoHKQr
	 vF7bBI5Y4iYsVty9LAXMWbkKcWUiE/SSEom6r2IeNSler+MdLqZQFr4zi30B6BFxXTkhs
	 u9fENgdUiV50uqB3M/AcqiaZgEx0g+6JB/zcRP1w6GuncUDvjeuSg633bjHyR42hrKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946176;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=oWDXLIfMRi/mTKsjceTi7ZnilvnvF1BD1jH/G/iwiZk=;
	b=sVHk3HAkggAAWGwOikzoPRpdJ5NeSqp/vJl8pNyVwVXzvnBgqTB3knKpUu1vvqxp58o5
	 6glGFa7/K4yGSJASnBk02h//7lgMl/3Ttroaoq3rXHuKJs3+teEe9Uc5kR596wfwFbUA3
	 74CMmEmVm2G6DeH++97xcsqZd+/z+F0YUHYdRdRl43TSPgSUKSNELOfhZyTfugD9XUIcG
	 1bcO9OjdBoJLya35V1JiT+yBgrduQkm7sbIeDjGt/QMdbPnSU5AsvYG+3grGIuouMfG8A
	 ruPa8HkDdvEAxnEyiH8zgvY6EIcAgvSAeXY4qhZm5zxzfUWEBEyCSZgB8qu6zLW13VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SWfuzF0x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0A1606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SWfuzF0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296F91F0092B;
	Thu, 10 Dec 2026 23:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946176;
	bh=oWDXLIfMRi/mTKsjceTi7ZnilvnvF1BD1jH/G/iwiZk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=SWfuzF0xWWlCKeiEYXUV7NkEkE7uLB2MrCjt5IBKqUba8Qsy3uR2F6SnZGAoqQLxH
	 lTCKMSS/4KO6AkSwQVdV+suituikRs4RwcyEuZDtNHmeC6sL/hU+61BwYHhuMPC9Jn
	 6neCvL/cYbjJPiH9kmrYSj4EwAHqmwsG6UIaoPhg=
Date: Thu, 10 Dec 2026 15:42:55 -0800
To: mm-commits@vger.kernel.org,akpm@linux-foundation.org,
	akinobu.mita@gmail.com,ekffu200098@gmail.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261112144636.840042-1-ekffu200098@gmail.com>
References: <20261112144636.840042-1-ekffu200098@gmail.com>
Subject: [merged mm-nonmm-stable] fault-inject-use-a-shared-initialization-helper-for-the-random-state.patch removed from -mm tree
Message-Id: <20261210234256.296F91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fault-inject: use a shared initialization helper for the random state
has been removed from the -mm tree.  Its filename was
     fault-inject-use-a-shared-initialization-helper-for-the-random-state.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Subject: fault-inject: use a shared initialization helper for the random state
Date: Thu, 12 Nov 2026 23:46:34 +0900

fault_rnd_state can be seeded from setup_fault_attr(),
fault_create_debugfs_attr() and fault_config_init(), and each of them uses
its own guard.  Configuring fault injection in more than one way leads to
useless reseeding.

To prevent this, use a shared initialization helper fault_random_init()
in all three places. So fault_rnd_state is seeded only once per boot.

Link: https://patch.msgid.link/20261112144636.840042-1-ekffu200098@gmail.com
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Akinobu Mita <akinobu.mita@gmail.com>

 lib/fault-inject.c |   25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

--- a/lib/fault-inject.c~fault-inject-use-a-shared-initialization-helper-for-the-random-state
+++ a/lib/fault-inject.c
@@ -1,7 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #include <linux/kernel.h>
 #include <linux/init.h>
-#include <linux/once_lite.h>
 #include <linux/prandom.h>
 #include <linux/debugfs.h>
 #include <linux/sched.h>
@@ -13,12 +12,25 @@
 #include <linux/interrupt.h>
 #include <linux/stacktrace.h>
 #include <linux/fault-inject.h>
+#include <linux/spinlock.h>
 
 /*
  * The should_fail() functions use prandom instead of the normal Linux RNG
  * since they don't need cryptographically secure random numbers.
  */
 static DEFINE_PER_CPU(struct rnd_state, fault_rnd_state);
+static DEFINE_SPINLOCK(fault_rnd_lock);
+static bool fault_rnd_initialized;
+
+static void fault_random_init(void)
+{
+	spin_lock(&fault_rnd_lock);
+	if (!fault_rnd_initialized) {
+		prandom_seed_full_state(&fault_rnd_state);
+		fault_rnd_initialized = true;
+	}
+	spin_unlock(&fault_rnd_lock);
+}
 
 static u32 fault_prandom_u32_below_100(void)
 {
@@ -51,12 +63,7 @@ int setup_fault_attr(struct fault_attr *
 		return 0;
 	}
 
-	/*
-	 * __setup handlers run before slab and workqueues are initialized,
-	 * but prandom_init_once() calls kmalloc() and schedule_work(). So use
-	 * DO_ONCE_LITE() instead.
-	 */
-	DO_ONCE_LITE(prandom_seed_full_state, &fault_rnd_state);
+	fault_random_init();
 
 	attr->probability = probability;
 	attr->interval = interval;
@@ -246,7 +253,7 @@ struct dentry *fault_create_debugfs_attr
 	if (IS_ERR(dir))
 		return dir;
 
-	prandom_init_once(&fault_rnd_state);
+	fault_random_init();
 
 	debugfs_create_ul("probability", mode, dir, &attr->probability);
 	debugfs_create_ul("interval", mode, dir, &attr->interval);
@@ -462,7 +469,7 @@ static const struct config_item_type fau
 
 void fault_config_init(struct fault_config *config, const char *name)
 {
-	prandom_init_once(&fault_rnd_state);
+	fault_random_init();
 
 	config_group_init_type_name(&config->group, name, &fault_config_type);
 }
_

Patches currently in -mm which might be from ekffu200098@gmail.com are


