Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795029;
	b=tDnLxEF5ixh3S8s/G4Pex/7p3rrav1nK+S9VJKkTPgWnfAs8jnMZw0yrDFemkmoKu0Qd
	 qOIAzWCL0xvV3WJaKECSxuoiOwVBaUbwdPQ+TwbaasVwLP5zRT3eae2qBo2E0HVbMHjQb
	 HpTWG2LWMCfM/7FHsFMC/4gkVPFPQ2IdkR3R0oiOUmZf7n9HWTRYKPuoXh3BIKJ8q8G1A
	 pXn1C/qhyMNIQJla0o4A+WsO6LhJbseHb0+pMwCtnjk6N94XFiYYL04N8R0OpbGgVxw2w
	 khvo56MTD2riAnvSDa5X1N5JE/5sFAGYkLVE8Bp5FV/NtYsmOh9XSW+dQjQvGfoXbKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795029;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3kQ5I57jIPw8gzJ3a0xSsRAd5fYalEwTy6cZHEhpOQw=;
	b=BccX/W/9XcnTv/AoPKxjMYeNt0vgCZO2W7Wd9dSY1lgr2taUuqykiodbo+R6tEly0pb1
	 2FmKfoSp5JRszOB5/hP/eo8b7lXCb9mq3Dvhgki/8HWS+hR4R0BlbAv0oB5/i7+oVyZWr
	 KSstS3thZdYrStCCaVd1X8bYQ/qet2ELO16wY+8G1DYErM9JXqd552ScweR630rpMBj9q
	 2dfUgBTs/Siaw7Zo5AYqOgFOgrZ2DPjYf0ESJ2oH668n5kCF6yR1cSO28GpBMGGH8ZFvy
	 +Tp7+mpSs7hdH97fjYIBBlIkNTddef1xWq+idwLq14rpkPTTqMLzRQ23+wpAIccvx4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BZnLppjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6E1606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BZnLppjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860191F00936;
	Wed,  9 Dec 2026 05:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795029;
	bh=3kQ5I57jIPw8gzJ3a0xSsRAd5fYalEwTy6cZHEhpOQw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BZnLppjZpQ3VM7eX1XzX2NrEPO53udENf9BMwOcQM9ur+qEO7nhHLSyGoC9gWQnK3
	 ryhZ0wqWPzwa0C2o5qKPUzJ956aZnIN8gNV8ESMMiE2uws0G9HoruAIAMYu20N/L2Z
	 uQFHMSLKfc1M0uq1PmSyiiPq2mpgNkkuhw6Gmh3c=
Date: Tue, 08 Dec 2026 21:43:49 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,manuelebnerli@mailbox.org,corbet@lwn.net,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103005940.91432-8-sj@kernel.org>
References: <20261103005940.91432-8-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-maintainer-profile-fix-subject-verb-agreement.patch removed from -mm tree
Message-Id: <20261209054349.860191F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/maintainer-profile: fix subject-verb agreement
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-maintainer-profile-fix-subject-verb-agreement.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: Docs/mm/damon/maintainer-profile: fix subject-verb agreement
Date: Mon, 02 Nov 2026 16:59:37 -0800

"The DAMON maintainer usually work" should be "works".

Link: https://patch.msgid.link/20261103005940.91432-8-sj@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>

 Documentation/mm/damon/maintainer-profile.rst |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/Documentation/mm/damon/maintainer-profile.rst~docs-mm-damon-maintainer-profile-fix-subject-verb-agreement
+++ a/Documentation/mm/damon/maintainer-profile.rst
@@ -63,7 +63,7 @@ management subsystem maintainer.
 Review cadence
 --------------
 
-The DAMON maintainer usually work in a flexible way, except early morning in PT
+The DAMON maintainer usually works in a flexible way, except early morning in PT
 (Pacific Time).  The response to patches will occasionally be slow.  Do not
 hesitate to send a ping if you have not heard back within a week of sending a
 patch.
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

