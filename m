Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946207;
	b=xN78St9iEhs8YMUGidaGEFqrtZdQ6UzVYls7gG0iMT85YHvg5t3vHGw4g4yKu4hxg+/F
	 qrOd41dd58cJs7Uep3PvXVkCarDIPdpTCyw7XWpMx/dR920OUL1VzYfTez/RcJYm9R+rO
	 qr6BaQK90nqaqO74OXnSPPP9Y/JclGbWSvr9lsvaknMLioFhzadI4oVBV+ExUuiibkJ6z
	 QeU6fZ4ztz7Ljq0/CsDixbtet4cRumHj7Hr/UUxi3CQ32cZzqKi+1vRsZD+UiYzuwmQDp
	 cCYX9eMNy5FaqAsABYq7yN80bi0+C92LNuom+kaHCfc/5NUAI3XCjkBLTHovFvyZxIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946207;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=i0dky0n74PvfzzPZg9cS+PuZ8aO6aBr3uV15/vDa1UM=;
	b=3Ig+lvSO+ByUMQnK6VZdBo4hEAf4HexKwihQo5FmSvsISWj/UlDdlaqutp8tTpZpTlKR
	 wZLxHrPhPekr8W7ZsNq9sW4NkOVRO9QTL+ZvJz9RFMHVz071rwi3+mwpf88s9gXzyjbUe
	 x2BhSXqRo1S0AfTYP9TIP71XI0AfeOawEcyZ4kMFUzSPL08n1aXs4s8raL+vOCUG1vVw5
	 FIcU9HPCvNGYhMC0P78ZvdYp6HVy8qlASk8PEFjn0IdwaikbeYM2DshDEIUpwaP07CZib
	 yGCI+cV0uSTc3SUBHzBz1igqILBmQ46BnupybKLsdzgXop9OwsE4g6AqCwMvXP2UZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tPCPLvMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D2A606A339
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tPCPLvMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807081F0092B;
	Thu, 10 Dec 2026 23:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946207;
	bh=i0dky0n74PvfzzPZg9cS+PuZ8aO6aBr3uV15/vDa1UM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=tPCPLvMyj5+kmd7e+Mc4lS/f2Qt1Ha8pcIt/2ibwGETiGjgkkLfXSHqJaQNxhV0N/
	 v6y+6P4E7AsXSY/T1tGpevGfHcKeIcu4kHXJ8Kz+hQENeaNiaSlSahTRJK8LK2ybhx
	 6DaalZ9fkbvYROo/WrOaqXRQigm6yM7As/eThITs=
Date: Thu, 10 Dec 2026 15:43:27 -0800
To: mm-commits@vger.kernel.org,dmonakhov@openvz.org,axboe@kernel.dk,
	akinobu.mita@gmail.com,ekffu200098@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116161613.3663822-1-ekffu200098@gmail.com>
References: <20261116161613.3663822-1-ekffu200098@gmail.com>
Subject: [merged mm-nonmm-stable] fault-inject-fix-wrong-unit-of-verbose_ratelimit_interval_ms.patch removed from -mm tree
Message-Id: <20261210234327.807081F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fault-inject: fix wrong unit of verbose_ratelimit_interval_ms
has been removed from the -mm tree.  Its filename was
     fault-inject-fix-wrong-unit-of-verbose_ratelimit_interval_ms.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Subject: fault-inject: fix wrong unit of verbose_ratelimit_interval_ms
Date: Tue, 17 Nov 2026 01:16:12 +0900

The interval of ratelimit_state is in jiffies.  But
verbose_ratelimit_interval_ms is read and written without converting the
interval, so the value is in milliseconds only if HZ is 1000.

If HZ is 250, writing 1000 sets the interval to 4 seconds.

So use jiffies_to_msecs() and msecs_to_jiffies() when reading and writing.
Also clamp values which are too large for the interval.

Link: https://patch.msgid.link/20261116161613.3663822-1-ekffu200098@gmail.com
Fixes: 6adc4a22f20b ("fault-inject: add ratelimit option")
Fixes: 4668c7a2940d ("fault-inject: allow configuration via configfs")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Akinobu Mita <akinobu.mita@gmail.com>
Cc: Dmitry Monakhov <dmonakhov@openvz.org>
Cc: Jens Axboe <axboe@kernel.dk>

 lib/fault-inject.c |   58 ++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 54 insertions(+), 4 deletions(-)

