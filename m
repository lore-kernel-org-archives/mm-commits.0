Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422137;
	b=igQRQDSqg0YvDtxs0mqFwjDn6f1NWP4z8Prg6hSTOqcjw8ADidLlYWw+PMHs3SzbOxfq
	 2frTmT1YMFpb7AH95WOmvDQeqaNs/4SUr4c2GjY83dYtpol9sUcNcz5UBi+y+HU4xnMOS
	 Yt9Yx7KOWVz+qpZK625GVYBjenkOJ5dMKlW6kkrOnPBBQu22Jc4F9MtammciKDU6V0/LV
	 LKSeHjCqqzoLNv4RUlSUtXrZcp2OxraUrY2y2meuWk8XqEbFNPwai+7DnvujqdyEdXoTv
	 YtuxAfvlQaVkwxzdtmdUlEx/09pYSqUfFiuKr9RvUGmASuaPLV+qwvOthAA4A2I6zmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422137;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/FehbFE5NdHnFUbQA/s/osmWRUvburRno2I/WmNnLps=;
	b=aWbClNliWB/xQHMJbVKraUtVBntWzBARbd1p2A0V4C+ps4DKTCbGTlP/95U9gmkrVagp
	 bOMz/vEwLdSgjn8AsivhGcRScDpllxkm+7R0VpIGmPTkl/lhXvG18AAwfX6P+bMpf8z9a
	 Ktij1aHx0ZazEgiWHHRek89tCd4eo2Mb2Guxkf5aQoQ4rF1ErmBYgOQ58CGbaN2fO5+Bt
	 YRRvtFAq1NL+tw7T8m4xX3DzWsUaSN6oO1mdsFB1Hoer1BLm65JmV/JRzZAXR5C2IV9Cw
	 fiStRfjnFXBJT+GuczZ4WCMHc4Qns9+EgVhzJSHKx3QQeZ/rzj/rUESo4uehFqjxU3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nBEqznwa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442A0606A31F
	for <mm-commits@vger.kernel.org>; Mon, 28 Dec 2026 01:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nBEqznwa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE9F1F000D9;
	Mon, 28 Dec 2026 01:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798422136;
	bh=/FehbFE5NdHnFUbQA/s/osmWRUvburRno2I/WmNnLps=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nBEqznwaeJTbhhfo9vWQD/MO9oYY+ZsyVCNMB1fD7wq0VCm0TCy2NY2lRCfl1wJf4
	 3utplFvs/6anq2KcCCFGX1wW6FTRWztN5s6leBV+cZQ0VPbHoAP7JVv2CzMH7xWkbF
	 EBJeK0Qacf1U6ZPbql8tu8+MuKFYCzIYinZJcBEA=
Date: Sun, 27 Dec 2026 17:42:16 -0800
To: mm-commits@vger.kernel.org,johannes@sipsolutions.net,joe@perches.com,
	pmenzel@molgen.mpg.de,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261225225238.344769-2-pmenzel@molgen.mpg.de>
References: <20261225225238.344769-2-pmenzel@molgen.mpg.de>
Subject: + get_maintainerignore-add-wey-yi-guy.patch added to mm-nonmm-unstable branch
Message-Id: <20261228014216.CAE9F1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: .get_maintainer.ignore: add Wey-Yi Guy
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     get_maintainerignore-add-wey-yi-guy.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/get_maintainerignore-add-wey-yi-guy.patch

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
From: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: .get_maintainer.ignore: add Wey-Yi Guy
Date: Fri, 25 Dec 2026 23:52:38 +0100

Wey-Yi was removed as iwlwifi maintainer in commit 6161b02b934b ("iwlwifi:
list Emmanuel in maintainers file") in 2013, having moved on, and the
Intel address no longer works.  But Wey-Yi signed off almost 1500 wireless
commits, so get_maintainer.pl still suggests the address, for example, for
patches with a Fixes: tag referencing one of them.

No replacement address is known, so an entry in .mailmap is not possible.

Link: https://patch.msgid.link/20261225225238.344769-2-pmenzel@molgen.mpg.de
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Berg <johannes@sipsolutions.net>
Cc: Joe Perches <joe@perches.com>

 .get_maintainer.ignore |    1 +
 1 file changed, 1 insertion(+)

--- a/.get_maintainer.ignore~get_maintainerignore-add-wey-yi-guy
+++ a/.get_maintainer.ignore
@@ -11,3 +11,4 @@ Krzysztof Kozlowski <krzysztof.kozlowski
 Marc Gonzalez <marc.w.gonzalez@free.fr>
 Nathan Chancellor <nathan@kernel.org>
 Ralf Baechle <ralf@linux-mips.org>
+Wey-Yi Guy <wey-yi.w.guy@intel.com>
_

Patches currently in -mm which might be from pmenzel@molgen.mpg.de are

get_maintainerignore-add-wey-yi-guy.patch

