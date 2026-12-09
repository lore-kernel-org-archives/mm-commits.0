Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836973;
	b=jrj8DZPL50LD8JJoDZuxoR9c4h2yeMp43VPJbSehTIh7EQ0eqDZKUYIfo6wjzwh2oBDi
	 tsAxTlgVkBrBPYcWC9sq/FtKQjhnzTplz97ATzLQbYnrto+0sW4qtrNwKlyJj4WEsv/AW
	 iwgfhcvZTb8WkCSXQFLvHOrow3pghtK2uwrqVLiR9Aql57I59YRJyGIPxAReqsMrscls/
	 TWAlmp+Fdwu5JkHQ+IHUZvYCRMglK4bRnTPJpx/eI64LwUiDmcNlvVao3eGej0p6SOKtH
	 86D8Pv9rsTcBFNvEjIgQFka8tm7UldMdrZdpmmVqcswr04OEduknz/4RjuDoxcOv6Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836973;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=8ciVEQntc71H4ZcBV20M2tae+H4v6n5a54xX/xsR0ek=;
	b=24hEwEOYoMB+hm/2BWITFJk68qgzqaIpwubqo4XUwpii5XQxYnPDY1b8RmfNQW2/bDwG
	 eW1WepcKmwYiOwm7gs06mglB7RbUMvfzTWWxmZ7WrOEdO+wQat9WLxBuNiZzyuCrM6aAi
	 0FJ20NjVzhFHJUWuMTdYO6BKLzA4IFFln1207uj1h0QQTreHiY9BwPE74k1ytVLdiIq6L
	 bdJ6ZV4BaixU1/26gnlBoD9cE8v3Cm3xU99hBul6fPicEJlkQpvIcdFAue6+DmMqdOmDN
	 4RVZ710FtzQTtO4ufEXvAqIG8VEpqP/hxavN1VeIEMKtgLrBPPt9jLPj+6cGawxB+Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MzGYucYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBC0606A330;
	Wed,  9 Dec 2026 17:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MzGYucYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E191F00A06;
	Wed,  9 Dec 2026 17:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836973;
	bh=8ciVEQntc71H4ZcBV20M2tae+H4v6n5a54xX/xsR0ek=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MzGYucYTCF49JgIJQ67MdN8ol6uPyFRKd06SQPe6rl98/2QV8/QmHDsGP1YvzMHY8
	 Q8KJd3VB/ChDKGbUp1srDI6iu3Cg0E+3818jaki5UzNESYlVqoiBaz+8z4L5ZAKy21
	 HQKkCNBxs6SpOq2ka4NGHW1HIjkm32+l2F9Y4YrQ=
Date: Wed, 09 Dec 2026 09:22:52 -0800
To: mm-commits@vger.kernel.org,yuantan098@gmail.com,yifanwucs@gmail.com,
	tomapufckgml@gmail.com,stable@vger.kernel.org,
	schuster.simon@siemens-energy.com,n05ec@lzu.edu.cn,manfred@colorfullife.com,
	ljs@kernel.org,kees@kernel.org,enjou1224z@gmail.com,david@kernel.org,
	dave@stgolabs.net,bird@lzu.edu.cn,arnd@arndb.de,caoruide123@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <849fb1fdecd1cc241fd5b032602dbffa90f9dd93.1778477179.git.caoruide123@gmail.com>
References: <849fb1fdecd1cc241fd5b032602dbffa90f9dd93.1778477179.git.caoruide123@gmail.com>
Subject: [merged mm-nonmm-stable] ipc-sem-fix-used_sems-overflow-in-newary.patch removed from -mm tree
Message-Id: <20261209172253.59E191F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc: sem: fix used_sems overflow in newary()
has been removed from the -mm tree.  Its filename was
     ipc-sem-fix-used_sems-overflow-in-newary.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ruide Cao <caoruide123@gmail.com>
Subject: ipc: sem: fix used_sems overflow in newary()
Date: Mon, 11 May 2026 18:42:53 +0800

newary() checks the namespace-wide semaphore limit using a signed
addition of used_sems and nsems.  If that addition overflows, the
comparison can fail to reject a request which exceeds sc_semmns.

The default semaphore limits cannot trigger this overflow.  It requires
raised limits and substantial existing allocations.  sem_alloc()
separately bounds each array's allocation size, so a single enormous
request is insufficient to demonstrate a successful quota bypass.

With enough memory, semget() can succeed instead of returning ENOSPC,
allowing allocations beyond the namespace semaphore quota and
increasing memory pressure.  The wrapped used_sems count can also cause
SEM_INFO to report a negative semaphore usage count.

Use check_add_overflow() before comparing the new total against
sc_semmns, rejecting overflow with ENOSPC.  The existing writer lock
covers both the check and the later accounting update.

Link: https://patch.msgid.link/849fb1fdecd1cc241fd5b032602dbffa90f9dd93.1778477179.git.caoruide123@gmail.com
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <n05ec@lzu.edu.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Yuan Tan <yuantan098@gmail.com>
Reported-by: Yifan Wu <yifanwucs@gmail.com>
Reported-by: Juefei Pu <tomapufckgml@gmail.com>
Reported-by: Xin Liu <bird@lzu.edu.cn>
Tested-by: Ren Wei <enjou1224z@gmail.com>
Acked-by: Davidlohr Bueso <dave@stgolabs.net>
Cc: David Hildenbrand <david@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Kees Cook <kees@kernel.org>
Cc: Simon Schuster <schuster.simon@siemens-energy.com>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: <stable@vger.kernel.org>

 ipc/sem.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/ipc/sem.c~ipc-sem-fix-used_sems-overflow-in-newary
+++ a/ipc/sem.c
@@ -535,11 +535,13 @@ static int newary(struct ipc_namespace *
 	key_t key = params->key;
 	int nsems = params->u.nsems;
 	int semflg = params->flg;
+	int total_sems;
 	int i;
 
 	if (!nsems)
 		return -EINVAL;
-	if (ns->used_sems + nsems > ns->sc_semmns)
+	if (check_add_overflow(ns->used_sems, nsems, &total_sems) ||
+	    total_sems > ns->sc_semmns)
 		return -ENOSPC;
 
 	sma = sem_alloc(nsems);
_

Patches currently in -mm which might be from caoruide123@gmail.com are


