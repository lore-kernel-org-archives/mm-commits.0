Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794947;
	b=V9Pr+PyAhxY2zvm5YCuZQWTClIuAjIKhKW4BbdGySuk74ViDBI5UJW3y47QxgLTYbJ8F
	 tRsyi9cf5i99LNZPVJk0dJor0sAwpM2IhzD4r3ULIr4IBeY+lbzWydugwBuBYsg9iWJIY
	 XOkdvE6h8BprCxtdMb4qo4y9WoHQLHV4P4G+Ao4I4M4QpzRH8fOGGd4CKpLWnCwc3fMh+
	 slQyjsrW4gNuafmcuzLT1c4l7GM5AkbzO/OsHS73FNiq0uIg+x335BIaSk0xknCWFnEV5
	 2w+xtwDmUhJyl98L6aFH+rdX65hvEk03YFEFgy5TTQnCp2yQxLsY7xsELSvm4PF47/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794947;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=sQX/v5q4VDp8V4IH5OIdauLA+4qwTQ7zEfyA9Exrq88=;
	b=akCJ0HYDhhX+gsKhcefNCO2FnjyojEhS3yPI91/xAM0p0pSDEhEFbkbYoqdkCbDDP7oq
	 KRkaA60nm1qtHKDK0RotSF7fcmpWlpxD/yy+zrfBdQCHlcLM7L4Nk+X3LZ89WQmt5YxjN
	 62l69dIcjkqMQskGJCOeZMxOPDZ0gkrckX2NaaqzwWd1j8uHcW5RH5peVPwJHfY36DpJN
	 gRtfvw/T9vD07zKdovzNNIFaK4keISmhdzEX5A4dcQlot2AflilS7IKA5RrKOibV62pCi
	 +mu6gZpTnS7h/rXky8c3SftmpEkduc9Aj1pND0b0lqjfJrJ+0dIOyM8EOLgPWAPGfzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UCWHqs4S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88557606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UCWHqs4S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51A4E1F0092B;
	Wed,  9 Dec 2026 05:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794947;
	bh=sQX/v5q4VDp8V4IH5OIdauLA+4qwTQ7zEfyA9Exrq88=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=UCWHqs4Sts3s5er5EzcYLs3QDqVEaXsfb1Axv/Ll+xhN+fSwBvJYwb/zzJAD9jYa5
	 mCrN0qRwXe1nwD97LyT611eTw8MIp/3+9foEiG6P9DlCw8DlCHASBjP/Wr+a/xR7A4
	 SUm87dfGwLBxiM82XmgKNohTRFCA5I/EZf4rtcrE=
Date: Tue, 08 Dec 2026 21:42:26 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	sj@kernel.org,rakie.kim@sk.com,lkp@intel.com,joshua.hahnjy@gmail.com,
	david@kernel.org,gourry@gourry.net,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261015231322.3392551-1-gourry@gourry.net>
References: <20261015231322.3392551-1-gourry@gourry.net>
Subject: [merged mm-stable] mm-mempolicy-convert-mempolicy-refcnt-to-refcount_t.patch removed from -mm tree
Message-Id: <20261209054227.51A4E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mempolicy: convert mempolicy refcnt to refcount_t
has been removed from the -mm tree.  Its filename was
     mm-mempolicy-convert-mempolicy-refcnt-to-refcount_t.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: mm/mempolicy: convert mempolicy refcnt to refcount_t
Date: Thu, 15 Oct 2026 19:13:22 -0400

struct mempolicy uses an atomic_t as a pure reference counter.

Convert it to refcount_t so that overflow and underflow are caught by the
refcount saturation checks.

This silences the atomic_as_refcounter.cocci warning, which started
matching __mpol_put() when it switched kmem_cache_free() to kfree_rcu(). 
No functional change for correct callers.

Link: https://patch.msgid.link/20261015231322.3392551-1-gourry@gourry.net
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202610061946.Bx22ZFrw-lkp@intel.com/
Acked-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: SJ Park <sj@kernel.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>

 include/linux/mempolicy.h |    5 +++--
 mm/mempolicy.c            |   14 +++++++-------
 2 files changed, 10 insertions(+), 9 deletions(-)

