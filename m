Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214999;
	b=YWZfWVweDOuSNwcbdo8ExAuTVcKf48NEKk15s/Flh6LakSS48Puxsae4fP1345rco8bp
	 3jmaiOHVshMLDCjBJruAvODg4A6jDsLd2wyepdBesnrNI0zgYqThTD8J34Msjxr53I+fA
	 N20YdenTzz8ij86Zpq1WV7TpI7TN6NYU9BOb/gScbJQWTGYtG1oH7LcuhWbLkUmB923LJ
	 9EQbM7X1qWdohqO6EhF83kl8D9XeOF8irkj300wVhKmBWyMMoK43xvRJLyxaAQ68JFH1J
	 Uz3w6epFvve8Aj683HREfdXkjmtHRFMr70tH8ahRu7TI5jGM61Jra8zXqBczsCW5NyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214999;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=DCplScNpoW2yCJYGHlE9u4DKyy9bc1uUJpOWVfYiKls=;
	b=mZ2L8BCspFhCwoTmhFpJq4w7bkiaf/KZCPyW70Im0mb+3zlRu69T8mCxSJYEjHb9iJZL
	 tZ36uVLi81wz+yZ8Grxq7P8z3nCzl5fBL/S/D7DZy7xPHZNIJ3CPxI4GeYfe9Y+8ZfTcQ
	 FtmsxPK51zaw0THoKOHmMJwdR2858V4tde1lmDdtTO3N/oQ2viRkZWZU3Q0QJhXNLuIGi
	 fgA8ywl3QziSpKl1RkQ5go31JWjqa/4151LIvAWbclih8AsKwaf9GLhZ81UgmH39xGEi7
	 02YRlI5EdJ0mD1+sxp3hffyRs0Kx2W+dcfA0TDvHX4satNNe/SrVvk7Wy8qqtPKSizw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UPBUSG4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0346606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 02:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UPBUSG4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 626871F01563;
	Mon, 14 Dec 2026 02:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797214998;
	bh=DCplScNpoW2yCJYGHlE9u4DKyy9bc1uUJpOWVfYiKls=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=UPBUSG4Hv5q/aGtghS4nySoDYOJsK3fdh+GkvjqSm7Kmp2nULrA8RUTYDG+6er5nC
	 m2Yog/sLyBSZc5r9butuaAmzoJ69D8TuimpYkKQLq2CrkdMJDt1B68nCqmtpxdtPTh
	 08YwecR+8EIbfUU0urrmAAkk+GPaqrUShq+54TvE=
Date: Sun, 13 Dec 2026 18:23:17 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,rppt@kernel.org,
	mhocko@suse.com,liam@infradead.org,david@kernel.org,ahuang12@lenovo.com,
	adrianhuang0701@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214021320.315-1-adrianhuang0701@gmail.com>
References: <20261214021320.315-1-adrianhuang0701@gmail.com>
Subject: + mm-early_ioremap-remove-unnecessary-kern_warning.patch added to mm-unstable branch
Message-Id: <20261214022318.626871F01563@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/early_ioremap: remove unnecessary KERN_WARNING
has been added to the -mm mm-unstable branch.  Its filename is
     mm-early_ioremap-remove-unnecessary-kern_warning.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-early_ioremap-remove-unnecessary-kern_warning.patch

This patch will later appear in the mm-unstable branch at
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
From: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Subject: mm/early_ioremap: remove unnecessary KERN_WARNING
Date: Mon, 14 Dec 2026 10:13:20 +0800

WARN() already handles the warning log level, so explicitly specifying
KERN_WARNING is unnecessary.

Remove the redundant KERN_WARNING argument.

Link: https://patch.msgid.link/20261214021320.315-1-adrianhuang0701@gmail.com
Signed-off-by: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Adrian Huang <ahuang12@lenovo.com>

 mm/early_ioremap.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/early_ioremap.c~mm-early_ioremap-remove-unnecessary-kern_warning
+++ a/mm/early_ioremap.c
@@ -99,7 +99,7 @@ static int __init check_early_ioremap_le
 		if (prev_map[i])
 			count++;
 
-	if (WARN(count, KERN_WARNING
+	if (WARN(count,
 		 "Debug warning: early ioremap leak of %d areas detected.\n"
 		 "please boot with early_ioremap_debug and report the dmesg.\n",
 		 count))
_

Patches currently in -mm which might be from adrianhuang0701@gmail.com are

mm-early_ioremap-remove-unnecessary-kern_warning.patch

