Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946204;
	b=wekF5IEfnpVX2kAmJRHSnZbIPq3Gy6hEeNoIXZc+LKVzPdQgjgOXxI254q9WrtpyEHl2
	 PRjIRnJjJcxrwCwXiHYaPrx6MeaDRJPBbTQDJkyDZj3tls+jABMuax8HfgOSviysnhjy5
	 eQ8wnMGbf+2kM8BdFwpbyhd6F/eTzTQiQOhDMg0dLYtF1vGElUejhGsx18b83TMT/1pRz
	 DA9rpYrNwQ2PdJOaT6rGMECHhT4cFdnbo0/eZMQzGDwOCtK+Om5Mjv7Up3KyyjFlU0OtV
	 vTm2JfiNQXqODyew6arlQntce9BpDw3U7SsSocsY3Qrhk1eqp3rJFTHFDZS3wSIbaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946204;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=u9KGKY/uYwCeUroJ6PE7BF46qqe8pVy03+OdKXGyzow=;
	b=pZoz0cY1v1r4xwhPQQ/UhbrPhuurBxDTh6VFxJNI4k514WqKcl866Htc8bbtAqKQ3UAC
	 ZZ5ZkaYZzfaHb3NVIU5HAKaOnO8GxeimPoBbFeqJk9HFZckuwX9cfJSQxsmtttWHhA99e
	 9CiT7UEnO9VytgEQ5ok4xAXPK7wVMQqPm+i26SsmhJiR03Lu0JdZXaN4xePnYb4COrbUK
	 tnGHBnKq/SSsXjTqdU1eLokWh4eZ1KicEGFSYmAc+vzFscJKMbqj8bhL/p35zMtt3AX8+
	 GHBhlE/l1X6tgrb5R10ehoLOCVVxs8NGvGy4mCg5F9bhHArj5Wd8LANgIJqEQpyjTYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hUxUjrg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAEE606A31A;
	Thu, 10 Dec 2026 23:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hUxUjrg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA52C1F0092B;
	Thu, 10 Dec 2026 23:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946204;
	bh=u9KGKY/uYwCeUroJ6PE7BF46qqe8pVy03+OdKXGyzow=;
	h=Date:To:From:Subject;
	b=hUxUjrg8hm+wpxHGHwYR1pc91vZSLoHkGtc0BOljsjdZK4+iRSmGioE4NAi8adlnM
	 ojHZeDgTVPKyNGAkdQ/+rNqwrErKQDayegvtKO38B/GA3S8xUKEgFN51Mt6X3llk6F
	 zE3OJmNbU+4KDy+wJaNXJmsk73+LnEP95DP6b1+w=
Date: Thu, 10 Dec 2026 15:43:23 -0800
To: mm-commits@vger.kernel.org,vasily.averin@linux.dev,stable@vger.kernel.org,
	shakeel.butt@linux.dev,mkoutny@suse.com,mhocko@suse.com,
	manfred@colorfullife.com,legion@kernel.org,hannes@cmpxchg.org,
	ebiederm@xmission.com,dave@stgolabs.net,alx@kernel.org,
	akpm@linux-foundation.org,x-professor@outlook.com
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-nonmm-stable] ipc-sem-reject-negative-semopm-values.patch removed from -mm tree
Message-Id: <20261210234323.EA52C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc/sem: reject negative SEMOPM values
has been removed from the -mm tree.  Its filename was
     ipc-sem-reject-negative-semopm-values.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Yingjie Wang <x-professor@outlook.com>
Subject: ipc/sem: reject negative SEMOPM values
Date: Thu, 29 Oct 2026 05:03:26 +0000

A negative SEMOPM becomes a large unsigned limit in semop(), allowing
operation counts that the configured limit should reject.  Separately, a
kernel.sem write can return ERANGE for an invalid SEMMNI while leaving
earlier fields changed; if it leaves SEMOPM at zero, subsequent nonempty
semop() calls in that IPC namespace fail with E2BIG.  Validate the whole
write before changing the live settings.

The SEMOPM field has been stored as an int while semop() receives an
unsigned operation count since the beginning of Git history. A negative
SEMOPM accepted by proc_dointvec() is converted to a large unsigned value
in the comparison, defeating the intended operation-count limit.

