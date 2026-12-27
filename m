Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798771064;
	b=1SBBXh4HuKdvZEkh/lXwWfP8+73HQ5Mfkfysrgp0EcMioKK0LYZktaS22GLutrnQebOx
	 jFJXJUNZk0AtwiEy/rIsGg+5lHXk1JUpMwqW0bcWzItogKaqhiCFmsoAbXFxSgJKyJTYB
	 ZXEx9XH4o55NJeZKhynXz1zi4Yh7DIs0pMBtmNZFY+bdytj/w0wmawlvhgh7Y+g3kznbB
	 3GGFASNT8RKdl+OUAIlumibem9rw9RN9J89SetvL0mLtI77pMXrdCQpo50PVZKDx6Xvjy
	 av4qAfxWy5edVAZFQYNLPdEIy3qFR6IJIbId5QNm+aKJG0OAt9Wf9enW9u4HS+OnFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771064;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ma2412iv8PLfoc+j6riehabjRrZQGRFP3Rir03DEbH4=;
	b=EXYBghrBf09GcvtlcKoAFdj8WHHylXsYRB2SBjuyKlihE0Rga9Zu7JXUXr+TwQGVLkbE
	 jRL0JpN6m2PMzjmdMlYapK+4YkAKSBG3ebYXDH90XCEiaK3dNWr0S3tjP6rzXa2Qd37tY
	 bgWTY1ZVWCaqr4j1dJoUmqsIf0Osn2D1khmIH37eBYjSQxssphP5FoYoKTwcPWI7Qes5t
	 CtCFyO0IxeinSJqk2JyVnjPL/T0cjDbSgLrsUJ9JtmaDoTM6pb8zQBuK4iLpY0l0TvXTD
	 S7dygdqY9n33fSC1xL1VqglUa2qIwguJmdmbr5j6yWvx8uTiSa7Dze08DeSYqoSISlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=c82PUYm3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590F9606A31F
	for <mm-commits@vger.kernel.org>; Fri,  1 Jan 2027 02:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=c82PUYm3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE26E1F000CA;
	Fri,  1 Jan 2027 02:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798771063;
	bh=Ma2412iv8PLfoc+j6riehabjRrZQGRFP3Rir03DEbH4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=c82PUYm3QQ+TVGGZ1qJv+HenYB3dr+7fdX1BQ5W4Gy3aPT/WCmULLptOKLmcWoQob
	 UZFJz4IJIv8fniQjdQC9u/KDzGWiEoBZRPi/lUNzXlVExW0GWAKYD7SLvkaBvWV/hL
	 upxIaAzugKZ+NkbjNEkCmaecjIHDxX5ZT9ZwszS0=
Date: Thu, 31 Dec 2026 18:37:43 +9900
To: mm-commits@vger.kernel.org,sariorkunemin@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20270101-mailmap-orkun-v1-1-9af245e73a26@gmail.com>
References: <20270101-mailmap-orkun-v1-1-9af245e73a26@gmail.com>
Subject: + mailmap-add-entry-for-orkun-emin-sar.patch added to mm-nonmm-unstable branch
Message-Id: <20270101023743.AE26E1F000CA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mailmap: add entry for Orkun Emin Sarı
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     mailmap-add-entry-for-orkun-emin-sar.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-add-entry-for-orkun-emin-sar.patch

This patch will later appear in the mm-nonmm-unstable branch at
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
From: Orkun Emin Sarı <sariorkunemin@gmail.com>
Subject: mailmap: add entry for Orkun Emin Sarı
Date: Fri, 01 Jan 2027 04:05:27 +0300

Commit 1ecc5b7c95ae ("nfsd: unlock the locked parent after crossing a
mount in CREATE") went in under the handle "orkunsari".  Map my address to
my full name, which I use for all other contributions.

Link: https://patch.msgid.link/20270101-mailmap-orkun-v1-1-9af245e73a26@gmail.com
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-orkun-emin-sar
+++ a/.mailmap
@@ -840,6 +840,7 @@ Oliver Upton <oupton@kernel.org> <oupton
 Oliver Upton <oupton@kernel.org> <oliver.upton@linux.dev>
 Ondrej Mosnáček <omosnacek@gmail.com> <omosnace@redhat.com>
 Ondřej Jirman <megi@xff.cz> <megous@megous.com>
+Orkun Emin Sarı <sariorkunemin@gmail.com>
 Oscar Salvador <osalvador@suse.de> <osalvador.vilardaga@gmail.com>
 Oscar Salvador <osalvador@suse.de> <osalvador@techadventures.net>
 Oza Pawandeep <quic_poza@quicinc.com> <poza@codeaurora.org>
_

Patches currently in -mm which might be from sariorkunemin@gmail.com are

mailmap-add-entry-for-orkun-emin-sar.patch

