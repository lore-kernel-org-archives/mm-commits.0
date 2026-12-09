Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794988;
	b=UE/62wXQVNhHUuTGO9ZHEAAdTzoW+8015hh89Flzncl4dwoTsJfapXR80PtGp4C7SsgP
	 VfBBkUOirJTs+FkH0nLjQm7CDbxyWfoEuLykZGr8fu4KJ4Kk+ECnQwy2vysgeCCJBWgP6
	 jYQdkB8vfzD+xn8gFgE9aoLsz3AFLpvk+CE8uC5UHD6kdXzvQk3WecYXa0q2d/9jFGMrl
	 oQsrWaKNLNgwEEWLVyf8mYLM9iTNwUENXRe8XA5n7X2KR3zqJR3h8CK7Pw3KIKuQv8ypP
	 3pfTlUqehDjxucCTnKVBlOSshoFkEZ79/Qwv/Y4D/aCSQSNd594SP0KxG9jdnEjD6Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794988;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=iFDrc0xs176Wb8kAzfhpBNzgfAeE/ayl7MVsWUMwUY8=;
	b=jQKoRHtqUaj0I1bKikOhjaaL2D4CmbZj++xFZ+PvFehcjOKkkh8yJg9O9eJNqP1WUSor
	 QM/sVfJZBIqaUW6QFBqMJ1ZqTIiEA1T18zmgOEWvSyoAH4k1Q14dfJVVaeBvXTuiuawBJ
	 bbze1CbC0bFUUldqD31yKhZRe0ZOIdHbMJp3WsunzvtpCV9dNX8rAhb3BF81PRz/71lUJ
	 kCpMovByJdJ/2vrTtFwiXvFqjqHn3i8jkTZT7GFyhNg37VFjkxPIJ89EBwfElWm0m4ujN
	 apx7/Hf7P6IO56u82KaH86G4FEPKrRvhRpEyirfTCmM7vk/oR8t2JlXR3DbYqck9AvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PN7Begcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6C4606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PN7Begcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAC701F0092B;
	Wed,  9 Dec 2026 05:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794987;
	bh=iFDrc0xs176Wb8kAzfhpBNzgfAeE/ayl7MVsWUMwUY8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=PN7BegcgY3+EkbULJrSiT6YSdx6IzH677KlXjvE12NynfR3xpFo0raYW2JTLZyQ3+
	 +KNmP/xLJhQFamSunpuMnyHLcDdULFgwkbCaCb5ym85/HUWpjAR3sfacrGosc1E15X
	 2lwWE5hkjovTIDJDoyou/AkPpAg9XXamTjxhQREo=
Date: Tue, 08 Dec 2026 21:43:07 -0800
To: mm-commits@vger.kernel.org,ryan.roberts@arm.com,david@kernel.org,
	baolin.wang@linux.alibaba.com,tongweilin@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261027074904.3328878-3-tongweilin@linux.alibaba.com>
References: <20261027074904.3328878-3-tongweilin@linux.alibaba.com>
Subject: [merged mm-stable] tools-mm-thpmaps-fix-missing-order-1-file-thp-statistics.patch removed from -mm tree
Message-Id: <20261209054307.BAC701F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: tools/mm/thpmaps: fix missing order-1 file THP statistics
has been removed from the -mm tree.  Its filename was
     tools-mm-thpmaps-fix-missing-order-1-file-thp-statistics.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Weilin Tong <tongweilin@linux.alibaba.com>
Subject: tools/mm/thpmaps: fix missing order-1 file THP statistics
Date: Tue, 27 Oct 2026 15:49:03 +0800

File-backed THPs can have order 1, but the per-size counters are only
emitted for order 2 and above. Fully and contiguously mapped order-1
file THPs are therefore missing from the output.

Start emitting the per-size counters at order 1.

Link: https://patch.msgid.link/20261027074904.3328878-3-tongweilin@linux.alibaba.com
Fixes: 2444172cfde4 ("tools/mm: add thpmaps script to dump THP usage info")
Signed-off-by: Weilin Tong <tongweilin@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>

 tools/mm/thpmaps |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/mm/thpmaps~tools-mm-thpmaps-fix-missing-order-1-file-thp-statistics
+++ a/tools/mm/thpmaps
@@ -295,7 +295,7 @@ def thp_parse(vma, kpageflags, ranges, i
 
     def flatten_sub(type, subtype, stats):
         param = f"{type}-thp-pte-{subtype}-{{}}kB"
-        for od, nr in enumerate(stats[2:], 2):
+        for od, nr in enumerate(stats[1:], 1):
             rstats[param.format(odkb(od))] = {'type': type, 'value': nrkb(nr)}
 
     def flatten_type(type, stats):
_

Patches currently in -mm which might be from tongweilin@linux.alibaba.com are


