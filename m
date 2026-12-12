Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065501;
	b=Zgpuh9hnVxzabSkYm8qKAJcU9qwlNomlP+HpnVfAsGYXTU/23awVqrMdOhHytRLttLzi
	 rr15dGnMkC2ugk139IsQtwkhDarxjBBhEi97i67okFKe7tDlBy+VGFfeXhMoemwp7lafF
	 yWOUZv7anABRi6Uu+G65ltWMslk1aTWj4BwXTUnBhuRj8niFne7kg2g/6u29TsY8/YSnt
	 RZQDnNUEw3/0jk9bAwOTmWYS6iXyYxmTafsPbqBiZ8mzd/LFXPuYPNC/e+ZqyW9JDIIlg
	 1GE2dK3oTY3FasKLFSqZm/jIlKrpaEXc2TyGcdnG3NZ7I+HHxa42FMq3pSpAUMGtgFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065501;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ar+kZI8nsOK167iIG1N7qi/mdP79CbTdvfFk7Kr4Xrc=;
	b=nF2Pq08/Po/UiNSXKisvgWnLj94ttfIytfXm/GFrOJQIbtmyLQlMyMprRWjsHlj6ioXu
	 zUiIFv3ZlmWt0RAKDswZeXbDn/3IAss8FNUS2FggAVofz77/Fd3avckkQRH6KPqzizuwR
	 4p/LIFWHP8I0Go8bO8bPe83aZlchSeA4l6iyYIF7PvrQlEx3qNdVCx0pNNseysps5tBoq
	 PYaxis1icLy4m6j/wrdlPE1IbAgu71FyTXYjYariaEaBDLJfbztoHeXAcUBPGduWCEqE9
	 JJK0U5tl27WMpHHzVjqAkAJeZNZKbVyMKQhW74R48J8xHds02ltttw23810pq7GbHfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oWNsCFFJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9AF606A327;
	Sat, 12 Dec 2026 08:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oWNsCFFJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5240A1F01564;
	Sat, 12 Dec 2026 08:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065501;
	bh=ar+kZI8nsOK167iIG1N7qi/mdP79CbTdvfFk7Kr4Xrc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=oWNsCFFJQLZ8cnYlTTvG72REpzoUOXvUz980RUDVgZp/vGWtSJvuvxS8dQyIbnYgB
	 XeZ2QBVD/gSWSK/JxqmuwurDO0MV5hx0jY7NwW90dk1vf6h+K++j94WIZl68iUS4eq
	 NITgltAtfJzNG8GoABpWTtNAjIrfkoq3FvRhtoUY=
Date: Sat, 12 Dec 2026 00:51:40 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,usama.anjum@arm.com,
	stable@vger.kernel.org,pfalcato@suse.de,ljs@kernel.org,liam@infradead.org,
	jannh@google.com,chris@chrisdown.name,matthewsalsamendi@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118-pagemap-walk-end-v2-1-94cd92d838b3@gmail.com>
References: <20261118-pagemap-walk-end-v2-1-94cd92d838b3@gmail.com>
Subject: [merged mm-stable] fs-proc-task_mmu-reset-walk_end-before-each-pagemap-walk.patch removed from -mm tree
Message-Id: <20261212085141.5240A1F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/proc/task_mmu: reset walk_end before each pagemap walk
has been removed from the -mm tree.  Its filename was
     fs-proc-task_mmu-reset-walk_end-before-each-pagemap-walk.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Matthew Salsamendi <matthewsalsamendi@gmail.com>
Subject: fs/proc/task_mmu: reset walk_end before each pagemap walk
Date: Tue, 17 Nov 2026 16:26:17 -0800

Patch series "fs/proc: fix PAGEMAP_SCAN walk_end after a buffer refill",
v2.


This patch (of 2):

When PAGEMAP_SCAN resumes after filling its buffer, it can return ranges
beyond a stale walk_end. This aborts a production game server during
dirty-page tracking.

Reset walk_end before each walk so a completed scan reports the end and
a partial HugeTLB write-protect request keeps its retry address.

Codex assisted with diagnosis, validation and this message.

Link: https://lore.kernel.org/20261118-pagemap-walk-end-v2-0-94cd92d838b3@gmail.com
Link: https://patch.msgid.link/20261118-pagemap-walk-end-v2-1-94cd92d838b3@gmail.com
Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
Signed-off-by: Matthew Salsamendi <matthewsalsamendi@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Chris Down <chris@chrisdown.name>
Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: <stable@vger.kernel.org> # 6.7+

 fs/proc/task_mmu.c |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/proc/task_mmu.c~fs-proc-task_mmu-reset-walk_end-before-each-pagemap-walk
+++ a/fs/proc/task_mmu.c
@@ -3198,6 +3198,7 @@ static long do_pagemap_scan(struct mm_st
 			mmu_notifier_invalidate_range_start(&range);
 		}
 
+		p.arg.walk_end = 0; /* Reset partial walks. */
 		ret = walk_page_range(mm, walk_start, p.arg.end,
 				      &pagemap_scan_ops, &p);
 
_

Patches currently in -mm which might be from matthewsalsamendi@gmail.com are


