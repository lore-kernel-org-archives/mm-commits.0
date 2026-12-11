Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975126;
	b=cfkIdQe36KsGHLDN1hvpSYQhKi+9PsiwMfVZSVsVQyCD93TcyDmkZHjo40V0shzPugFw
	 HBocr36dh/rHgEpFcftyIjME6vy4Mdd1J2msmF5OzK7iZKxJ0tnRsNDF9mE940WYBjGRQ
	 CLJ3rjHG2WCFhJRaN2/MyY7zv8F6e0RS9Usr7Z5SPqaaywd9Jspl5W39H7IESNfvcBMOO
	 x2/Sa1z+gur5D4MtBDeZS1l1qahlzLcKlAb0P3owbv+FrozECGcXiTneos+KEqgMIdXHH
	 UVYlaO2UlTDUV5GNAFb8U1l50ULHXS5JVs1ysWakeL+X3jn7MuXhIWCgkscyTEVwf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975126;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=l/gBvPK7We/niZGw3o6+X6KIWTn/LByPBAYoDej4guU=;
	b=ZP03XRky9lyZdTZxWgKS1kONAxqe1Cd3Mys202V6BEzeIrLXoR+4dCydpUQAhEagm1QH
	 gD2eutdxhqbtBxbroMIN75nBMhxX82obL0oAhtwgoPSTBB6Q7xaHAKCK/vKd6M7Je1JKf
	 +vWceI1rGLWaui2/YHDgE8xrUme4oqpXdPNs3B6fEsXeQG3A7indQ/e6qN7v4Tbcvj+Kh
	 EwDk6XfQBatwH8E20ToevolR3Q4oTJNXpoqJ5wp70GAflErxG9c1vGCwAyt4b7MK/Q1ZK
	 xnBPkM6fGB5w+JV4Wq/fZ9oxyI8MFqkwGrwYdYpQS+Dc7/zqYYFx4MKm5G8uVdBQxew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Gce6fKAy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA30606A329
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 07:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Gce6fKAy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8DB1F0092B;
	Fri, 11 Dec 2026 07:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796975125;
	bh=l/gBvPK7We/niZGw3o6+X6KIWTn/LByPBAYoDej4guU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Gce6fKAyqjAQsajWj/539APz6785F1I/9KslyEPpJDugot01NquIw9Y9gO+AR9QA/
	 VukWVn3W8OeCb4lyVSwbWSwiP3UjjgTMHyiNaIfAvAwkJLYo9/ZMVK1lcrot+qOtlG
	 2h3HRvuiYXcMjyABTidWFbGiTaA4JXWI1BhDH1VA=
Date: Thu, 10 Dec 2026 23:45:25 -0800
To: mm-commits@vger.kernel.org,yanglincheng@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210150743.613959-1-vernon2gm@gmail.com>
References: <20261210150743.613959-1-vernon2gm@gmail.com>
Subject: [to-be-updated] ipc-shm-fix-shm_hugetlb-size-overflow-in-newseg.patch removed from -mm tree
Message-Id: <20261211074525.7D8DB1F0092B@smtp.kernel.org>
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

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Vernon Yang <yanglincheng@kylinos.cn>
Subject: ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Date: Thu, 10 Dec 2026 23:07:43 +0800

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

Link: https://patch.msgid.link/20261210150743.613959-1-vernon2gm@gmail.com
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

 ipc/shm.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/ipc/shm.c~ipc-shm-fix-shm_hugetlb-size-overflow-in-newseg
+++ a/ipc/shm.c
@@ -748,6 +748,10 @@ static int newseg(struct ipc_namespace *
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		if (hugesize < size || (u64)hugesize > MAX_LFS_FILESIZE) {
+			error = -EINVAL;
+			goto no_file;
+		}
 
 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
_

Patches currently in -mm which might be from yanglincheng@kylinos.cn are


