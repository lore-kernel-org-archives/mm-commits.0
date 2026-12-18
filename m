Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626640;
	b=SjdWi6dS5S7MLu1bqCpV5uEy9CsnaY4DpUCHt8YfxsS3rv/yKnSqJ1D66T768Jy6+Zjq
	 eOfaRhIGukAeRJje4GKWqvlZRf1JvAW0mdVDQSl0nai31buu1E2Oa2w7VOmLSSnyJymEj
	 0l4X3fKGwqUEBIq6zays5jISP7hObw0kpm39W/HSuI0H8SDVPPQYkSPbYWUdohB7Xj5gu
	 brT/sjrXXrErPc0FbV2pBZ+kBm4bJyHConCm/M3/KWuVdpnXqXQZXfV5Tg20ynEEjBMxa
	 2EbM4ioHAPWwvVXcWxreICd6Kf3QUFQkzPyLXNRWcxoeBVbi2cgxLHy9Lf7+VhvsaDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626640;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=2vvVRBqJiQUgWtHxmsNGHDPbmNozZx1urtmTa0TEVd8=;
	b=fiO742scBavO1+BKNVKx8O3vaxrreo9ObJ1K3ieKj0fdrM/dm6FSdKmax/SMB27W0Oe0
	 uEETddjA6Jy4JfLnHw5OdrpokomxjyOqtqxhAsCan0wpMzB381OmkBT9w3H487cjSC6le
	 TPPGeMCsCb4+pEPl2ga25nFT9Rq+pD76v2ROMk5jwNnJ5KBgL64Mr8NkEypB3/VMO2LnN
	 W6OIQFUUo1+RoXHOATAoNPW1AR+cCbKC9yim6dNuIX2/rm6nLrs+unOrMBs0aQdBMccMV
	 LCxwEzTkD4S9gUOLA6Iiet3t8bO9VDWwJzGkxoX+5FSFqWUZ9PelLoAhGm7FZ9zXueQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZGJiuDxo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FA8606A6B2;
	Fri, 18 Dec 2026 20:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZGJiuDxo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FD1E1F00AE8;
	Fri, 18 Dec 2026 20:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797626640;
	bh=2vvVRBqJiQUgWtHxmsNGHDPbmNozZx1urtmTa0TEVd8=;
	h=Date:To:From:Subject;
	b=ZGJiuDxoLy+UChyrZb7WJw463JJ6QqQqjJ24bza2Fdyx2WLle3ZTXd0JT5DmGbpwa
	 Ky3wBWDkqJK7ggtIq7i20A1b/dhOxHnioDSJPL7ILPm256qCKMzlgDaMA38gNKDR+r
	 AfrA18J3/O+08wpAA/AwUNUcWaMlkwPDAAJGCrWA=
Date: Fri, 18 Dec 2026 12:43:59 -0800
To: mm-commits@vger.kernel.org,x-professor@outlook.com,stable@vger.kernel.org,
	manfred@colorfullife.com,legion@kernel.org,inanna@recursion.wtf,
	ebiederm@xmission.com,dave@stgolabs.net,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch added to mm-nonmm-unstable branch
Message-Id: <20261218204400.5FD1E1F00AE8@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ipc/sem: scan a raised semaphore's waiters once per semop()
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: ipc/sem: scan a raised semaphore's waiters once per semop()
Date: Thu, 17 Dec 2026 14:40:00 -0800

A user can make one semop() call hold a semaphore set's lock, with
preemption disabled, for many seconds.  With 2000 tasks sleeping on one
semaphore, a semop() of 100000 operations on that semaphore (a 600kB
array) spent 12.2 seconds in update_queue() on a 64-CPU x86_64 KVM guest.
A task doing semop() on another semaphore of the same set was held up for
the same 12.2 seconds.  With this patch that semop() takes 1.3ms.  In a
slower emulated guest, 300000 operations ran for 59 seconds and the
kernel reported

	watchdog: BUG: soft lockup - CPU#2 stuck for 26s! [semtest:67]

The user has to be root in a user namespace which owns an IPC namespace.
Where unprivileged user namespaces are allowed, any local user gets that
with "unshare -Ur -i", and rootless container tools set things up the same
way.  Ubuntu's default AppArmor policy lets only selected programs create
user namespaces, so there it takes one of those programs.

After a semop() which changed the set, do_smart_update() calls
update_queue() for each operation which raised a semaphore, and
update_queue() walks all the tasks which sleep on that semaphore.  If many
operations name the same semaphore, only the first walk can wake anything:
the tasks on a semaphore's own queue wait to decrement that semaphore and
nothing else, so nothing raises it in between.  With N such operations and
W sleepers that is N * W calls to perform_atomic_semop() under sem_lock().

