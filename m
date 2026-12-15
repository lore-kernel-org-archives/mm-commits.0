Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313626;
	b=AKBDtXQiWatY25KCCv2/+mvVnSA6zlXashdJ2+EAt5xisSJtph0dWRAS9zgxdXxYQjP1
	 Q9aMYa3ObcVp3RvWLEij9WsDXJwkwJ8lGZHNhl/ljU9es74fZ9wnA8gS/9l7dDfLuRT9o
	 KrYguncRtVMG/1T/FYRmd88qAmHJ73Cu/Aof14f31ji5f8N7q2o2TPNZuQGxAeo/CoRGC
	 DiC1e1bBAYeUm68suVP2uTV8At9sunNQsW6k8tfJq/jC9wht8PXbsMsJ7tG/eXJoBRP24
	 lOrxyt4GRluz80ulpKUr64RGz48WlG9jGnAh5wqefqKfr7cNsYXwiOs0r+rYcfco8mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313626;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nCCrVLtbQYstZ8BR6/kVZtsXQoKO2w+yydrGFsnvdb4=;
	b=4+J8cYifU5g5dR+n5Dm8Rj9PyZidNtd38CorxS00z574jlJKXOcaFB+UTY9MHUaA+Hx5
	 zro1nYcMjE6u8i1w2x/CuHycr7C4zoHIBZFL4NziYtd47YXQRAFiHQEZiSJZAxKRwcBEL
	 v/hRs4E7ExbGMS1uGFRPLZEJQokwtitJo/JZ0JE5sZAFyX5BNdpl8FlkD6gKF7AiWW36b
	 YyQ4DR2SWLr40MwAft/Z9SowOAJTMXlSXDVjqi2G/J39GNxPjXCi6jufxGcpCerQkWI6O
	 zeRPFcnlehiCrKDqyPsRF6R+MXmo1u6IPJf3Xqg1ItbktWQltGCEB5IzWULm9UrN0AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XRv7OzXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C226606A31F
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XRv7OzXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0587E1F00936;
	Tue, 15 Dec 2026 05:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313626;
	bh=nCCrVLtbQYstZ8BR6/kVZtsXQoKO2w+yydrGFsnvdb4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XRv7OzXeDg1QlgC3wHb1I3nbKC+lZKEZ9ajlg5GxVgXZirDvMlk6VHNzKQaCuNnEO
	 +gJcH6/PlCegCc5DypPOhx3MrKxTb/Iy2aJS+JdVg781Orfa4x/3FgoGnBWK7wYbRM
	 1/ekDjgEBZrcTuTC+A/jDUAHVMYALM8nUf0aWAEQ=
Date: Mon, 14 Dec 2026 21:47:05 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,manfred@colorfullife.com,hannes@cmpxchg.org,
	david@kernel.org,dave@stgolabs.net,yanglincheng@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211064748.759170-1-vernon2gm@gmail.com>
References: <20261211064748.759170-1-vernon2gm@gmail.com>
Subject: [merged mm-nonmm-stable] ipc-shm-fix-shm_hugetlb-size-overflow-in-newseg.patch removed from -mm tree
Message-Id: <20261215054706.0587E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc/shm: fix SHM_HUGETLB size overflow in newseg()
has been removed from the -mm tree.  Its filename was
     ipc-shm-fix-shm_hugetlb-size-overflow-in-newseg.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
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