Commit 50ec499b9a43 ("sysctl: allow change system v ipc sysctls inside ipc
namespace") made kernel.sem writable by IPC namespace owners without
capabilities in the initial user namespace.

Parse writes against a temporary copy and validate SEMOPM and SEMMNI
before changing the live settings. Hold a per-namespace mutex from the
snapshot through publication so concurrent sysctl writers cannot publish
stale values for fields they did not supply. Access the live fields with
READ_ONCE() and WRITE_ONCE(), preserving the per-field access semantics of
proc_dointvec(). Read requests continue to use proc_dointvec() directly.

Failed writes leave the live settings unchanged. Successful partial writes
change only the supplied fields relative to the latest locked snapshot.
The writer mutex retains the existing per-field visibility for readers.

Keep zero and positive SEMOPM values valid. Zero continues to reject every
non-empty semop() request.

Link: https://lore.kernel.org/16988f0510fc9ebe56c4f337facf92071fb52355.1793250194.git.x-professor@outlook.com
Link: https://lore.kernel.org/r/51c93c19-f1dd-455f-8698-6b1ee30eb630@colorfullife.com
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Yingjie Wang <x-professor@outlook.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Andrew Morton <akpm@linux-foundation.org>
Link: https://lore.kernel.org/r/20261016155905.2a659b7bb7d61f33467a3263@linux-foundation.org
Reviewed-by: Manfred Spraul <manfred@colorfullife.com>
Cc: Alexey Gladkov <legion@kernel.org>
Cc: Eric W. Biederman <ebiederm@xmission.com>
Cc: Vasily Averin <vasily.averin@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Alejandro Colomar <alx@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: <stable@vger.kernel.org>

 include/linux/ipc_namespace.h |    3 ++
 ipc/ipc_sysctl.c              |   35 +++++++++++++++++++++++---------
 ipc/sem.c                     |    1 
 ipc/util.h                    |    9 --------
 4 files changed, 30 insertions(+), 18 deletions(-)

--- a/include/linux/ipc_namespace.h~ipc-sem-reject-negative-semopm-values
+++ a/include/linux/ipc_namespace.h
@@ -4,6 +4,7 @@
 
 #include <linux/err.h>
 #include <linux/idr.h>
+#include <linux/mutex.h>
 #include <linux/rwsem.h>
 #include <linux/notifier.h>
 #include <linux/nsproxy.h>
@@ -31,6 +32,8 @@ struct ipc_ids {
 struct ipc_namespace {
 	struct ipc_ids	ids[3];
 
+	/* Serialize kernel.sem writers. */
+	struct mutex	sem_ctls_mutex;
 	int		sem_ctls[4];
 	int		used_sems;
 
--- a/ipc/ipc_sysctl.c~ipc-sem-reject-negative-semopm-values
+++ a/ipc/ipc_sysctl.c
@@ -51,21 +51,38 @@ static int proc_ipc_auto_msgmni(const st
 static int proc_ipc_sem_dointvec(const struct ctl_table *table, int write,
 	void *buffer, size_t *lenp, loff_t *ppos)
 {
+	struct ctl_table ipc_table;
 	struct ipc_namespace *ns =
 		container_of(table->data, struct ipc_namespace, sem_ctls);
-	int ret, semmni;
+	int sem_ctls[ARRAY_SIZE(ns->sem_ctls)];
+	size_t i;
+	int ret;
 
-	semmni = ns->sem_ctls[3];
-	ret = proc_dointvec(table, write, buffer, lenp, ppos);
+	if (!write)
+		return proc_dointvec(table, write, buffer, lenp, ppos);
 
-	if (!ret)
-		ret = sem_check_semmni(ns);
+	mutex_lock(&ns->sem_ctls_mutex);
+	for (i = 0; i < ARRAY_SIZE(sem_ctls); i++)
+		sem_ctls[i] = READ_ONCE(ns->sem_ctls[i]);
 
-	/*
-	 * Reset the semmni value if an error happens.
-	 */
+	ipc_table = *table;
+	ipc_table.data = sem_ctls;
+
+	ret = proc_dointvec(&ipc_table, write, buffer, lenp, ppos);
 	if (ret)
-		ns->sem_ctls[3] = semmni;
+		goto out_unlock;
+
+	if (sem_ctls[2] < 0 ||
+	    sem_ctls[3] < 0 || sem_ctls[3] > ipc_mni) {
+		ret = -ERANGE;
+		goto out_unlock;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(sem_ctls); i++)
+		WRITE_ONCE(ns->sem_ctls[i], sem_ctls[i]);
+
+out_unlock:
+	mutex_unlock(&ns->sem_ctls_mutex);
 	return ret;
 }
 
--- a/ipc/sem.c~ipc-sem-reject-negative-semopm-values
+++ a/ipc/sem.c
@@ -248,6 +248,7 @@ static int sysvipc_sem_proc_show(struct
 
 void sem_init_ns(struct ipc_namespace *ns)
 {
+	mutex_init(&ns->sem_ctls_mutex);
 	ns->sc_semmsl = SEMMSL;
 	ns->sc_semmns = SEMMNS;
 	ns->sc_semopm = SEMOPM;
--- a/ipc/util.h~ipc-sem-reject-negative-semopm-values
+++ a/ipc/util.h
@@ -246,15 +246,6 @@ int ipcget(struct ipc_namespace *ns, str
 void free_ipcs(struct ipc_namespace *ns, struct ipc_ids *ids,
 		void (*free)(struct ipc_namespace *, struct kern_ipc_perm *));
 
-static inline int sem_check_semmni(struct ipc_namespace *ns) {
-	/*
-	 * Check semmni range [0, ipc_mni]
-	 * semmni is the last element of sem_ctls[4] array
-	 */
-	return ((ns->sem_ctls[3] < 0) || (ns->sem_ctls[3] > ipc_mni))
-		? -ERANGE : 0;
-}
-
 #ifdef CONFIG_COMPAT
 #include <linux/compat.h>
 struct compat_ipc_perm {
_

Patches currently in -mm which might be from x-professor@outlook.com are


