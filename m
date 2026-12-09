Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794986;
	b=GOlDzPx+urqpfN/e8qtraN2rPB1jzyhfvi4jJgezMkq59tqixpJvRfBhl2QNNFr5K1mm
	 EcZeo8tf7M3v+jMQxtiNRbjH0VUhs5ICx5MypWwq3beFl4auNp1rFt6Lv7vBQOBcU0kaP
	 +inI67FsQw6/hJvw0y3OR7GDcb4X/3G7rCvVjwNNklgUdiN0X1pIv/juAjiBYlFgQPL2E
	 iOAnDxJ/J8f1jDujP5wPg3bt0VMKzd+umSd2cX2a/fO6sYaOI6/c8/XxGUoTYR5M8rsZm
	 Rs1YfZtmnirWNQY3wEhu6B6QrAg5kkBW3wQuHYfIoVy6P+xYbiZnAcFpod0GECyd6Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794986;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=AD5olN1Ky085uTz1x8a4CnIgbZqthU7lVXxuPapd1XU=;
	b=4zett35vfKeNL2lMJhdxMz27/UiOKxkcmUlr7ZQFV5ICoMJFL3kAopPfd/r6KDwXnDJQ
	 DN2y+9Hm9ZuntiFvyvnoNBI8jj7vdek74XjkREpo2xHMxIwbupvEAw/KMArCUZBlntGm8
	 1PxZIua+qCbxUlpMaHuKarRVmx3gkozXuqq53TanOMRKTmETvrvS6O6kEnvZE3gfW5lIc
	 Q0TZJ/9tjs5/mdwFheg+1Nb7BIYpI8V6eOIFR+HLaXbcfEmiirTenQwO/5fRHfAjjitkD
	 QO2V28/S/N8yUJTD6xS6Nb8KX1fohGv3r8oxjxvq4+XDz2McITG0zzzeicBT1l0evIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=droFexh6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7B1606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=droFexh6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 794921F0092B;
	Wed,  9 Dec 2026 05:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794986;
	bh=AD5olN1Ky085uTz1x8a4CnIgbZqthU7lVXxuPapd1XU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=droFexh6ScVDHGSpJ0ic2sxmAStLfeXoAxT0/YoYavOA45PVYjc2p13hDcM38Hl/p
	 Lbt6a3SvtDzSIE5eC2kExvFvDYJ2EF0IfJIyRHWdLJF5IFJcC8kpdeIvclqsdIzpqe
	 lAzcwStwbKNI+5hHoFFkkWGxumXsi+XLuxu/y+x8=
Date: Tue, 08 Dec 2026 21:43:06 -0800
To: mm-commits@vger.kernel.org,ryan.roberts@arm.com,david@kernel.org,
	baolin.wang@linux.alibaba.com,tongweilin@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261027074904.3328878-2-tongweilin@linux.alibaba.com>
References: <20261027074904.3328878-2-tongweilin@linux.alibaba.com>
Subject: [merged mm-stable] tools-mm-thpmaps-fix-partial-thp-anon-file-accounting.patch removed from -mm tree
Message-Id: <20261209054306.794921F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: tools/mm/thpmaps: fix partial THP anon/file accounting
has been removed from the -mm tree.  Its filename was
     tools-mm-thpmaps-fix-partial-thp-anon-file-accounting.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Weilin Tong <tongweilin@linux.alibaba.com>
Subject: tools/mm/thpmaps: fix partial THP anon/file accounting
Date: Tue, 27 Oct 2026 15:49:02 +0800

Patch series "tools/mm/thpmaps: fix THP statistics and mapping names".

This series fixes three issues in thpmaps.

Patch 1 corrects anon/file accounting for trailing partial THPs.
Patch 2 includes order-1 file THPs in the per-size statistics.
Patch 3 preserves mapping names containing whitespace, including
paths with a (deleted) suffix.

The three fixes are independent.


This patch (of 3):

thp_parse() reduces index_end before looking up the type of the
trailing partially mapped THP. The lookup then uses the preceding
page, or anons[-1] if the THP starts at index zero, so its pages can
be charged to the wrong anon/file counter.

Account the partial THP before reducing index_end.

Link: https://lore.kernel.org/20261027074904.3328878-1-tongweilin@linux.alibaba.com
Link: https://patch.msgid.link/20261027074904.3328878-2-tongweilin@linux.alibaba.com
Fixes: 2444172cfde4 ("tools/mm: add thpmaps script to dump THP usage info")
Signed-off-by: Weilin Tong <tongweilin@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>

 tools/mm/thpmaps |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/mm/thpmaps~tools-mm-thpmaps-fix-partial-thp-anon-file-accounting
+++ a/tools/mm/thpmaps
@@ -263,8 +263,8 @@ def thp_parse(vma, kpageflags, ranges, i
             if flags & KPF_COMPOUND_TAIL:
                 nr = index_end - int(folios[-1])
                 folios = folios[:-1]
-                index_end -= nr
                 stats['anon' if anons[index_end - 1] else 'file']['partial'] += nr
+                index_end -= nr
 
         # Account fully mapped THPs in the middle of the range.
         if len(folios):
_

Patches currently in -mm which might be from tongweilin@linux.alibaba.com are


