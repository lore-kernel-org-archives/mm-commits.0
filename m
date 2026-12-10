Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946215;
	b=FZa+q+vBKjUfAjV3ybfLGLHIw03h48G8BY86OGISB0EUSuAwldVBiugYxVt1uJkQPXOM
	 4RiXvssx7iJE0cDkxMcAEUtgbhiUXEjZMhhRx1srWTVj/vEbA9VlpOdAEb5hbxBprroJg
	 VZCNFI4pRGt3sX5OeXV0YbOSyeu11nSc87nL2q/eRPjBK9NTUrhpVE1UXzgQA+a/TaSZg
	 HbdsGOIFCwjC2Nit65Pc9pnflzIwyECaiSDDfOCrzEvjKR2w1u8FFmVTXOpZ1ncxmBH+p
	 IzKhXuzPO2fUS6WtYG2M+QTp5msxtbJCKmWUSY/g5GFxORZkwMwlM22oeRI2gMshgWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946215;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aktBgpJ5N4T3CvTM33nS6OjLGJwv3wvfVuXdSVMuyTY=;
	b=yxs9JugOj3Uoy0QWV93H5yEjwiFOL7mD5TS+vks66ccwHNcce0yBfaTfM1I/fpqZQM6R
	 9So6qBVTpln2BL5p937ch17DoSfyFBfUoNqEYnSsVrF9Enoa7mZbKoQYb4Sl7d1JzIycS
	 82cMcRvZf9mxTMDYyHKKcYllaRxValOf7Mrx1blpUe+GYvvH26d8WD8odLXUJqbL+UAnd
	 M3Kjn354PUvRHCZk3v8RNIY0n4T5LWpa8zz8rzcFrrVa7UgRgiKBZDxkukjyQ0CdCdgaU
	 QV3tz4LCyVykPgt8sLKhHTQWjHIeUiuFyJkqwYSHsEYZesWQtUHLyXHctXS0ZZsE8Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MHCKqZnh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1855A606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MHCKqZnh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 964A61F0092B;
	Thu, 10 Dec 2026 23:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946214;
	bh=aktBgpJ5N4T3CvTM33nS6OjLGJwv3wvfVuXdSVMuyTY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MHCKqZnhtOx74oVzoInUezG14gAYBWR3vMj338Vs+KCDrH8frbajQLilean/tZguN
	 jkwOFJRiESXMYaeBBqwzczdWVzjb7ePgtEFq9nr8AIf4E7CO/d/9EGvPvZqZ3uE34C
	 aCZ1RUMs6JhctDQr/IIfu6WbsZi6lA81ddZGcTTM=
Date: Thu, 10 Dec 2026 15:43:34 -0800
To: mm-commits@vger.kernel.org,akinobu.mita@gmail.com,ekffu200098@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118164303.97840-1-ekffu200098@gmail.com>
References: <20261118164303.97840-1-ekffu200098@gmail.com>
Subject: [merged mm-nonmm-stable] fault-injection-fix-typo-in-failcmdsh.patch removed from -mm tree
Message-Id: <20261210234334.964A61F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fault-injection: fix typo in failcmd.sh
has been removed from the -mm tree.  Its filename was
     fault-injection-fix-typo-in-failcmdsh.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Subject: fault-injection: fix typo in failcmd.sh
Date: Thu, 19 Nov 2026 01:43:02 +0900

The failslab debugfs file is cache-filter, not cache_filter.

Link: https://patch.msgid.link/20261118164303.97840-1-ekffu200098@gmail.com
Fixes: c24aa64d169b ("fault-injection: add tool to run command with failslab or fail_page_alloc")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Akinobu Mita <akinobu.mita@gmail.com>

 tools/testing/fault-injection/failcmd.sh |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/fault-injection/failcmd.sh~fault-injection-fix-typo-in-failcmdsh
+++ a/tools/testing/fault-injection/failcmd.sh
@@ -196,7 +196,7 @@ while true; do
 		shift 2
 		;;
 	--cache-filter)
-		echo $2 > $FAULTATTR/cache_filter
+		echo $2 > $FAULTATTR/cache-filter
 		shift 2
 		;;
 	--ignore-gfp-highmem)
_

Patches currently in -mm which might be from ekffu200098@gmail.com are


