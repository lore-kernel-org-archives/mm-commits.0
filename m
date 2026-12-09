Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795028;
	b=Ryf5wd0cQGTBbOv2svb0mQSiOlJLb5djs8JrPpInz1SXnSNsCeHcARMRorV9f+dvofeB
	 a5fvgtxVp+ui6cCfHmCpiphcV+cWxZSQgCcJdoIA1k0+HAIr6lXBSsXD+gJsh2d0CigPD
	 7d6fYYuUPIie1ngvheGALWFSGZhk3VYzdUMgPVgSD3bNd8gCa4lCrN3Jtu1pqwbMretjC
	 9z6iHSi3Xy9Zecz59PdZZxYvQe1LGEP635IDqHTL3z1TtXV75itDfLFtMJiSd3l+bKvgb
	 tD+/DdoogOaOX7Gq04NCC1qyob1j3v5iBzmDh21uhkOi96Jsv5kaqyqFRb9n/dCqbkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795028;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=K8qz0QondGVquKN1V7jtZeX2MxdEUAGr2JpP2APFb+c=;
	b=17uO6eOmlqKQ+RcvZ5o0CV3vx2k/i7VkzEK4w9fbNVBhDqxI89eSLsuKFfMcoeXJTVv7
	 CE5rDCouZC8EZKZc0TiNtZa05aHt/PMf9ZlQTFRT8wQD14b1fZylzcnRgjTCorLZyON+t
	 GX0MEN79Y0TQcQhreIbalUi+1A7spc2uFLeT7tRjowOXYEv8Ub41aNIcEZzZp9WKl/XCA
	 NdQtnV7Dy2Qxe8W7xBgCabYMPqdYxWI7G6gsg5B1gZ00YyM566Z89kdhpcgcBcLyYw4wa
	 0m3URiE7wCYAkZJa43zGV2ePoT0rWoP5HcesVNk2GCGLmML5Ffjw5WR8yFTREVoKcUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=y8evnD+z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892F9606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=y8evnD+z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C741F00936;
	Wed,  9 Dec 2026 05:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795028;
	bh=K8qz0QondGVquKN1V7jtZeX2MxdEUAGr2JpP2APFb+c=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=y8evnD+zs/nkn7wEcECdsy5FTuZnKRo/CgM+IYWLqHCfqpiH8lIIHYvBxn+jGUNd4
	 4NQUXtFF5/tfN4fpF1LR+QZzjooKB8/xpuxYGNR5Zs/SCjMu33uOJw79USMIMp3stM
	 Df9wNhzm2VPQK/DnuZKqT3DWXygwUnLf+5Rt6ZX0=
Date: Tue, 08 Dec 2026 21:43:47 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,manuelebnerli@mailbox.org,corbet@lwn.net,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103005940.91432-7-sj@kernel.org>
References: <20261103005940.91432-7-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-api-fix-verb-form.patch removed from -mm tree
Message-Id: <20261209054348.55C741F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/api: fix verb form
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-api-fix-verb-form.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: Docs/mm/damon/api: fix verb form
Date: Mon, 02 Nov 2026 16:59:36 -0800

It should be "All you need to do is include", not "including".

Link: https://patch.msgid.link/20261103005940.91432-7-sj@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>

 Documentation/mm/damon/api.rst |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/Documentation/mm/damon/api.rst~docs-mm-damon-api-fix-verb-form
+++ a/Documentation/mm/damon/api.rst
@@ -5,7 +5,7 @@ API Reference
 =============
 
 Kernel space programs can use every feature of DAMON using below APIs.  All you
-need to do is including ``damon.h``, which is located in ``include/linux/`` of
+need to do is include ``damon.h``, which is located in ``include/linux/`` of
 the source tree.
 
 Structures
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