--- a/include/linux/mempolicy.h~mm-mempolicy-convert-mempolicy-refcnt-to-refcount_t
+++ a/include/linux/mempolicy.h
@@ -10,6 +10,7 @@
 #include <linux/mmzone.h>
 #include <linux/slab.h>
 #include <linux/rbtree.h>
+#include <linux/refcount.h>
 #include <linux/spinlock.h>
 #include <linux/node.h>
 #include <linux/nodemask.h>
@@ -45,7 +46,7 @@ struct mm_struct;
  * to 1, representing the caller of mpol_dup().
  */
 struct mempolicy {
-	atomic_t refcnt;
+	refcount_t refcnt;
 	unsigned short mode; 	/* See MPOL_* above */
 	unsigned short flags;	/* See set_mempolicy() MPOL_F_* above */
 	nodemask_t nodes;	/* interleave/bind/preferred/etc */
@@ -96,7 +97,7 @@ static inline struct mempolicy *mpol_dup
 static inline void mpol_get(struct mempolicy *pol)
 {
 	if (pol)
-		atomic_inc(&pol->refcnt);
+		refcount_inc(&pol->refcnt);
 }
 
 extern bool __mpol_equal(struct mempolicy *a, struct mempolicy *b);
--- a/mm/mempolicy.c~mm-mempolicy-convert-mempolicy-refcnt-to-refcount_t
+++ a/mm/mempolicy.c
@@ -138,7 +138,7 @@ enum zone_type policy_zone = 0;
  * run-time system-wide default policy => local allocation
  */
 static struct mempolicy default_policy = {
-	.refcnt = ATOMIC_INIT(1), /* never free it */
+	.refcnt = REFCOUNT_INIT(1), /* never free it */
 	.mode = MPOL_LOCAL,
 };
 
@@ -499,7 +499,7 @@ static struct mempolicy *mpol_new(unsign
 	policy = kmem_cache_alloc(policy_cache, GFP_KERNEL);
 	if (!policy)
 		return ERR_PTR(-ENOMEM);
-	atomic_set(&policy->refcnt, 1);
+	refcount_set(&policy->refcnt, 1);
 	policy->mode = mode;
 	policy->flags = flags;
 	policy->home_node = NUMA_NO_NODE;
@@ -510,7 +510,7 @@ static struct mempolicy *mpol_new(unsign
 /* Slow path of a mpol destructor. */
 void __mpol_put(struct mempolicy *pol)
 {
-	if (!atomic_dec_and_test(&pol->refcnt))
+	if (!refcount_dec_and_test(&pol->refcnt))
 		return;
 	/*
 	 * Required to allow mmap_lock_speculative*() access, see for example
@@ -2880,7 +2880,7 @@ struct mempolicy *__mpol_dup(struct memp
 		nodemask_t mems = cpuset_mems_allowed(current);
 		mpol_rebind_policy(new, &mems);
 	}
-	atomic_set(&new->refcnt, 1);
+	refcount_set(&new->refcnt, 1);
 	return new;
 }
 
@@ -3197,7 +3197,7 @@ restart:
 					goto alloc_new;
 
 				*mpol_new = *n->policy;
-				atomic_set(&mpol_new->refcnt, 1);
+				refcount_set(&mpol_new->refcnt, 1);
 				sp_node_init(n_new, end, n->end, mpol_new);
 				n->end = start;
 				sp_insert(sp, n_new);
@@ -3233,7 +3233,7 @@ alloc_new:
 	mpol_new = kmem_cache_alloc(policy_cache, GFP_KERNEL);
 	if (!mpol_new)
 		goto err_out;
-	atomic_set(&mpol_new->refcnt, 1);
+	refcount_set(&mpol_new->refcnt, 1);
 	goto restart;
 }
 
@@ -3389,7 +3389,7 @@ void __init numa_policy_init(void)
 
 	for_each_node(nid) {
 		preferred_node_policy[nid] = (struct mempolicy) {
-			.refcnt = ATOMIC_INIT(1),
+			.refcnt = REFCOUNT_INIT(1),
 			.mode = MPOL_PREFERRED,
 			.flags = MPOL_F_MOF | MPOL_F_MORON,
 			.nodes = nodemask_of_node(nid),
_

Patches currently in -mm which might be from gourry@gourry.net are

mm-hmm-reject-shadow-stack-mappings.patch