--- a/lib/fault-inject.c~fault-inject-fix-wrong-unit-of-verbose_ratelimit_interval_ms
+++ a/lib/fault-inject.c
@@ -199,6 +199,8 @@ bool should_fail(struct fault_attr *attr
 }
 EXPORT_SYMBOL_GPL(should_fail);
 
+#define FAULT_RATELIMIT_INTERVAL_MAX_MS	(INT_MAX / DIV_ROUND_UP(HZ, MSEC_PER_SEC))
+
 #ifdef CONFIG_FAULT_INJECTION_DEBUG_FS
 
 static int debugfs_ul_set(void *data, u64 val)
@@ -221,6 +223,29 @@ static void debugfs_create_ul(const char
 	debugfs_create_file(name, mode, parent, value, &fops_ul);
 }
 
+static int debugfs_ratelimit_interval_set(void *data, u64 val)
+{
+	val = min_t(u64, val, FAULT_RATELIMIT_INTERVAL_MAX_MS);
+	*(int *)data = msecs_to_jiffies(val);
+
+	return 0;
+}
+
+static int debugfs_ratelimit_interval_get(void *data, u64 *val)
+{
+	*val = jiffies_to_msecs(*(int *)data);
+	return 0;
+}
+
+DEFINE_SIMPLE_ATTRIBUTE(fops_ratelimit_interval, debugfs_ratelimit_interval_get,
+			debugfs_ratelimit_interval_set, "%llu\n");
+
+static void debugfs_create_ratelimit_interval(const char *name, umode_t mode,
+					      struct dentry *parent, int *value)
+{
+	debugfs_create_file(name, mode, parent, value, &fops_ratelimit_interval);
+}
+
 #ifdef CONFIG_FAULT_INJECTION_STACKTRACE_FILTER
 
 static int debugfs_stacktrace_depth_set(void *data, u64 val)
@@ -260,8 +285,8 @@ struct dentry *fault_create_debugfs_attr
 	debugfs_create_atomic_t("times", mode, dir, &attr->times);
 	debugfs_create_atomic_t("space", mode, dir, &attr->space);
 	debugfs_create_ul("verbose", mode, dir, &attr->verbose);
-	debugfs_create_u32("verbose_ratelimit_interval_ms", mode, dir,
-			   &attr->ratelimit_state.interval);
+	debugfs_create_ratelimit_interval("verbose_ratelimit_interval_ms", mode,
+					  dir, &attr->ratelimit_state.interval);
 	debugfs_create_u32("verbose_ratelimit_burst", mode, dir,
 			   &attr->ratelimit_state.burst);
 	debugfs_create_bool("task-filter", mode, dir, &attr->task_filter);
@@ -394,12 +419,37 @@ FAULT_CONFIGFS_ATTR(interval, ulong);
 FAULT_CONFIGFS_ATTR(times, atomic_t);
 FAULT_CONFIGFS_ATTR(space, atomic_t);
 FAULT_CONFIGFS_ATTR(verbose, ulong);
-FAULT_CONFIGFS_ATTR_NAMED(ratelimit_interval, "verbose_ratelimit_interval_ms",
-		ratelimit_state.interval, uint);
 FAULT_CONFIGFS_ATTR_NAMED(ratelimit_burst, "verbose_ratelimit_burst",
 		ratelimit_state.burst, uint);
 FAULT_CONFIGFS_ATTR_NAMED(task_filter, "task-filter", task_filter, bool);
 
+static ssize_t fault_ratelimit_interval_show(struct config_item *item, char *page)
+{
+	struct fault_config *config = to_fault_config(item);
+	unsigned int msecs = jiffies_to_msecs(config->attr.ratelimit_state.interval);
+
+	return fault_uint_attr_show(msecs, page);
+}
+
+static ssize_t fault_ratelimit_interval_store(struct config_item *item, const char *page,
+		size_t count)
+{
+	struct fault_config *config = to_fault_config(item);
+	unsigned int msecs;
+	int result;
+
+	result = kstrtouint(page, 0, &msecs);
+	if (result < 0)
+		return result;
+
+	msecs = min_t(unsigned int, msecs, FAULT_RATELIMIT_INTERVAL_MAX_MS);
+	config->attr.ratelimit_state.interval = msecs_to_jiffies(msecs);
+
+	return count;
+}
+
+CONFIGFS_ATTR_NAMED(fault_, ratelimit_interval, "verbose_ratelimit_interval_ms");
+
 #ifdef CONFIG_FAULT_INJECTION_STACKTRACE_FILTER
 
 static ssize_t fault_stacktrace_depth_show(struct config_item *item, char *page)
_

Patches currently in -mm which might be from ekffu200098@gmail.com are


