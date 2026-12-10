Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942523;
	b=b2BDSn4Z1FLG910bxwFkVQ9875MoXDKFiV2GqlTSCXLV6qDnw5IlWktx8JAQoX6ruxlq
	 gjgrm1jpCy3YRA0CW3gSQpzAtHxicHrYJpi4T6eopajgT3mW1908uj2N2e3T6ZKO3rroZ
	 Rr0ldHgHmpm30kgk+k9g+4SEQ7eXKMiAj4oXbKLsHgMRB3XJe8+AUxTM5TJ4o/c/HUgwY
	 S9O+0+jRl9yHUqnUvykX0b71knvMSa2c0RFXQZTwPuu2wQLaMMlbHIdnNE8JRnnipPHKQ
	 tqEe2/zfdFiFYV9Td+GIBbXQ0sH0PNVgz5QoO8xlzc/9qkiA60p/OTzTZWuteFZDAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942523;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EX00dnY2bBSFHCBL6JSF0dAHSk3oTRLhR15a9FaCyII=;
	b=DihAp7lCa2oqHQbZI4+HE9BA/cZWVnW949zC+gTu1D2awAyfzqipBxjq4OHxV04kXoAA
	 IQ8dYlOy4Kxp7gSuyRVylFtalHOeRzbGXxqjabt+4eSw/bzYbrizOV190uEitAxJMvH1m
	 mpbJk+3HX7E/7t51KwLSW/wcaQFPvONflWlgH3K52lU6RnjrAyQRXgdDoKIkWQnw5hLXB
	 7I/Dbha1Bkl2UnJDas3dOTxo+LbBfQc+raPegFuS1nGZiE9awoYpVu9u3pw76s+WQeExi
	 z4Ondydh/VRyJCm+6Btz67oghJTAyefOtHUPHR6Hxo7gDX6Mw+pGWX7ohztSmS9yRnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=t+EQWkUX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B084606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=t+EQWkUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350971F0092B;
	Thu, 10 Dec 2026 22:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942523;
	bh=EX00dnY2bBSFHCBL6JSF0dAHSk3oTRLhR15a9FaCyII=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=t+EQWkUXRhzuRaAvbPMXvEeQYgaQgtxKsZHmdKiOdWSkv7kY+xG1WY3QWecGwP3G6
	 5nN/bHZYeefw9wbi0XM/kZnL2LeEocNcP4uMLop2NiAiaIPOYvS1h1of3hX41kgsWT
	 dzqYLpfdlPPGegRVRo3+A3hiPLzu3qVNzr0cHfKI=
Date: Thu, 10 Dec 2026 14:42:02 -0800
To: mm-commits@vger.kernel.org,urezki@gmail.com,jianhuizzzzz@gmail.com,
	jonaszhou-oc@zhaoxin.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20260825104659.100134-1-jonaszhou-oc@zhaoxin.com>
References: <20260825104659.100134-1-jonaszhou-oc@zhaoxin.com>
Subject: [merged mm-stable] mm-vmalloc-avoid-false-sharing-with-drain_vmap_work.patch removed from -mm tree
Message-Id: <20261210224203.350971F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmalloc: avoid false sharing with drain_vmap_work
has been removed from the -mm tree.  Its filename was
     mm-vmalloc-avoid-false-sharing-with-drain_vmap_work.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: JonasZhou <jonaszhou-oc@zhaoxin.com>
Subject: mm/vmalloc: avoid false sharing with drain_vmap_work
Date: Tue, 25 Aug 2026 18:46:59 +0800

free_vmap_area_noflush() queues drain_vmap_work after the number of lazily
freed pages exceeds lazy_max_pages().  Until the worker purges those
pages, concurrent frees keep calling schedule_work().  Even if the work is
already pending, queue_work_on() performs a locked test_and_set_bit() on
the pending bit in the work item.

On the tested x86-64 build, drain_vmap_work and vmap_nodes occupy the same
64-byte cache line.  The work item starts at offset 0 and the vmap_nodes
pointer at offset 32.  The latter is read by vmap allocation and free
paths, so updates to the work item invalidate a cache line read by all
CPUs.

Put drain_vmap_work in the cacheline-aligned data section.  Tests were run
on Linux 7.2.

On a two-socket Intel Xeon Silver 4208 system using 16 workers, the
runtimes of vmalloc.fix_align, vmalloc.fix_size, and
vmalloc.no_block_alloc decreased by 12.61%, 5.78%, and 6.87%,
respectively.  HITM samples for the affected cache line and total HITM
samples decreased by 96.55% and 13.36%, respectively.

Link: https://patch.msgid.link/20260825104659.100134-1-jonaszhou-oc@zhaoxin.com
Signed-off-by: JonasZhou <jonaszhou-oc@zhaoxin.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Cc: <jianhuizzzzz@gmail.com>

 mm/vmalloc.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/mm/vmalloc.c~mm-vmalloc-avoid-false-sharing-with-drain_vmap_work
+++ a/mm/vmalloc.c
@@ -1127,7 +1127,12 @@ RB_DECLARE_CALLBACKS_MAX(static, free_vm
 static void reclaim_and_purge_vmap_areas(void);
 static BLOCKING_NOTIFIER_HEAD(vmap_notify_list);
 static void drain_vmap_area_work(struct work_struct *work);
-static DECLARE_WORK(drain_vmap_work, drain_vmap_area_work);
+/*
+ * Keep the work item, whose pending bit is updated by freeing CPUs,
+ * away from vmap metadata read by allocation and free paths.
+ */
+static __cacheline_aligned_in_smp
+DECLARE_WORK(drain_vmap_work, drain_vmap_area_work);
 static struct workqueue_struct *drain_vmap_helpers_wq;
 static struct workqueue_struct *drain_vmap_wq;
 
_

Patches currently in -mm which might be from jonaszhou-oc@zhaoxin.com are


