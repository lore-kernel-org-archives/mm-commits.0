Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794968;
	b=BFoXBu0BF8NrQjMWd61a4ulJkP8qtPqVzgnLua85f09VYaHajpv/Ww8Ndpc/VWYI05p3
	 HcU1Oz2CngnUqJBHI4gdnuxQA01Im6IaeP/ms/00qBhFnnnXeJLPpz2POXuhn97RRHwvH
	 /p1v5P2KPy2bl8gfxPoQQ6QFjDhzPi5+m9wVhLyLzsHmvtFIQ54LzhJD73RCFoavj3ROH
	 /X4JTdp1MGM4x/seXnDsZiCcELPKzprUTZQMgmNzvu6ABeyCIxi+0CfWeHEbcbG1DZqiK
	 n77o1as6UZSPoOSq9igq/9wQONHWma2NHCjTTUUm01yEsWjiJvfGEJeBMjMLz8/5EVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794968;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mTb5VGPZSMpk78Mc8Lz7kH+ltBnEHY5ABke9/miuxyA=;
	b=fdTGhO0mdgw8eHWjEyfpd1I0WCkR/zFhq5j8L6FPYWHK7/oPkEIGjIwhyeDvZRtSD2UR
	 7PvSjyy/cp0CiR+0NYhKFq21DUyUNeLuUvlZYjRkNqpsLxVfJ1MfINlyz4IFUX5zFZaBw
	 nlGsNB0GLOCE18A62ZDKEvd8TW6nd0vbREs2RTbX3HHSeKLxpQJmNQxAILcfZ+RiIDp68
	 FqWVY2Ol0Y5Z8mjtstGOEV+C8EaPJ/yZhnQgjjiWdWcf+N2AzIElPuaHHJFVWHAG90xnf
	 IR24SDgjp/lNBCpVibzE4uldaOLcFrbSL263i/BpLt2mmwRubJ681kLFCa5aX2u5XHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KW1GN9HB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65073606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KW1GN9HB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F8331F0092B;
	Wed,  9 Dec 2026 05:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794968;
	bh=mTb5VGPZSMpk78Mc8Lz7kH+ltBnEHY5ABke9/miuxyA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=KW1GN9HBCuIDYeEMxELMJu3B0Eksr8o4vwNTYAsGETiTr+JiactGp+n+lz/OT145t
	 QtwZSIUdd167iU60CMkURz0TVNZxN7h64QtaxbyguEWcJp+sdXZx82hx34XUWXxNR5
	 Bp7E8QJ6xFlEVJOJD2gTWWMpQKy1Hjjt+yfSO54Y=
Date: Tue, 08 Dec 2026 21:42:47 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,catalin.marinas@arm.com,
	leitao@debian.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261030-kmemleak-gray-drain-v2-1-3ec29a96668e@debian.org>
References: <20261030-kmemleak-gray-drain-v2-1-3ec29a96668e@debian.org>
Subject: [merged mm-stable] mm-kmemleak-scan-modified-objects-as-soon-as-they-are-grayed.patch removed from -mm tree
Message-Id: <20261209054248.2F8331F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: kmemleak: scan modified objects as soon as they are grayed
has been removed from the -mm tree.  Its filename was
     mm-kmemleak-scan-modified-objects-as-soon-as-they-are-grayed.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Breno Leitao <leitao@debian.org>
Subject: mm: kmemleak: scan modified objects as soon as they are grayed
Date: Fri, 30 Oct 2026 11:31:10 -0700

kmemleak keeps reporting the guard page of a systemd-journald thread stack
on Meta's debug kernels, even with min_unref_scans set:

  unreferenced object 0xffff88829a30ae40 (size 256):
    comm "systemd-journal", pid 961, jiffies 4294814590
    backtrace (crc 49b3881c):
      kmem_cache_alloc_noprof+0x2ee/0x630
      vm_area_dup+0x36/0x750
      __split_vma+0xef/0x7d0
      vma_modify+0x11c3/0x18a0
      vma_modify_flags+0x1ea/0x2a0
      mprotect_fixup+0x249/0x630
      do_mprotect_pkey+0x531/0x820
      __x64_sys_mprotect+0x7c/0x90

The VMA is still mapped.  It was never faulted in, so it has no anon_vma
and no file, and the only pointer to it is a slot in a maple tree leaf. 
The mm tree runs in RCU mode: every write replaces the leaf with a copy
and frees the old one after a grace period.  journald rewrites its tree
every couple of seconds, while a scan on a large debug host takes many
minutes, so the leaf kmemleak queued is freed before its turn, and the
copy that replaced it was linked after its parent had been scanned.

