Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710468;
	b=ouWn1g0/S7QtqBFe2dDz3SyyrKlahKWWiQEYFWc+db2749z4EAzTaP5LN3o0e9Ge/UoJ
	 uz7ZPKn9kcvi9FX6AhNheN8vLxYv4bN3fIFcVeXzAbMTniVB2WK61wqubVZIrtXxlfyMp
	 uuzQQ2U/4Uw6EfiZ+K9z4vUMGthEQWigY74qs9oY/kDwC6tIA5vRJAAYxDLfOu28bPK5U
	 6SYKZkH8voMCvOK3hE6kEonnoehILVONtqp6fAt369pQ0pV7Cr4Cf5+wHV6whh3sJN85z
	 KpOIN9ucB/UMgTann2V+QnHNuv+youh/J0sJhi+7HOVSwF7HztfvFhZx8ipKcGeaM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710468;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ATqZCmq2VVS5yL4T3R5DtVVDuACwmtGyG5lX1oE2LJU=;
	b=RzF0eV6Gbvbcv/tib7LoA2mJX33A5d+pkhQf2qTUUPTNu+RhFmH31vZPG2vKlreLdOU8
	 sYMRyC613sj1dZXstJgumHA+pErYO12yj0OEytIuR4G43YkcuyoC7bOqMwxoZnrc2rRl/
	 AYOrwq5XK35/+YdPR6DV+lNWnZWeLFz7dzWHdhhfWcO/oxBI6cR+6qSUcQw5V254DQ/tx
	 5kDfA7J0grBqYzEGtGLkLvswun5rsbiwXMAAUUhErWxV03FxFoKEyg1nyZaNuNlYfKFMO
	 Vz9NDOnpY3bjc+70n+9+kTcRZCalaWxPYqn8FuAXEqhvUnRmf2DwKaemUVLPYk+C3yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ACQjzMRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FCD606A31D;
	Tue,  8 Dec 2026 06:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ACQjzMRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5DA21F00936;
	Tue,  8 Dec 2026 06:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796710467;
	bh=ATqZCmq2VVS5yL4T3R5DtVVDuACwmtGyG5lX1oE2LJU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ACQjzMRbnv9jl/2T+BWa1rKekCB3ckpWjfBRjH2lcbJdqGm2XNOMqiFQQaSb8xSjR
	 2PExRdFgRgMwW4InUfZnDzLsk1MplXyM50PmJJd8n9sUzGQ8mB0XKlDGMl752u5vNQ
	 uCzbTTYkExOGpbNlaLAFQrVDcV8yCxl+AF73YwFM=
Date: Mon, 07 Dec 2026 22:14:27 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,osalvador@suse.de,
	nao.horiguchi@gmail.com,muchun.song@linux.dev,hillf.zj@alibaba-inc.com,
	david@kernel.org,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
References: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
Subject: + hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch added to mm-unstable branch
Message-Id: <20261208061427.B5DA21F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: hugetlbfs: don't update i_size and ctime when fallocate() is interrupted
has been added to the -mm mm-unstable branch.  Its filename is
     hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch

This patch will later appear in the mm-unstable branch at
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
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: hugetlbfs: don't update i_size and ctime when fallocate() is interrupted
Date: Tue, 08 Dec 2026 12:43:05 +0800

hugetlbfs_fallocate() returns -EINTR when a signal arrives, but it only
breaks out of the allocation loop: the post-loop metadata update still
runs, so i_size is grown to offset + len and ctime is bumped even though
that part of the range was never allocated.  Faulting in the unbacked
range afterwards can fail with SIGBUS under memory pressure while the file
claims to be allocated.

Take the error path instead, leaving the metadata update to the case where
the loop ran to completion.

Link: https://patch.msgid.link/20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn
Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Hillf Danton <hillf.zj@alibaba-inc.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: <stable@vger.kernel.org>

 fs/hugetlbfs/inode.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted
+++ a/fs/hugetlbfs/inode.c
@@ -784,7 +784,7 @@ static long hugetlbfs_fallocate(struct f
 		 */
 		if (signal_pending(current)) {
 			error = -EINTR;
-			break;
+			goto out;
 		}
 
 		/* addr is the offset within the file (zero based) */
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

mm-hugetlb-charge-hugetlb-cgroup-and-memcg-in-alloc_hugetlb_folio_reserve.patch
selftests-mm-mlock2-tests-fix-fclosenull-in-is_vmflag_set.patch
selftests-mm-protection_keys-use-_exit-in-aarch64-ptrace-tracee.patch
mm-hugetlb-fix-nr_hugetlb-accounting-for-kept-surplus-folios.patch
hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch

