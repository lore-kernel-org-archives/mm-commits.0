Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593278;
	b=bNp+TgY2BkX8SvFzh/TlYb1JukVWiid35bK4cpXacM5o4l19RmFzQJfpUaDgLvUwH0bj
	 7DtAIE5wlEIs6Gd5SwBdyGBrMdjUFYFbMYvhWJDsJ+GAdGHghzNn5/mfVi01jxBgdCV+Q
	 dgVLs7zB7wee09w/hlsA/ecD2tV9s4M907J7CUEb+dVHAcMvuZvxxUfZD5b3gCtN1kjBW
	 Q7YlcTV2RFN9KqeBpq+95HsaM3B4LB85k07pSe0MSARam7rFlPDpaDD7fWhY74vLLvW9l
	 gnUXuljiLtPfnZx+14stdetF18E57aZo4/XRO/Vfz5YLgqvES+r2omJa8xIgEGASx+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593278;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qCZIwC8LTS8KVJPzugeAggLNJpYpNypQsNRWrPdEjHk=;
	b=kMUFQaRKt95chAnpjzJpnwWDw12upuTEOlkLoUnwdSoi5VI0AiNxngt51LwOhRmxIwhp
	 8tro/Ar3p0L79trz9gj7RI8WylHb6XDiEoJEuctsfVSTUy3WR0flILNh7q9tcmrec0iKG
	 Nr7G/QkfQoy+DCythKDhWG8c9jdaQ1b7JDfNLWKwlHBol7g3bma+qsg4Y8UOLGUIr466k
	 1cgqxdHtjkxWxAmPYl/2f9/zwHWMAtdmtdD0wk2WGPC97/ICp2Oa9RTSjfkIUWMQ7c5ex
	 EXCkO8rAa1DSdIp6vgWgV6/5KN6aFYnh/Hzxc2WrvolUqhxpAPOGdzsO5nW3YcH8aFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WnyQuZ9p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90540606A321
	for <mm-commits@vger.kernel.org>; Sun,  6 Dec 2026 21:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WnyQuZ9p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E591F0093B;
	Sun,  6 Dec 2026 21:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796593278;
	bh=qCZIwC8LTS8KVJPzugeAggLNJpYpNypQsNRWrPdEjHk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WnyQuZ9pp8NHYIo2NmnEOI+JCZKWrA3bMI2vV8WyXBXPr5CJgjmMd4owd4TZz73nD
	 Kymb4YcAzAr9/sBVCuCO8sz8XN7cjhDAzKJfUQouQzGThuMTUn9Orrg9p/1GoaCa5z
	 YylerCfTP0kchN/MpTCpZu9r3TLPWpzlLesRK31E=
Date: Sun, 06 Dec 2026 13:41:17 -0800
To: mm-commits@vger.kernel.org,zhengxingda@iscas.ac.cn,kuba@kernel.org,
	uwu@icenowy.me,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261206091128.1650809-1-zhengxingda@iscas.ac.cn>
References: <20261206091128.1650809-1-zhengxingda@iscas.ac.cn>
Subject: + mailmap-map-all-icenowy-zhengs-mail-addresses.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261206214118.05E591F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mailmap: map all Icenowy Zheng's mail addresses
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     mailmap-map-all-icenowy-zhengs-mail-addresses.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-map-all-icenowy-zhengs-mail-addresses.patch

This patch will later appear in the mm-nonmm-hotfixes-unstable branch at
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
From: Icenowy Zheng <uwu@icenowy.me>
Subject: mailmap: map all Icenowy Zheng's mail addresses
Date: Sun,  6 Dec 2026 17:11:28 +0800

Map all mail addresses Icenowy Zheng had used to the personal mailbox
prefixed "uwu".

All these mailboxes, except the one of Sipeed (which was only used
during a summer vacation internship), can accept mails now.

Link: https://patch.msgid.link/20261206091128.1650809-1-zhengxingda@iscas.ac.cn
Signed-off-by: Icenowy Zheng <uwu@icenowy.me>
Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jakub Kicinski <kuba@kernel.org>

 .mailmap |    4 ++++
 1 file changed, 4 insertions(+)

--- a/.mailmap~mailmap-map-all-icenowy-zhengs-mail-addresses
+++ a/.mailmap
@@ -400,6 +400,10 @@ Herbert Xu <herbert@gondor.apana.org.au>
 Huacai Chen <chenhuacai@kernel.org> <chenhc@lemote.com>
 Huacai Chen <chenhuacai@kernel.org> <chenhuacai@loongson.cn>
 Ian Ray <ian.ray@gehealthcare.com> <ian.ray@ge.com>
+Icenowy Zheng <uwu@icenowy.me> <zhengxingda@iscas.ac.cn>
+Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.io>
+Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.xyz>
+Icenowy Zheng <uwu@icenowy.me> <icenowy@sipeed.com>
 Ignat Korchagin <ignat@linux.win> <ignat@cloudflare.com>
 Igor Korotin <igor.korotin@linux.dev> <igor.korotin.linux@gmail.com>
 Ike Panhc <ikepanhc@gmail.com> <ike.pan@canonical.com>
_

Patches currently in -mm which might be from uwu@icenowy.me are

mailmap-map-all-icenowy-zhengs-mail-addresses.patch

