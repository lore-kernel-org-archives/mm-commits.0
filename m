Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795003;
	b=i84PEvwayYbTpcj9HqXXXqgxSpEDEzGYlhw6Ej90RgcMZiXblSNVZO4fSSlqTLJfaj29
	 f1qquxbUPKVg92kdO6kdn0KyibBb2fJK3OGJZVZy6MBE3MO63j2W96YfoVxq7dsfFsE9p
	 jljKDdOhaMvWGCEhwNGe8xikQQfjmc2qeh9SukfmU90zpS+Fpao43TJutkfZNZA6AoylM
	 s4fMql2+j2euo5K70R6RsA+PpnVD68Ma5boIYB+x/DTss5oGh0EPoeffizTqGWJeliY+w
	 4jJuOdjWf2gRwLywWRazt+KS+lrPA01CTi8PlRcq9sqFq5n4MQGIcd53eM+iTbITcpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795003;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gTgQclkeOidz6gJ6siKPvrFjJvYJ33aEMMyyF+Khroo=;
	b=rqMJueiNfs1W3bQIb8lz+HV5SKgO4PPYSicbD1BbRdomI8AARLpCANI1fEWgjlIyENXx
	 kUtspUyYheboSCgSzzqMXxRsu1sun+EpzxHCOb9ZfYdgElwCUbZciNF+Wix0Sn62NPDzR
	 NzHiDNY2jYU2hp7ivU851+6JWmnvsQ0TzU5BZMmjPETLCbxO0SKHltg72M7EeIMjro3Dn
	 zhFp0syd45esOiy96xNal1j9yqfSzUqaWgCIqXBdiLXrlo7MyFhx4Zi2JLCTeK9AH1nmV
	 lxp9M2Dznu4GPSWo1Te2/+k2SP3cVerRdRAASv4TsmGkKKNTKLc6UgqG3xokO3Bb/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YlnWmbAP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4E0606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YlnWmbAP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745C81F00936;
	Wed,  9 Dec 2026 05:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795003;
	bh=gTgQclkeOidz6gJ6siKPvrFjJvYJ33aEMMyyF+Khroo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=YlnWmbAP1vfsUVnR7qzoUx11FNIPa29gmiKfyXt7Lg9eahoHkHktioIeYY+nziGYa
	 wEnONig38mtR7B7zjKlZMFEWg+sTCFeSyWAfi0GRT+ifYcEnQxnJsvwqDI6DjYiK6M
	 7p5pwXFHAv3D+mk47KqGOghu3+h1nMD8zIZBWnak=
Date: Tue, 08 Dec 2026 21:43:23 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,sh@gentwo.org,
	ruanjinjie@huawei.com,lienze@kylinos.cn,jm5905938@gmail.com,
	jaeyeon.lee.dev@gmail.com,adrianhuang0701@gmail.com,
	manuelebnerli@mailbox.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102150757.93058-8-sj@kernel.org>
References: <20261102150757.93058-8-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-reclaim-fix-typo-and-grammar.patch removed from -mm tree
Message-Id: <20261209054323.745C81F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/reclaim: fix typo and grammar
has been removed from the -mm tree.  Its filename was
     mm-damon-reclaim-fix-typo-and-grammar.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Manuel Ebner <manuelebnerli@mailbox.org>
Subject: mm/damon/reclaim: fix typo and grammar
Date: Mon, 02 Nov 2026 07:07:54 -0800

DAMON_RCLAIM -> DAMON_RECLAIM
set as -> set to

Link: https://patch.msgid.link/20261102150757.93058-8-sj@kernel.org
Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
CC: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>

 mm/damon/reclaim.c |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

--- a/mm/damon/reclaim.c~mm-damon-reclaim-fix-typo-and-grammar
+++ a/mm/damon/reclaim.c
@@ -19,8 +19,8 @@
 /*
  * Enable or disable DAMON_RECLAIM.
  *
- * You can enable DAMON_RCLAIM by setting the value of this parameter as ``Y``.
- * Setting it as ``N`` disables DAMON_RECLAIM.  Note that DAMON_RECLAIM could
+ * You can enable DAMON_RECLAIM by setting the value of this parameter to ``Y``.
+ * Setting it to ``N`` disables DAMON_RECLAIM.  Note that DAMON_RECLAIM could
  * do no real monitoring and reclamation due to the watermarks-based activation
  * condition.  Refer to below descriptions for the watermarks parameter for
  * this.
@@ -31,9 +31,9 @@ static bool enabled __read_mostly;
  * Make DAMON_RECLAIM reads the input parameters again, except ``enabled``.
  *
  * Input parameters that updated while DAMON_RECLAIM is running are not applied
- * by default.  Once this parameter is set as ``Y``, DAMON_RECLAIM reads values
+ * by default.  Once this parameter is set to ``Y``, DAMON_RECLAIM reads values
  * of parameters except ``enabled`` again.  Once the re-reading is done, this
- * parameter is set as ``N``.  If invalid parameters are found while the
+ * parameter is set to ``N``.  If invalid parameters are found while the
  * re-reading, DAMON_RECLAIM will be disabled.
  */
 static bool commit_inputs __read_mostly;
@@ -92,11 +92,11 @@ module_param(quota_autotune_feedback, ul
 /*
  * Auto-tune monitoring intervals.
  *
- * If this parameter is set as ``Y``, DAMON_RECLAIM automatically tunes DAMON's
+ * If this parameter is set to ``Y``, DAMON_RECLAIM automatically tunes DAMON's
  * sampling and aggregation intervals.  The auto-tuning aims to capture
  * meaningful amount of access events in each DAMON-snapshot, while keeping the
  * sampling intervals 5 milliseconds in minimum, and 10 seconds in maximum.
- * Setting this as ``N`` disables the auto-tuning.
+ * Setting this to ``N`` disables the auto-tuning.
  *
  * Disabled by default.
  */
@@ -151,7 +151,7 @@ static unsigned long addr_unit __read_mo
 /*
  * Skip anonymous pages reclamation.
  *
- * If this parameter is set as ``Y``, DAMON_RECLAIM does not reclaim anonymous
+ * If this parameter is set to ``Y``, DAMON_RECLAIM does not reclaim anonymous
  * pages.  By default, ``N``.
  */
 static bool skip_anon __read_mostly;
_

Patches currently in -mm which might be from manuelebnerli@mailbox.org are


