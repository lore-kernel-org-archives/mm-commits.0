Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210212;
	b=CRO3Iui7svupj2H7ZWT5aisa7x63oQH9879gVxaJE9clCO+ne5OIUov/ASfdWIkO0M9i
	 1Ng2gm3ci/G2Tx/V6oLLWMpEf5EHA7fkLM7g41McC8q52gy4OKsRyJkOTm8eWqoiW/Vfo
	 8gTdkC83VLbkp1qJbCmNqSC86RGbQ9sjnLen6oaM5E732k9nGLj6mzhsvQoJttJL0rcFe
	 rRZWO6sgpD/ypxJSUxurJBfMKHNovM1JMF7HDgmwNND7VPeCNVelncHIUSl0WS+t9bGuS
	 HGnNV0wVGdl6ks8pSRMvj3hsuoGk95lVbETOuNY3sK0x28b56uZpqyM2UkKSRPjJpXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210212;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=5awu+2/B5GHaRuJFKiAhhqBZHOGpgLKywe9zvL5OFFk=;
	b=PmdsOUipLIpT100xhFMtA+HEiAAY2aXZElaHjeW1SmIwuF/WTMC6uCK/OY5C4wTXl19S
	 4qcUCQZMHDg/fUiPNGnfsvEVbtS0gX2oOSHw+UtZhJmRRX6geXFB4Js4Jzd9ZPKipgTLo
	 rwt3l/LaTV/hDH9RvFUfwfGCq3ywJ75V1VXMMaTDZ8fOQp97Vj/uAEemDYumIwIMt/WvW
	 MhJmjpTPGPaA8cZwlPyY7HNSEMxoPW5bwvEd0ZLOYr8QsuHeWDG6To4N29ocBDtH/XeUy
	 5sLn8SvhVApRsbKGjhHpVcEQQhcQAOhEbMwAC946VZP1XXnxapekzW9oZsB++6VfKIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fK5GGHtx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F499606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 01:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fK5GGHtx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74AC21F00936;
	Mon, 14 Dec 2026 01:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797210211;
	bh=5awu+2/B5GHaRuJFKiAhhqBZHOGpgLKywe9zvL5OFFk=;
	h=Date:To:From:Subject;
	b=fK5GGHtxD8RXz/DtU3/bhE4EeRI71z8D+TEfMCSyYINQ3GZPiKiKCTOXkWe5W8u8x
	 wVlu/VYIY5nB0JphUmIeHiMBMaS3SSQWsCufQMzB4/KlSGXiXrMX86fyETS/7t1mPK
	 CFrq+wSTNIrYmooyqHMcLfHULvnoUe1XOILIvBGQ=
Date: Sun, 13 Dec 2026 17:03:31 -0800
To: mm-commits@vger.kernel.org,songhh06101@gmail.com,manfred@colorfullife.com,
	dave@stgolabs.net,z2ad0nam@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + ipc-sem-recheck-access-of-sleeping-semops-after-ipc_set.patch added to mm-nonmm-unstable branch
Message-Id: <20261214010331.74AC21F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ipc/sem: recheck access of sleeping semops after IPC_SET
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ipc-sem-recheck-access-of-sleeping-semops-after-ipc_set.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ipc-sem-recheck-access-of-sleeping-semops-after-ipc_set.patch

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
From: Sanghyun Park <z2ad0nam@gmail.com>
Subject: ipc/sem: recheck access of sleeping semops after IPC_SET
Date: Sun, 6 Dec 2026 21:14:03 +0900

semctl(IPC_SET) only updates the permissions of a semaphore set.  An
operation that is already sleeping in semtimedop() stays queued, and
update_queue() later performs it on behalf of its task without checking
that task's access again.  A task whose alter access was revoked can
therefore still change the semaphore values once someone else makes its
operation possible.

For example, with a set created with mode 0666 and value 0, a task with
another uid blocks in semop(-1); the owner then sets mode 0600 and does
semop(+1).  A new semop() from the other uid now fails with EACCES, but
the sleeping one is performed: it returns 0 and the value stays 0.

