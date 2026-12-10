Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942340;
	b=s667TPBYpXYqhyzg3e8s9DWgUEc+/2a1u2hZTu9JSEgmHpefx4vCtTuBDst5wyo/sgOu
	 6r5vlB8XgbBr5ykqfipnjrDt80/k7PAnE72URrcTL31hV6clCHMJ79h96Hzju4cFWmy4u
	 fPnkwzrxvQ3apt2KwKlaG9iVpTaQ8zLXHKoiml3ySOEyXlo+oNwchpRfimyyo0AVvffXh
	 /aKw06NKWPtuMGrUhkSBSZsJnu/yiP2yPSn4cgpm/uH04VvvRVmMAjCYt+M35u05DQsUa
	 b+jVnSTh1/8GgdJtFfWt5PLUI0XmKg+YESY+Ld8I/68AH4G8+Xbkv+wNoJ4K8Wpn0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942340;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=pJFqgY863QI6+cfihuhfbkFgapAxyr1ULBnYlK7sktE=;
	b=J92ZZQJY5OcbhspIhXrdnFTT3w3aUNdabFLOPVyQD2MxgHh+D1GGrRY9yvk0ZKrC8OrD
	 azWnisH6Srw0wcXqT9xAHNekzN40SY4Caq2J97e+PvnBhcMveb3yKHxXC6BSZ95TZQVNK
	 4tV0xhYh9AyWTvE2VMg+LSE6+L1xdNMvdzI59CF5oHb0zmbT+3w9dyddcGoPz048h2CUE
	 fhb6VfabjcBLhf59cEwPs16MYOTr0rrh9INO+TNZe+ZbEgQBSdwt5Hn5aRZ+JZEiSrcqk
	 C1UH93EKsg5+uNSjYDdj1l36PHaqOjXgiuytJeA8jvMB4ujmxMafx76hxpO9FTDzHaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D666LkPJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C7A606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D666LkPJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013541F00A04;
	Thu, 10 Dec 2026 22:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942340;
	bh=pJFqgY863QI6+cfihuhfbkFgapAxyr1ULBnYlK7sktE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=D666LkPJOWOP28eDS28XW0zRs7Vjmh+6rQ4Arn/IXngpBpTFGQlL7HF9qb6Ot6UEm
	 wiLud7UUeW38vgAFNNIHldQMvTtTdDapG27JnOz730FvTIKJ3ziLxIQm+GbDehLkZt
	 1/LWqk5oDqk39rN1C/Zr5sjj+da1/qQ8t7xweGe0=
Date: Thu, 10 Dec 2026 14:38:59 -0800
To: mm-commits@vger.kernel.org,senozhatsky@chromium.org,minchan@kernel.org,
	axboe@kernel.dk,raoxu@uniontech.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <F24EF6333964B482+20261110061830.272091-1-raoxu@uniontech.com>
References: <F24EF6333964B482+20261110061830.272091-1-raoxu@uniontech.com>
Subject: [merged mm-stable] zram-avoid-duplicate-slots-in-batched-writeback.patch removed from -mm tree
Message-Id: <20261210223900.013541F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: avoid duplicate slots in batched writeback
has been removed from the -mm tree.  Its filename was
     zram-avoid-duplicate-slots-in-batched-writeback.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Xu Rao <raoxu@uniontech.com>
Subject: zram: avoid duplicate slots in batched writeback
Date: Tue, 10 Nov 2026 14:18:30 +0800

The writeback interface accepts multiple page_index and page_indexes
parameters in one operation.  Their ranges can overlap, but
scan_slots_for_writeback() only excludes slots that are already being
written back or marked as same-filled.

A slot selected by an earlier range is placed on the post-processing list
and marked with ZRAM_PP_SLOT.  Without checking that flag, an overlapping
range can enqueue the same slot again and submit it for writeback more
than once.

Skip slots already marked ZRAM_PP_SLOT while holding the slot lock.  This
keeps each slot in a writeback scan session represented by at most one
post-processing entry and leaves the existing release and reuse paths
unchanged.

Link: https://patch.msgid.link/F24EF6333964B482%2B20261110061830.272091-1-raoxu@uniontech.com
Signed-off-by: Xu Rao <raoxu@uniontech.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>

 drivers/block/zram/zram_drv.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/block/zram/zram_drv.c~zram-avoid-duplicate-slots-in-batched-writeback
+++ a/drivers/block/zram/zram_drv.c
@@ -1217,6 +1217,9 @@ static void scan_slots_for_writeback(str
 		if (!slot_allocated(zram, index))
 			goto next;
 
+		if (test_slot_flag(zram, index, ZRAM_PP_SLOT))
+			goto next;
+
 		if (test_slot_flag(zram, index, ZRAM_WB) ||
 		    test_slot_flag(zram, index, ZRAM_SAME))
 			goto next;
_

Patches currently in -mm which might be from raoxu@uniontech.com are


