Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946199;
	b=ulL6dcIzZHjdb5/9dPzf3q2bZGahEiReg1ZDd+DvxKQGxcqOQ+Zbd9g9JhxeiXMG+ros
	 mmXSYnZNSeg/po+vL59KGGNlpxeX01Ei+aCFGVdYypck9moE44ewidulb1d04V1S3aZRm
	 sWA+iUCob+08BsTz2kIV6P94tloMGouY9vSob1MNibYKrD3D30E+qB4/Amf8y2ECtgM1m
	 tufS+K11OVh/kU0pLbylJs9Le4G39Gt57d7XNbLHpBheOdAyfAZuwyCNpzjijBAvUKo0V
	 3fxV9uNxdinhYHQx2uOP6G0xxMpfFb2+tJvvIPoRiXGA4INWpD6ajCzNe7ZL/vrt+IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946199;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zQSseLuo8XdXdXqimIhJ7kqM2lIg0vLJO29ICB9yK/I=;
	b=S8f6vERimVQIYS/R9jaJB+NNj7Q9faQ4aOEdQsUKp5TMaiva2BHlwIWkyH9weMIsgA18
	 rf+8kCOH45NEybnshliCcAXlvi3s05Zly/xgWDo6hKz5WvjbrTrfKQsE9SzT2lBV5FZu6
	 V5fQJs3p42FMamtTHPGNgyWVnEPTmNKbx4y+M6Q6uSW1afE70MvZC3m1Wr+5JfyUX2qa4
	 59LnoZ9X9dsEF5+u5UNV78uy6/J4Qj1DvR2+WEZBtuePjJHenfO7xK2mS7lYpUF+KsvJZ
	 ZSkpC4SmcCXgyH1GzwsHOypSiRi3UJyhOAyFJKnUWv/RBkiyEtdytVtTOK30ebJT4sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dwCEHzwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEF8606A327;
	Thu, 10 Dec 2026 23:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dwCEHzwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B7BF1F0092B;
	Thu, 10 Dec 2026 23:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946199;
	bh=zQSseLuo8XdXdXqimIhJ7kqM2lIg0vLJO29ICB9yK/I=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dwCEHzwhE+NBXGrriHATM302Kgf/NIL1PwFxaJ0kbGigM6fGmOuzCNcWLsRNAVCLr
	 54ea10z9PQl1x3x1Pe0Pgd56uBo00txcDG4nqrvquTVzKagpKlDlgsX047HM5kngHY
	 +9aSZQKcqbLkg2Q4kla0e2t3o4bdTcjEYDck0a4s=
Date: Thu, 10 Dec 2026 15:43:18 -0800
To: mm-commits@vger.kernel.org,vasily.averin@linux.dev,stable@vger.kernel.org,
	shakeel.butt@linux.dev,mkoutny@suse.com,mhocko@suse.com,
	manfred@colorfullife.com,legion@kernel.org,hannes@cmpxchg.org,
	ebiederm@xmission.com,dave@stgolabs.net,alx@kernel.org,
	x-professor@outlook.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <07d9034ec1fb5b6fd5eed2cf60ef3c84d5149e51.1793250194.git.x-professor@outlook.com>
References: <07d9034ec1fb5b6fd5eed2cf60ef3c84d5149e51.1793250194.git.x-professor@outlook.com>
Subject: [merged mm-nonmm-stable] ipc-sem-account-dynamically-allocated-sops-arrays-to-memcg.patch removed from -mm tree
Message-Id: <20261210234319.2B7BF1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc/sem: account dynamically allocated sops arrays to memcg
has been removed from the -mm tree.  Its filename was
     ipc-sem-account-dynamically-allocated-sops-arrays-to-memcg.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Yingjie Wang <x-professor@outlook.com>
Subject: ipc/sem: account dynamically allocated sops arrays to memcg
Date: Thu, 29 Oct 2026 05:03:25 +0000

Patch series "ipc/sem: account dynamic sops arrays and validate SEMOPM",
v5.

An IPC namespace owner can raise SEMOPM and make semop() allocate a large
operation array.  A blocked call retains the array.  These allocations are
currently uncharged to the caller's memory cgroup, so repeated calls can
consume host memory beyond a container's limit.  In one test, a call
retained 60,936,448 bytes while a 32 MiB cgroup recorded less than 1 MiB. 
Sixteen concurrent calls retained 100,860,416 bytes while the cgroup
recorded about 1.3 MiB.