This is the semaphore counterpart of commit c24a7b1e6914 ("ipc/msg: keep
expelled receivers from taking new messages").  Do what IPC_SET does for
msgrcv() waiters: take every pending operation off the queues and wake its
task with an internal status that makes semtimedop() start over from the
permission check.  Tasks that still have access go back to sleep and
behave as before; tasks that lost it get -EACCES.

semtimedop() checks access before taking the lock, so IPC_SET can also
revoke it after that check and before the operation is queued, where
sem_requeue_all() cannot see it.  Check again once the lock is held, as
commit 3c19a3c827f1 ("ipc/msg: serialize receive permission checks with
IPC_SET") does for msgrcv().

Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Hyunho Song <songhh06101@gmail.com>
Cc: Manfred Spraul <manfred@colorfullife.com>

 ipc/sem.c |   62 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

--- a/ipc/sem.c~ipc-sem-recheck-access-of-sleeping-semops-after-ipc_set
+++ a/ipc/sem.c
@@ -823,6 +823,47 @@ static void unlink_queue(struct sem_arra
 		sma->complex_count--;
 }
 
+/*
+ * Status for a sleeping semtimedop() that must start over from the
+ * permission check. It is positive so that it cannot clash with an
+ * errno and is never returned to user space.
+ */
+#define SEM_QUEUE_RETRY		1
+
+/*
+ * IPC_SET may have revoked the access of tasks sleeping in semtimedop().
+ * Take every pending operation off the queues and let its task retry from
+ * the permission check, so that an operation is not performed later on
+ * behalf of a task that may no longer alter or read the array. IPC_SET
+ * does the same for msgrcv() waiters.
+ */
+static void sem_requeue_all(struct sem_array *sma, struct wake_q_head *wake_q)
+{
+	struct sem_queue *q, *tq;
+	int i;
+
+	list_for_each_entry_safe(q, tq, &sma->pending_const, list) {
+		unlink_queue(sma, q);
+		wake_up_sem_queue_prepare(q, SEM_QUEUE_RETRY, wake_q);
+	}
+	list_for_each_entry_safe(q, tq, &sma->pending_alter, list) {
+		unlink_queue(sma, q);
+		wake_up_sem_queue_prepare(q, SEM_QUEUE_RETRY, wake_q);
+	}
+	for (i = 0; i < sma->sem_nsems; i++) {
+		struct sem *sem = &sma->sems[i];
+
+		list_for_each_entry_safe(q, tq, &sem->pending_const, list) {
+			unlink_queue(sma, q);
+			wake_up_sem_queue_prepare(q, SEM_QUEUE_RETRY, wake_q);
+		}
+		list_for_each_entry_safe(q, tq, &sem->pending_alter, list) {
+			unlink_queue(sma, q);
+			wake_up_sem_queue_prepare(q, SEM_QUEUE_RETRY, wake_q);
+		}
+	}
+}
+
 /** check_restart(sma, q)
  * @sma: semaphore array
  * @q: the operation that just completed
@@ -1622,6 +1663,7 @@ static int semctl_down(struct ipc_namesp
 	struct sem_array *sma;
 	int err;
 	struct kern_ipc_perm *ipcp;
+	DEFINE_WAKE_Q(wake_q);
 
 	down_write(&sem_ids(ns).rwsem);
 	rcu_read_lock();
@@ -1651,6 +1693,7 @@ static int semctl_down(struct ipc_namesp
 		if (err)
 			goto out_unlock0;
 		sma->sem_ctime = ktime_get_real_seconds();
+		sem_requeue_all(sma, &wake_q);
 		break;
 	default:
 		err = -EINVAL;
@@ -1663,6 +1706,7 @@ out_unlock1:
 	rcu_read_unlock();
 out_up:
 	up_write(&sem_ids(ns).rwsem);
+	wake_up_q(&wake_q);
 	return err;
 }
 
@@ -2050,6 +2094,7 @@ long __do_semtimedop(int semid, struct s
 		}
 	}
 
+retry:
 	if (undos) {
 		/* On success, find_alloc_undo takes the rcu_read_lock */
 		un = find_alloc_undo(ns, semid);
@@ -2109,6 +2154,16 @@ long __do_semtimedop(int semid, struct s
 	if (un && un->semid == -1)
 		goto out_unlock;
 
+	/*
+	 * IPC_SET may have revoked our access after the check above. It
+	 * holds the global lock, so checking again here serializes with it:
+	 * either we see the new permissions, or our operation is queued
+	 * before IPC_SET runs and sem_requeue_all() makes us retry.
+	 */
+	error = -EACCES;
+	if (ipcperms(ns, &sma->sem_perm, alter ? S_IWUGO : S_IRUGO))
+		goto out_unlock;
+
 	queue.sops = sops;
 	queue.nsops = nsops;
 	queue.undo = un;
@@ -2201,6 +2256,8 @@ long __do_semtimedop(int semid, struct s
 			/* see SEM_BARRIER_2 for purpose/pairing */
 			smp_acquire__after_ctrl_dep();
 			rcu_read_unlock();
+			if (error == SEM_QUEUE_RETRY)
+				goto retry;
 			goto out;
 		}
 
@@ -2218,6 +2275,11 @@ long __do_semtimedop(int semid, struct s
 		 * If queue.status != -EINTR we are woken up by another process.
 		 * Leave without unlink_queue(), but with sem_unlock().
 		 */
+		if (error == SEM_QUEUE_RETRY) {
+			sem_unlock(sma, locknum);
+			rcu_read_unlock();
+			goto retry;
+		}
 		if (error != -EINTR)
 			goto out_unlock;
 
_

Patches currently in -mm which might be from z2ad0nam@gmail.com are

ipc-sem-recheck-access-of-sleeping-semops-after-ipc_set.patch

