Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975152;
	b=pkvYZtcwTzGTxAfIPb/1Mj3KBLSGKbz9rlSHbwBc9wDazfTDRbS83iQFF8BGXmXZrZLl
	 mbQ1aVNtgC0w2RXJBSUZKCZyS9jMWWW4yQegLp5VRljeLaMatCdvaS361CERVIAnDelew
	 t6LV3/9EGxG6Rj8l6ZIqrCMxKxRVV40bZUeODUfuPFHoG8JX1j80BWTNnT37xSIstdKEO
	 updDJHUufleJFNqhWqe3v5miqEXPI9TMuepCtib7Inys8em8g0/509hG+kx9FATQE6TCA
	 CSPFKOPMdi+Z4at+8IFmNWpdeVpvQsTIweb930KrSlnfLq2DrXTqSqQQqTLS8/QeHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975152;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aIi+LB97Eq0a1IEWQuZLJ+8vR8Eyyg2Q2Fz6dslwt/8=;
	b=uiURIjGtEloymV4KWWRZ+7kndmvHo5ezCoc18UnIiePwyUBncpa4dzapd/6X05OAu9Iq
	 f+STFci+ki4KjNJFuMFKmZ+6JNxAvz4faIVa2Ukf9Abk+jg8cToE5Zqb0pxf0TOPeH+cb
	 E8YccXHQB1XOUXsG9n/fh2BmmRCvYJ7UXgux9Frgo/b8c/9joHZKZZ8tbmJ6xM1BVCaXO
	 2u1rf19ejfzum1rCdNejx7eSpvujm1QTupidAzYDNfqZtZZmNocZGZcLQjHwNVvpqZUQe
	 15qkRIKsyoHrL9hHzDQsYZPXBedeMGoa/SISuRLQ7cFOLpwLTRZbtsHiK5yCyUjwYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="uvWmI/4T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A21606A68E
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 07:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uvWmI/4T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC761F0092B;
	Fri, 11 Dec 2026 07:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796975151;
	bh=aIi+LB97Eq0a1IEWQuZLJ+8vR8Eyyg2Q2Fz6dslwt/8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uvWmI/4TYmuglNiDdQehbHhEBcyVhv+cylnyrMR6V5zVUAq2aCTCAeyftIq5SUtuN
	 3O1Rfi4lbGnZFrnt4Qm6ttMk21Qhv8TFnUQux0stykYMJ3wiX/udALX4Pu1MSA9pXO
	 Ae+tymt8n0mSKSjK/ppQnm+9OvTpYoq7ToSGLZBc=
Date: Thu, 10 Dec 2026 23:45:51 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,manfred@colorfullife.com,hannes@cmpxchg.org,
	david@kernel.org,dave@stgolabs.net,yanglincheng@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211064748.759170-1-vernon2gm@gmail.com>
References: <20261211064748.759170-1-vernon2gm@gmail.com>
Subject: + ipc-shm-fix-shm_hugetlb-size-overflow-in-newseg.patch added to mm-nonmm-unstable branch
Message-Id: <20261211074551.ACC761F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ipc/shm: fix SHM_HUGETLB size overflow in newseg()
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ipc-shm-fix-shm_hugetlb-size-overflow-in-newseg.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ipc-shm-fix-shm_hugetlb-size-overflow-in-newseg.patch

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
From: Vernon Yang <yanglincheng@kylinos.cn>
Subject: ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Date: Fri, 11 Dec 2026 14:47:48 +0800

Two missing size overflow checks on the SHM_HUGETLB path in newseg()
allow shmget() to create invalid shared memory segments:

1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
   This creates an unattachable segment backed by a 0-byte inode with
   no reserved hugepages while charging ns->shm_tot.

2. hugesize is passed to hugetlb_file_setup() and assigned to signed
   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
   succeeds and leaves an inode with a negative i_size.

So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
newseg(), returning -EINVAL for both.

Link: https://patch.msgid.link/20261211064748.759170-1-vernon2gm@gmail.com
Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size request")
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
Cc: David Hildenbrand <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>

 ipc/shm.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/ipc/shm.c~ipc-shm-fix-shm_hugetlb-size-overflow-in-newseg
+++ a/ipc/shm.c
@@ -748,6 +748,11 @@ static int newseg(struct ipc_namespace *
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		/* First check catches ALIGN() wraparound to 0 */
+		if (hugesize < size || (u64)hugesize > MAX_LFS_FILESIZE) {
+			error = -EINVAL;
+			goto no_file;
+		}
 
 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
_

Patches currently in -mm which might be from yanglincheng@kylinos.cn are

ipc-shm-fix-shm_hugetlb-size-overflow-in-newseg.patch

