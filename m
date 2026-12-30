Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661856;
	b=Br1Nkul7nvTDY7m/Z2TG4niaAgwwVveN6CZKb94dtiJivxPbq6VCAdepHNVzlzlYc35l
	 Z3uRbH9W3BVS16ugEyA0ToW8qxpVMaCvK0aqLpIj/gDo+ChWgog4XKolMztZbaXUJ1XBq
	 0fWJsSe0SQDjaiPnURllvGwP4bztqvSsxCgv0OSnRA3KL5jvy38NuJKDWQ3iFfCyjoMx0
	 aKQCODAIAJ4mFQLvd3AsJPhBDdgMG/xVYC7Iy3Ib0TbkCOOA7KsZ7oNCA1a5nQHaqyztn
	 1UpXGw0OP5u5GTqnnZVcF7Troif0Y6+oCTHwqo+kuM/6fLB8WhVQwjvl5W3LmdRZpJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661856;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rycvJB9Mfa4qrRD0MR5UR65y5pw/FAyoBEThPQhiXQo=;
	b=zfNTH5SbRX0wJtQV8ZUmK23kt1XCUgAnY/BD6IpZwZyYoTWr9zVmF6kR8C5R4tZAUWa3
	 yhXI2e0QZAbqslrHQPoZqIqPY6IcvkSxUUlgQg7ftd0pwXjXIBSsDPdXCOKbKrj7l4b7h
	 CjKnjNmjn2bbKgH2Oz1C7y9Xcabg9oD2ycN1wgte5GvDk7gJVL99bAI/fv2buyiD/rgfz
	 Am+TN15if6WYtezTNFdfRK74pNekcWu25c00zeOdQVoald+mt7sjGG9igI8hGagykyUv6
	 ylj5dTeTmnxzihsurNBIzWwTnZugny8kuwVJ/tsP91S0MB9KGH+d8nZJglz70Yk8cxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=C2PwAIqu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE76606A685
	for <mm-commits@vger.kernel.org>; Wed, 30 Dec 2026 20:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=C2PwAIqu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605D51F000DA;
	Wed, 30 Dec 2026 20:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798661855;
	bh=rycvJB9Mfa4qrRD0MR5UR65y5pw/FAyoBEThPQhiXQo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=C2PwAIquYtE6y/qPauxOQD7H7N6XZCEI8viFtXKSY278X4Qu0+uClhV8RB3PSRmf7
	 JNUil1lFl+RKvEui5skgjabCbWQZLF+FC/E784iL0yNOdCc/CKHwbTHwp1TJ7H2mck
	 mI0SJm7y5NzDXi520Mmv/n4sanlARXQ8OghI066Y=
Date: Wed, 30 Dec 2026 12:17:34 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,saileshnandanavanam@gmail.com,
	lienze@kylinos.cn,jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153021.90142-3-sj@kernel.org>
References: <20261124153021.90142-3-sj@kernel.org>
Subject: [merged damon.git] mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch removed from -mm tree
Message-Id: <20261230201735.605D51F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: skip apply_probes() when no probes are installed
has been removed from the -mm tree.  Its filename was
     mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch

This patch was dropped because it was merged into damon.git

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: mm/damon/core: skip apply_probes() when no probes are installed
Date: Tue, 24 Nov 2026 07:30:18 -0800

While measuring vaddr monitoring overhead, I noticed that kdamond calls
apply_probes() every sampling interval even if no probes are installed.
The vaddr callback walks the page tables for each region's sample, and
paddr looks up a folio and takes a reference if it can. There are no
probe hits to count in either case.

Skip the callback when the probe list is empty. Ordinary access checks
still run, and installed probes with zero weight are still applied.

Link: https://patch.msgid.link/20261124153021.90142-3-sj@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Sailesh Nandanavanam <saileshnandanavanam@gmail.com>
Cc: Enze Li <lienze@kylinos.cn>

 mm/damon/core.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/damon/core.c~mm-damon-core-skip-apply_probes-when-no-probes-are-installed
+++ a/mm/damon/core.c
@@ -4231,7 +4231,7 @@ static int kdamond_fn(void *data)
 
 		if (!access_check_disabled && ctx->ops.check_accesses)
 			max_merge_score = ctx->ops.check_accesses(ctx);
-		if (ctx->ops.apply_probes) {
+		if (ctx->ops.apply_probes && !list_empty(&ctx->probes)) {
 			if (time_after_eq(ctx->passed_sample_intervals,
 						next_aggregation_sis) &&
 					access_check_disabled)
_

Patches currently in -mm which might be from jm5905938@gmail.com are

selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch

