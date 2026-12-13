Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196681;
	b=pMWq2M5Df26FMLPzaUT3ZpE/ObzRsTifnNUGzTGsUh4UU/BkKx0dsMEnNNYsyd4vOdiu
	 Qige8yQsFtfFED0uWm3Hj3i53b2DMlRW0ERzpA1OZVn1h2B0FWDP/gAiIAufp6tuO4aOW
	 3MowXVjh9AhJDNdyEzGDVFK2qapyhi97fhba2fs/CtaO2NnSRhZuT0RIosMGBpoAElwFq
	 Z2Pf1vO9EUzzCp6RcmFPiA3Rv6KzW8gbuQpDvm6r5t+q9CQym6gru8jo3eTIxVtuf2QBP
	 i2E55dWSsvHgtPyOw5PuVJpzAMtz5V18KetfOdDWGELNX96RUTBk9PDPBJUQqKFEXLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196681;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3u/IT+UYo6vQCW1Dpoq0OEN6a+qLTYDCxhfC+0+XFBQ=;
	b=GF5TW+lbHO7JgwEkM482bXrxpsH1EHHkfudNWrDhWKLDcTRxIedd6oaMj7G6BC+KNDGu
	 NTEMD99ibjp9/Gs5CS3BvrMN5VFlmUeWyI7+OUVcEOZB2M4DO0gmOcgXeRDZEnVn4mvcU
	 H5+DQfn8daPtobKUkMHkIEFSvkPYC7qlZGvLUCnPfMmUKDRBnrwOOUW8qKOl2duBRIg9l
	 6dBZolXhciPN4EJpju2sOPPpxZzLaBSxNlOM3bX82+E16GIJjK75pvHtaNHyx/aRFmD2N
	 1OF8MzCbgQuunlvXhmLX+cMgybeAPxo1qgLBvmVcBkHsyNd/wzxHZ9miiC8GQBeQ/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R5CQsUQi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963DA606A31D
	for <mm-commits@vger.kernel.org>; Sun, 13 Dec 2026 21:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R5CQsUQi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D806F1F00936;
	Sun, 13 Dec 2026 21:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797196681;
	bh=3u/IT+UYo6vQCW1Dpoq0OEN6a+qLTYDCxhfC+0+XFBQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=R5CQsUQikNXkzC5I5+o5wB3Dg0oP/cNR47pZw9CzqL+FvqoBeOQgkHo+GpdNl85I6
	 GitnjYetH3/80Exq5WGd0HqNIH6AiG+5ElhjyAJIfXw4W9GUkMzmXOnybwSp/nadr8
	 Dbp+J2Mo4GHJbJzBhzP04IaVxa+rLNLH69i9Z0l0=
Date: Sun, 13 Dec 2026 13:18:00 -0800
To: mm-commits@vger.kernel.org,javier.carrasco.cruz@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213-mailmap_entry-v1-1-96703f197c63@gmail.com>
References: <20261213-mailmap_entry-v1-1-96703f197c63@gmail.com>
Subject: + mailmap-add-entry-for-javier-carrasco.patch added to mm-nonmm-unstable branch
Message-Id: <20261213211800.D806F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mailmap: add entry for Javier Carrasco
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     mailmap-add-entry-for-javier-carrasco.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-add-entry-for-javier-carrasco.patch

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
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Subject: mailmap: add entry for Javier Carrasco
Date: Sun, 13 Dec 2026 21:24:33 +0100

The email address javier.carrasco@wolfvision.net no longer exists.  Map it
to my current address.

Link: https://patch.msgid.link/20261213-mailmap_entry-v1-1-96703f197c63@gmail.com
Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-javier-carrasco
+++ a/.mailmap
@@ -438,6 +438,7 @@ Jason Wang <jasowangio@gmail.com> <jasow
 Jason Xing <kerneljasonxing@gmail.com>  <kernelxing@tencent.com>
 <javier@osg.samsung.com> <javier.martinez@collabora.co.uk>
 Javi Merino <javi.merino@kernel.org> <javi.merino@arm.com>
+Javier Carrasco <javier.carrasco.cruz@gmail.com> <javier.carrasco@wolfvision.net>
 Jayachandran C <c.jayachandran@gmail.com> <jayachandranc@netlogicmicro.com>
 Jayachandran C <c.jayachandran@gmail.com> <jchandra@broadcom.com>
 Jayachandran C <c.jayachandran@gmail.com> <jchandra@digeo.com>
_

Patches currently in -mm which might be from javier.carrasco.cruz@gmail.com are

mailmap-add-entry-for-javier-carrasco.patch