The SEMOPM sysctl also accepts negative values.  Because the operation
count is unsigned, SEMOPM=-1 becomes an effective limit of UINT_MAX. 
Separately, a rejected kernel.sem write can leave earlier fields changed:
an invalid SEMMNI can return ERANGE after setting SEMOPM to zero, causing
subsequent nonempty semop() calls in that IPC namespace to fail with
E2BIG.

Patch 1 charges dynamically allocated operation arrays in the regular
semop() path to the caller's memory cgroup.  Patch 2 parses and validates
kernel.sem writes before publishing them and serializes writers within
each IPC namespace.  Patch 3 removes the obsolete warning that SEMOPM
above 1000 risks physical memory fragmentation; the operation array uses
kvmalloc().

Accounting contains the large-array case when the caller's memory
cgroup has an effective limit.  The series does not impose a new upper
bound on positive SEMOPM values, so a root or unlimited cgroup can
still request large allocations.

Validation included x86-64 and i386 builds, initial and user-owned IPC
namespace checks, concurrent sysctl writes, operation-count boundaries,
and allocation cleanup on success and error paths.  In a limited memory
cgroup, accounting increased median successful-call time by 2.3% to 3.2%
for 65, 500 and 1000 operations; the allocation-focused invalid semaphore
ID case increased by 5.6% to 11.9%.


This patch (of 3):

A caller can raise SEMOPM and keep large, uncharged operation arrays alive
in blocked semop() calls.  Repeating this from a memory-limited cgroup can
exhaust host memory outside that cgroup, causing reclaim, stalls, or OOM
kills of unrelated processes.  Charging the arrays lets an effective memcg
limit contain that memory use.

Commit 6a4746ba0619 ("ipc: remove memcg accounting for sops objects in
do_semtimedop()") removed accounting based on the assumption that sops
arrays would remain small, describing a maximum cost of two pages.

SEMOPM is a UAPI default that can be changed at build time and through
the per-namespace sysctl. Commit 50ec499b9a43 ("sysctl: allow change
system v ipc sysctls inside ipc namespace") made that limit tunable by
IPC namespace owners without capabilities in the initial user namespace.

do_semtimedop() keeps up to SEMOPM_FAST operations on the stack. Charge
every larger, dynamically allocated operation array to the caller's memory
cgroup. This avoids a second size threshold and prevents a configured
SEMOPM limit from expanding an unaccounted heap-allocation range.

In a 4-vCPU KVM guest, with the benchmark pinned to one vCPU in a leaf
memory cgroup, accounting raised the median time per successful semop()
call by 2.3% to 3.2% for 65, 500 and 1000 operations, compared with
unaccounted allocation.  An invalid semid, which allocates and copies
the array before returning EINVAL, rose by 5.6% to 11.9%.  The
64-operation stack path changed by at most 0.9%, and successful calls
in the root cgroup by at most 2.3%, which appears to be mainly
boot-to-boot variation.  Each result used 21 samples from three boots.

Link: https://lore.kernel.org/cover.1793250194.git.x-professor@outlook.com
Link: https://lore.kernel.org/07d9034ec1fb5b6fd5eed2cf60ef3c84d5149e51.1793250194.git.x-professor@outlook.com
Fixes: 6a4746ba0619 ("ipc: remove memcg accounting for sops objects in do_semtimedop()")
Signed-off-by: Yingjie Wang <x-professor@outlook.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Shakeel Butt <shakeel.butt@linux.dev>
Link: https://lore.kernel.org/r/20261016152609.2528805-1-x-professor@outlook.com
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: Alexey Gladkov <legion@kernel.org>
Cc: Eric W. Biederman <ebiederm@xmission.com>
Cc: Vasily Averin <vasily.averin@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Alejandro Colomar <alx@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: <stable@vger.kernel.org>

 ipc/sem.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/ipc/sem.c~ipc-sem-account-dynamically-allocated-sops-arrays-to-memcg
+++ a/ipc/sem.c
@@ -2251,7 +2251,7 @@ static long do_semtimedop(int semid, str
 		return -EINVAL;
 
 	if (nsops > SEMOPM_FAST) {
-		sops = kvmalloc_objs(*sops, nsops);
+		sops = kvmalloc_objs(*sops, nsops, GFP_KERNEL_ACCOUNT);
 		if (sops == NULL)
 			return -ENOMEM;
 	}
_

Patches currently in -mm which might be from x-professor@outlook.com are