The pass over modified objects is meant to catch such moved references,
and the new leaf, being a new white object, does get grayed there.

But the gray list is only scanned after the whole object_list walk, and by
then that copy has been replaced and freed as well.  The confirmation scan
has no such pass, so the miss repeats round after round no matter how many
consecutive scans are required.

Scan the gray list during the walk instead, within a jiffy of an object
being grayed.  Do it from a variant of kmemleak_cond_resched(), which
already pins the current object while the RCU read lock is dropped.  The
live leaf is then read shortly after the walk reaches it, before it can be
freed.

Scanning the gray list after every grayed object made a full scan 41%
slower (1.72s -> 2.42s, arm64 guest with lockdep) when the pass grays a
million objects that do not point to each other.  Scanning it at most once
a jiffy keeps that at the baseline, leaves idle, file storm and mmap churn
workloads unchanged, and still removes the false positives at HZ=100.

I was able to come up with a reproducer that reproduces these false
positives most of the time:

https://github.com/leitao/linux/commit/1291579c487303c5ffbea2cf532649d26329c8a9

Link: https://patch.msgid.link/20261030-kmemleak-gray-drain-v2-1-3ec29a96668e@debian.org
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
Cc: David Hildenbrand <david@kernel.org>

 mm/kmemleak.c |   31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

--- a/mm/kmemleak.c~mm-kmemleak-scan-modified-objects-as-soon-as-they-are-grayed
+++ a/mm/kmemleak.c
@@ -1696,8 +1696,10 @@ static void scan_gray_list(void)
  * Conditionally call resched() in an object iteration loop while making sure
  * that the given object won't go away without RCU read lock by performing a
  * get_object() if necessaary.
+ * If @scan_gray is set, also scan the gray list while the RCU lock is dropped.
  */
-static void kmemleak_cond_resched(struct kmemleak_object *object)
+static void __kmemleak_cond_resched(struct kmemleak_object *object,
+				    bool scan_gray)
 {
 	if (!get_object(object))
 		return;	/* Try next object */
@@ -1709,6 +1711,8 @@ static void kmemleak_cond_resched(struct
 	raw_spin_unlock_irq(&kmemleak_lock);
 
 	rcu_read_unlock();
+	if (scan_gray)
+		scan_gray_list();
 	cond_resched_tasks_rcu_qs();
 	rcu_read_lock();
 
@@ -1721,6 +1725,26 @@ unlock_put:
 	put_object(object);
 }
 
+static void kmemleak_cond_resched(struct kmemleak_object *object)
+{
+	__kmemleak_cond_resched(object, false);
+}
+
+/*
+ * Scan newly grayed objects within a jiffy, not after the object_list walk:
+ * one may hold the only reference to another and be freed by then, like a
+ * maple tree node being replaced.
+ */
+static void kmemleak_resched_drain(struct kmemleak_object *object,
+				   unsigned long *last_drain)
+{
+	if (need_resched() ||
+	    (!list_empty(&gray_list) && time_after(jiffies, *last_drain))) {
+		__kmemleak_cond_resched(object, true);
+		*last_drain = jiffies;
+	}
+}
+
 /*
  * Scan all task kernel stacks, rescheduling between tasks. Each task is looked
  * up and pinned within its own RCU read-side section, so no lock is held across
@@ -1909,6 +1933,7 @@ static int scan_zone_pages(struct zone *
 static int __kmemleak_scan(bool full)
 {
 	struct kmemleak_object *object;
+	unsigned long last_drain;
 	struct zone *zone;
 	int __maybe_unused i;
 	int stop = 0;
@@ -2003,10 +2028,10 @@ scan_gray:
 	 * Check for new or unreferenced objects modified since the previous
 	 * scan and color them gray until the next scan.
 	 */
+	last_drain = jiffies;
 	rcu_read_lock();
 	list_for_each_entry_rcu(object, &object_list, object_list) {
-		if (need_resched())
-			kmemleak_cond_resched(object);
+		kmemleak_resched_drain(object, &last_drain);
 
 		/*
 		 * This is racy but we can save the overhead of lock/unlock
_

Patches currently in -mm which might be from leitao@debian.org are

mm-kmemleak-drop-kmemleak_lock-in-scan_block-when-it-is-contended.patch
ratelimit-fix-data-race-on-burst-in-___ratelimit.patch
stackdepot-dont-warn-when-the-depot-runs-out-of-pools.patch
reboot-halt-when-power-off-fails.patch

