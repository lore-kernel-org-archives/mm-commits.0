Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795102;
	b=sQSfCSWVat98R92spid4rmI/kodA+rjTLhOCNlqC8Cjzq7kGto7PMt9KapR+0u5CuhyN
	 y8KDtd/pVmvZplxe4PCbGVSenwsOjgEbFhQRlIoPqSFh04DxywjzEiUntyOn9nYcoQi+b
	 UOUPW0UExJij+tbcTicTDsCD28fBbviS7G5ZeBsI5ytOGhdq4N+Lf2XED6oit4LissGoD
	 2SOqX3Epl/Wrr553HGU9zEbQr0xqy71+tklZ0b7Giy8eAhvZFEI1k3tPkbYlG+DW3NO4c
	 ov1oWDsgCkiICYzqILY2jPt482CB0gWJ93cDcbl4l7q7U31JOhAeJ5H5mo6mXNefJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795102;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=LDU7ZiuWMZXkByWH8bYq3Ef3IgUeZ12X/dJoyegdl40=;
	b=FvqD1DEhl4HW7VMUVPl+iTx6Qf8pvgfE14bfPr8fb5MR/A049eutUyJwlimLavPuvZOx
	 mw72HptvxnZ9QGqCym/eyxjj3RzqRnThB7RJHiE/wblafxuzXqTvDwsL2rUsQxngh6npz
	 tBAEKbftSOO8XfUqMlq+4+KRH46+YLmGMeglSwN+xwr4yg2EdX6iPtUGABVF6SFfVTkE8
	 iuTT0/10/Su0lHfNX5UthvbI9QBeMy/51c4+Cqo0D4+Ut6OvspII7JEIY/TRTNbpPaAc4
	 h235hIlE/1YauY/e4u4M8Jv/zHi46DCRiRB8mhqTjK7Mn31gq80uI/r+bBEcFoi7q7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1EF9E08k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A322606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1EF9E08k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BC001F00A07;
	Wed,  9 Dec 2026 05:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795102;
	bh=LDU7ZiuWMZXkByWH8bYq3Ef3IgUeZ12X/dJoyegdl40=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1EF9E08kydTAFs0Wao5ni+H+0hoE81OYvn3KX4Ca7qWLhADM7VlfHzQ5ODGF2Fm1C
	 4hr6PrYB8+/PcrtTpAtU5u/hg4SHtIVHjc3JqMsvs0G4dibX2k2vNulCBlhelRzpYs
	 rWI167RB7wcmfpXGxIinQHF8dSyyuLuM/HcbUeAw=
Date: Tue, 08 Dec 2026 21:45:01 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,joannelkoong@gmail.com,
	jack@suse.cz,thnkslprpt@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261108085456.2093096-2-thnkslprpt@gmail.com>
References: <20261108085456.2093096-2-thnkslprpt@gmail.com>
Subject: [merged mm-stable] mm-page-writeback-avoid-unnecessary-strictlimit-background-wakeups.patch removed from -mm tree
Message-Id: <20261209054502.0BC001F00A07@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/page-writeback: avoid unnecessary strictlimit background wakeups
has been removed from the -mm tree.  Its filename was
     mm-page-writeback-avoid-unnecessary-strictlimit-background-wakeups.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Avi Weiss <thnkslprpt@gmail.com>
Subject: mm/page-writeback: avoid unnecessary strictlimit background wakeups
Date: Sun,  8 Nov 2026 10:54:57 +0200

balance_dirty_pages() includes pages under writeback in gdtc->wb_dirty
when checking the per-wb background threshold for strictlimit BDIs. 
However, wb_over_bg_thresh() only considers reclaimable dirty pages when
deciding whether to start more background writeback.

This can repeatedly wake the background worker even when there are too few
dirty pages to write.  In a 15-second FUSE writeback test, background
wakeup requests dropped from 2657 to 682 (74% drop), while writeback_start
events remained nearly unchanged at 99 and 98.

Check wb_over_bg_thresh() before starting background writeback through the
strictlimit condition.  Leave the global background threshold check and
the wakeup required for dirty throttling unchanged.

Link: https://patch.msgid.link/20261108085456.2093096-2-thnkslprpt@gmail.com
Fixes: 0437906841d0 ("mm: start background writeback based on per-wb threshold for strictlimit BDIs")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joanne Koong <joannelkoong@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>

 mm/page-writeback.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/mm/page-writeback.c~mm-page-writeback-avoid-unnecessary-strictlimit-background-wakeups
+++ a/mm/page-writeback.c
@@ -1827,9 +1827,15 @@ static int balance_dirty_pages(struct bd
 			balance_domain_limits(mdtc, strictlimit);
 		}
 
+		/*
+		 * gdtc->wb_dirty includes pages under writeback, so use it as
+		 * a cheap preliminary check before wb_over_bg_thresh() decides
+		 * whether background writeback is needed.
+		 */
 		if (!writeback_in_progress(wb) &&
 		    (nr_dirty > gdtc->bg_thresh ||
-		     (strictlimit && gdtc->wb_dirty > gdtc->wb_bg_thresh)))
+		     (strictlimit && gdtc->wb_dirty > gdtc->wb_bg_thresh &&
+		      wb_over_bg_thresh(wb))))
 			wb_start_background_writeback(wb);
 
 		/*
_

Patches currently in -mm which might be from thnkslprpt@gmail.com are

reboot-validate-reboot-cpu-against-the-possible-mask.patch

