Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381611;
	b=oBSRxlmwmiPg4cnLxjOF7gQcCrLm25c6YUZ6doNkwgZGvKVOMh53IXXa69iSD+N707ba
	 kF3HkuLrx7cJ93r0ybIGS+mWj6Gv8kInCRnZWUfZJTcH5P3wCTfr0KzZ5LLo0XrtEN9Vz
	 DtdclOyydxE0nY0JHuH1a9F6ZEoZamGTeg+a7drA9+3ESrndUS+WSsEkUnrRCoBHQGy71
	 dUgXFw+3ldo4fgEcyHxaK5kqX5OKjsF8X7R1p17eAbvz0tA40gxCJEV4NCYM91WH/kfTA
	 INPWKvo3om+/JBtcjnwRypzAy+tCa53XAgY+PyKOptCV8WQwSxfLGCWlUEZhMzV71rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381611;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xY1nkDg2IpwVFir+kRbFBsCckD3WuLTYkTrLbROaLBo=;
	b=Zv2Z8BOvuq6kTRAarb5LqaW0m+54ckK5n/QQsaVZ1yV3MbQrsWAejCcRZjaYcSVyVEeF
	 WDyNWxooboT+SeQgLoR6nxMJvnQ/eDfJkV87fy+CpE0z26SmoKOSJKfiChYEJI64FIB6d
	 Mq+/TdkaeYcvg2QoX8x2bOx506jWeDS9JoLqCZAzDEbRxkGLU+dry2pLCHH/qDrRyWpjH
	 O/B71bZDkKIFLadJO1WIHYIoY14vmN5E51EbwYpqFyML7fuT7GRAAyx1Jj7ce79w5RYS0
	 DT6v4NBlsLHXjRNcDkTVrMSG/HaZ5WhChe6t2mJPGe5H/Z6/oEGpaonF82Wz1QcYvYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HesLf6bS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B019606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HesLf6bS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8DD31F00936;
	Wed, 16 Dec 2026 00:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381610;
	bh=xY1nkDg2IpwVFir+kRbFBsCckD3WuLTYkTrLbROaLBo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HesLf6bSI+o/zpygYwiBOfhY0eOYvrFqFCOQ9U8fhH13vO85DqL+Mzsj7D9lUvPrH
	 fFUIup3jPoumXCHcrwmdq1e3/xOPg1CZUMQhM1wFMFAkl128IHGQbjmKLZ/qxrEUEu
	 yp2HC0sfAxtRHu4CcCK3JEE437aBE4Txg5unBtiA=
Date: Tue, 15 Dec 2026 16:40:10 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,
	shikemeng@huaweicloud.com,nphamcs@gmail.com,kasong@tencent.com,
	chrisl@kernel.org,baoquan.he@linux.dev,baohua@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213102944.90268-1-baohua@kernel.org>
References: <20261213102944.90268-1-baohua@kernel.org>
Subject: [merged mm-stable] mm-swap-remove-unused-swap_entry_order.patch removed from -mm tree
Message-Id: <20261216004010.C8DD31F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/swap: remove unused swap_entry_order()
has been removed from the -mm tree.  Its filename was
     mm-swap-remove-unused-swap_entry_order.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: mm/swap: remove unused swap_entry_order()
Date: Sun, 13 Dec 2026 18:29:44 +0800

Commit 270f095179ff ("mm, swap: add folio to swap cache directly on
allocation") removed put_swap_folio(), the last user of
swap_entry_order().  Drop the unused macro.

Link: https://patch.msgid.link/20261213102944.90268-1-baohua@kernel.org
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Youngjun Park <youngjun.park@lge.com>

 mm/swap.h |    2 --
 1 file changed, 2 deletions(-)

--- a/mm/swap.h~mm-swap-remove-unused-swap_entry_order
+++ a/mm/swap.h
@@ -30,10 +30,8 @@ struct swap_io_ctx;
 
 #ifdef CONFIG_THP_SWAP
 #define SWAPFILE_CLUSTER	HPAGE_PMD_NR
-#define swap_entry_order(order)	(order)
 #else
 #define SWAPFILE_CLUSTER	256
-#define swap_entry_order(order)	0
 #endif
 
 extern struct swap_info_struct *swap_info[];
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-swap-update-stale-comments-in-get_swap_device.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

