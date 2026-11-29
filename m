Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795922828;
	b=RFTv+2ZwtrAQt+BqpJGw/ffzXxkUOJmaD+AfA7ZnEn+VhpPmHcrSWriwQgiH0mIqpJHY
	 UB6g8zkkEAiW1MYdOn6qJtQvuTBuP0BzvlK4GY+oX1TKr5rVgdwqepl5QOWixHejVGngU
	 rsmTAFqr9J2a2JRjnfeguDnREJlqUvigjsZ8RVTdhdmjJc1m4Mm6oBfKEXFnn6dmdb+1O
	 F0CIk6iLd1JGZ5wWdasXTq8Q+WGyxKjsNNHyvWj3J1y0i2e7fgppO9VQ3fSuYM3a70Fpk
	 Y0PtFcuif8VH+BtuUlPcxqIljONrYuT/Y4lhS/whaf0mT7NfRy05mI40dn1En2cGFjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922828;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xG4EwMZAvFWmne1aonuffsVIRnC8+lNqzvMyMlE4Km4=;
	b=lKeVdbtvAkB/LTBs27MDGsmLpsJFtT5Zof1MWjUrEkzGAuofu5TaEqXhjgTAqevieUba
	 fnISOD7scbLcexGaKI/RkftxNjJMeHuK7KzfBzFIwKk/RNuWwBhGQgpk7Oej6Y5zdzpUu
	 VJ0VlDhxI6BTYtrrsim+KKpvLQZTjJ3jmkmEd7RaDLNP7VepwZfTg3TW0jyTfw4YdtiLv
	 y8mt7Vrj3MbHdEuOxTJXJGssg/Kuf9TFFJ0YGoDVWUeiGiZ749rOfBiBm2VzlwMSG02CW
	 hVTJNPTtv6S4rqmDHMQmDOgqZO00PrmB30AL3CSd8Zn2Q5H/qL/21JgqYm/4730Fqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="ZEIZjo/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80171606A31C
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 03:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZEIZjo/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09AD11F00896;
	Sun, 29 Nov 2026 03:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795922828;
	bh=xG4EwMZAvFWmne1aonuffsVIRnC8+lNqzvMyMlE4Km4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZEIZjo/nBgsZEkPUKSkXIjfDFWZO/tvRdGDhSX9Ioee3fkwrcZCnloD/kVaGqCa9x
	 DBjdJKNK8dSXUYKt8CPGI/WTcah2Jc2Gvs5WLZz9RJU41picdUhWXsaY/p8wmQ7sbT
	 qOK7REau8w2G7v40nlbGfMmCPpvGFtkx3jCl9MiE=
Date: Sat, 28 Nov 2026 19:27:07 -0800
To: mm-commits@vger.kernel.org,ynorov@nvidia.com,vkoskiv@gmail.com,
	edumazet@kernel.org,mfo@igalia.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <c12aa3cbb154dde7dfc1cfe8c1b9e019@igalia.com>
References: <c12aa3cbb154dde7dfc1cfe8c1b9e019@igalia.com>
Subject: + scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2.patch added to mm-nonmm-unstable branch
Message-Id: <20261129032708.09AD11F00896@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2.
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2.patch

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
From: Mauricio Faria de Oliveira <mfo@igalia.com>
Subject: scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2.
Date: Fri, 27 Nov 2026 11:33:52 -0300

further help tweaks

Link: https://patch.msgid.link/c12aa3cbb154dde7dfc1cfe8c1b9e019@igalia.com
Signed-off-by: Mauricio Faria de Oliveira <mfo@igalia.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>
Cc: Valtteri Koskivuori <vkoskiv@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>

 scripts/bloat-o-meter |    9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

--- a/scripts/bloat-o-meter~scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2
+++ a/scripts/bloat-o-meter
@@ -25,13 +25,12 @@ fields:
 
   Symbol lines: symbol name, old size, new size, and size delta;
                 '-' means symbol added/removed;
-                '0' delta symbols not included.
+                '0' delta symbols (same size in both files) not included.
 
-  Before:       size of all symbols in old file.
-  After:        size of all symbols in new file.
+  Before:       size of symbols in old file.
+  After:        size of symbols in new file.
   chg:          percent change.
-
-  Symbols in both files with the same size are only counted in Before/After/chg.
+                '0' delta symbols (same size in both files) are included.
 """
 
 parser = argparse.ArgumentParser(description=description, formatter_class=RawTextHelpFormatter)
_

Patches currently in -mm which might be from mfo@igalia.com are

mm-page_owner-document-shell-usage-of-page_owner-filters.patch
scripts-bloat-o-meter-describe-output-fields-in-help-text.patch
scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2.patch

