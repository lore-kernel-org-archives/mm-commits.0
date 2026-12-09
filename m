Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795023;
	b=TLMBgcwlNycLcRcxi4PmGVHz6buRkn48mX4j8AwuFCL5kMWFY4XFQXXNN69Ay9ZW3dhs
	 uM+UKpG5mMmUl16Q0yOc+U4fq4qiQzhMYUhnTBmrk0WMof/J8hZuAqsdtStdWplkUeakb
	 bEpc2xxg8lP4g73WHZDPkMob0xS+VOFDpmX5rtnlwuIecDcOqdU4fkyrNTYEyK8Pj/B7N
	 m+GdiMXv1Be3ghkMRUUO1ZUAd7beO7rdOspECx0Pv2socuOyU6l7fI8GyHKdnqYMLl4zb
	 8Va88Nz3RwXxhvKKuLOqmTqxMz23FvJ/JG+PewOA8gkan7Oy7nb40VHwhclmdlVliYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795023;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fpgmcNd2V4spMmSzl54qSVcEUp87Cf5prjrpKWyqr1A=;
	b=Qiuqpe8ZIoisObAnvfHXyf8osxAI35uLtqsb3im9tjc3GZMdF3f7q5zzLBf/JAdQ9RrP
	 IpVSB5afHgmBE/DzCVYBJ1buOelBGyFvC5DkFuL8TbKeVen+oqp+v14tA2tpYJusKuFJT
	 N1ePwXPU9SrICp8nitvaL94KHYKuU+kCnI+MLLSRoaqEaAdvX+b0RXl+kEL0y2/mAAPHz
	 1LECKlgdV2Kz7YbET4Y6jLysfnoFBSO1EV6Ph6VVYqkZu4YghwcS6v8+jqjqB6iAbhzg/
	 TByU+mISRoFC1bEFP+KGQJw7MKFeN/kOHjXCFjibfRCDPXpZxl0KNut/ExC51JnQGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UP5Eh8Q7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF12E606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UP5Eh8Q7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 891A61F0092B;
	Wed,  9 Dec 2026 05:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795023;
	bh=fpgmcNd2V4spMmSzl54qSVcEUp87Cf5prjrpKWyqr1A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=UP5Eh8Q7G3W11tMlJOesE/Z9MtEYB4BLJlpbcWSO1oQ4Qr8lywbQIbwKkyXrGQKab
	 aDcEFQvTTMLAawFw9r6ym7OM1V+zNJBlx8uANJEFu/Jiw3IGZIeK6Gvb8geeqOXg99
	 pOOKrSs7WQezDZQ3BUuq4hmq4mZa2Hd/qnDwby2s=
Date: Tue, 08 Dec 2026 21:43:43 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,manuelebnerli@mailbox.org,corbet@lwn.net,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103005940.91432-3-sj@kernel.org>
References: <20261103005940.91432-3-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-stat-fix-pronoun-agreement.patch removed from -mm tree
Message-Id: <20261209054343.891A61F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/stat: fix pronoun agreement
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-stat-fix-pronoun-agreement.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: Docs/admin-guide/mm/damon/stat: fix pronoun agreement
Date: Mon, 02 Nov 2026 16:59:32 -0800

"converts it" refers to the access events, so I think it should be
"them".  Rewrap the paragraph while at it.

Link: https://patch.msgid.link/20261103005940.91432-3-sj@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Manuel Ebner <manuelebnerli@mailbox.org>
Reviewed-by: Manuel Ebner <manuelebnerli@mailbox.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>

 Documentation/admin-guide/mm/damon/stat.rst |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/Documentation/admin-guide/mm/damon/stat.rst~docs-admin-guide-mm-damon-stat-fix-pronoun-agreement
+++ a/Documentation/admin-guide/mm/damon/stat.rst
@@ -41,8 +41,8 @@ enabled
 
 Enable or disable DAMON_STAT.
 
-You can enable DAMON_STAT by setting the value of this parameter as ``Y``.
-Setting it as ``N`` disables DAMON_STAT.  The default value is set by
+You can enable DAMON_STAT by setting the value of this parameter to ``Y``.
+Setting it to ``N`` disables DAMON_STAT.  The default value is set by
 ``CONFIG_DAMON_STAT_ENABLED_DEFAULT`` build config option.
 
 Note that this module (damon_stat) cannot run simultaneously with other
@@ -68,10 +68,10 @@ estimated_memory_bandwidth
 Estimated memory bandwidth consumption (bytes per second) of the system.
 
 DAMON_STAT reads observed access events on the current DAMON results snapshot
-and converts it to memory bandwidth consumption estimation in bytes per second.
-The resulting metric is exposed to user via this read-only parameter.  Because
-DAMON uses sampling, this is only an estimation of the access intensity rather
-than accurate memory bandwidth.
+and converts them to memory bandwidth consumption estimation in bytes per
+second.  The resulting metric is exposed to user via this read-only parameter.
+Because DAMON uses sampling, this is only an estimation of the access intensity
+rather than accurate memory bandwidth.
 
 memory_idle_ms_percentiles
 --------------------------
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