N is limited by SEMOPM in kernel.sem, 500 by default.  But since
commit 50ec499b9a43 ("sysctl: allow change system v ipc sysctls inside
ipc namespace") the owner of an IPC namespace can raise SEMOPM as far as
INT_MAX.

Mark a semaphore when do_smart_update() has scanned its queue, skip it for
the rest of that semop() and clear the marks afterwards.  The mark fits a
hole in struct sem, which stays at 64 bytes on x86_64.  Like semval, it is
only touched under the semaphore's lock or the array lock.

The cost is the second loop, which clears the marks: a large semop() on
distinct semaphores, which never rescanned anything, is 5 to 12% slower,
about 1ns per operation.  Small semop() calls are unaffected.

perform_atomic_semop() and do_smart_wakeup_zero() still look at each
operation with the lock held, so the hold time remains linear in SEMOPM.

Fixes: 50ec499b9a43 ("sysctl: allow change system v ipc sysctls inside ipc namespace")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Inanna Malick <inanna@recursion.wtf>
Reviewed-by: Inanna Malick <inanna@recursion.wtf>
Tested-by: Inanna Malick <inanna@recursion.wtf>
Cc: Alexey Gladkov <legion@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Eric W. Biederman <ebiederm@xmission.com>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: Yingjie Wang <x-professor@outlook.com>
Cc: <stable@vger.kernel.org>
---
Tested on a 64-CPU x86_64 KVM guest, CPUs pinned, host governor
"performance".  Before and after, one .config.  Median (range):

                                     before                after
  semop() of nsops ops alternately +1 and -1 on one semaphore
  with W sleepers, ms per semop():
    W=1000 nsops=10000         198 (183-203)        0.19 (0.19-0.23)
    W=2000 nsops=100000      12199 (11719-12462)    1.3 (1.1-1.4)
  semop() of nsops raises then lowers on distinct semaphores of a
  set of nsems, no sleepers, us per semop():
    nsems=32000 nsops=64      0.76 (0.74-0.79)     0.80 (0.79-0.84)
    nsems=32000 nsops=600     5.49 (5.41-5.54)     6.09 (5.90-6.13)
    nsems=32000 nsops=32000    279 (278-280)        312 (310-313)
    nsems=64 nsops=64         0.74 (0.74-0.75)     0.78 (0.78-0.80)
  stress-ng --sem-sysv 64, ops/s:
                             39371 (39305-39775)  39313 (39103-39702)

A task doing semop() on another semaphore of the set waited as long as
the large semop() took.  Cycle counts follow the times.

Wakeups, on a KASAN, lockdep and slab_debug kernel, checked against a
model of the SysV rules (who wakes, who stays asleep, final values,
GETNCNT and GETZCNT, EIDRM at IPC_RMID): 13 fixed cases (up to 3000
operations on one semaphore with 24 sleepers, raises first or last, 600
distinct semaphores with duplicates, wait-for-zero sleepers, a semop()
failing at its last operation with EAGAIN, ERANGE and EFBIG, SEM_UNDO
exits, SETVAL, SETALL, a large semop() which sleeps) and 1200 random ones,
all correct.  60 seconds of 256 tasks mixing large semop() with SETVAL,
SETALL, IPC_RMID, undo exits and timed sleepers: no warning.

 ipc/sem.c |   12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

--- a/ipc/sem.c~ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop
+++ a/ipc/sem.c
@@ -103,6 +103,7 @@ struct sem {
 	 */
 	struct pid *sempid;
 	spinlock_t	lock;	/* spinlock for fine-grained semtimedop */
+	bool		scanned; /* do_smart_update() did update_queue() */
 	struct list_head pending_alter; /* pending single-sop operations */
 					/* that alter the semaphore */
 	struct list_head pending_const; /* pending single-sop operations */
@@ -1073,13 +1074,22 @@ static void do_smart_update(struct sem_a
 			 *   semaphore ops won't be able to run: If the
 			 *   previous value was too small, then the new
 			 *   value will be too small, too.
+			 *
+			 * Scan each of them once, however many operations
+			 * name it: a rescan cannot wake anyone, and it
+			 * walks all the sleepers with the array locked.
 			 */
 			for (i = 0; i < nsops; i++) {
-				if (sops[i].sem_op > 0) {
+				struct sem *sem = &sma->sems[sops[i].sem_num];
+
+				if (sops[i].sem_op > 0 && !sem->scanned) {
+					sem->scanned = true;
 					otime |= update_queue(sma,
 							      sops[i].sem_num, wake_q);
 				}
 			}
+			for (i = 0; i < nsops; i++)
+				sma->sems[sops[i].sem_num].scanned = false;
 		}
 	}
 	if (otime)
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
mm-kasan-dont-ignore-allocation-failures-when-adding-the-zero-shadow.patch
mm-huge_memory-dont-try-order-1-splits-of-anonymous-folios-from-debugfs.patch
mm-huge_memory-dont-try-unsupported-splits-of-swap-cache-folios-from-debugfs.patch
mm-ksm-keep-a-full-migrated-ksm-folios-rmap_items-on-its-stable-node.patch
mm-ksm-keep-a-migrated-ksm-folios-rmap_items-when-the-chain-allocation-fails.patch
lib-test_hmm-dont-call-memremap_pages-under-mmap_lock.patch
lib-test_hmm-take-migration_lock-when-evicting-device-pages-on-close.patch
lib-test_hmm-fix-null-dereference-when-a-thp-migration-runs-out-of-device-pages.patch
selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch
loongarch-avoid-elf32-relocation-overflow-in-debug-builds.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

