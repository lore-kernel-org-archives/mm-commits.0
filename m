Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065620;
	b=edTDfLG5Z2StLPNjxqiUn6J5sYNOX44IN3JoSa+zrcpzfb66qBSF8gke7/UK6SN+EwmB
	 +FN1crn13zuvg4yC64jbTwkyc64cqEhD0qtvIGDFA5Mi12e9sjdcnG/WGEYEljPceygj5
	 Q0MQWwkvHQyw/DXfRAU/qZQFx7X9ZBdH20/I4HCoAnoLYuZ6tjLBQCWJOf8Ddt64EQfDE
	 amKKPeuU0gsBbumhK8hxkTvQyf91hvrb4lvheHMAmwycENja9YSL8GA0K0TfksQo/95iG
	 9lz6+D9HGGpRjqAl7dj72GcoGMqB9pA18OFGJfV/4nVc2M42VYQYcjCdzlnz8M4U34g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065620;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=35B0yxKc13FMGI62yEbvt/FceKW4JNP1tlnPdBvKwcs=;
	b=WRZ6oxg9cG6V8nBStOF7oXA4UkmyC35Gyi0Q0YReNlJeD9Exn9guPC6w03unPd1KOjh0
	 lhEH8rXA6uc27En2qMk4SknYU+a6pSemmnW0QO0E81dNFE03rwFRHMk6F1xNG1dQp4jPU
	 DY/EUK4+QhfY3/h0+7Q9mvrjbYkbm7i0HMbE/F/Ko8c+KO2Jf0QAKRCjiaog66Gx8mD4p
	 7sC+MP1q/m22zLg27SbqMT3unV1QIpHrVv7p7nAEqYmj7WaCv0FIeL3Z+DoW051YaN8aN
	 m0+7VFiwCg85xfRUxuNNebD/IYtqIWqk7FLOLoodqJEIsQFB3qmwswxm5KeyiDvWNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RtjEEnXH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93E560A5BD0;
	Sat, 12 Dec 2026 08:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RtjEEnXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEEBC1F00936;
	Sat, 12 Dec 2026 08:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065619;
	bh=35B0yxKc13FMGI62yEbvt/FceKW4JNP1tlnPdBvKwcs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RtjEEnXHlG6AbYbi7ydSvdzlijAyYY2t8WgEfcqPMIcqjHAV/q9fhJxs/m7WVltJV
	 tx7ezgh+oyczXhkA5v6gCHfMJ1L3SzuVleHyz9qEFTf1doLAM6os0+p0d4A5mlc/nT
	 xWf3JaHwg95cp0A+j3WTplMnmMMqVpT1J3Yd1clY=
Date: Sat, 12 Dec 2026 00:53:39 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,osalvador@suse.de,
	nao.horiguchi@gmail.com,muchun.song@linux.dev,hillf.zj@alibaba-inc.com,
	david@kernel.org,azpijr@gmail.com,lihongfu@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
References: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
Subject: [merged mm-stable] hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch removed from -mm tree
Message-Id: <20261212085339.AEEBC1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: don't update i_size and ctime when fallocate() is interrupted
has been removed from the -mm tree.  Its filename was
     hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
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

mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

