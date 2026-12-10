Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883449;
	b=FfIQkLJ+vjmPxYPFoeW0cL5lDMel5sAeevlR3j3jRdwYENm8xDn3U/QZJ7WItqKUQECl
	 jlqPAL/drFc/OFB7doZaUxHJjRkLBIDmfgNPnRW0zdD/Hrc5COdE9qpFZdIX3yUeLCD+X
	 VKoh6/ubxguMiGyCHlzWzUzvSokf/T/XKyyHSJCmHWLgmV3uWkWP9VSNeDcZNcNprv11w
	 4mGSGvS+0MAmbrZPs6r7gClFzbvavU43IiMP5/C7swVYstOn0Sd2XeogL8jz9P6RxAZ2D
	 lBfiTSTtmBECWmzLUF5RCIMLM3Xh+e4ZZd1BtULvvVzdFxPs71IX93TBtcvLkF3nRJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883449;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=eGRS/DlX+AuD/upYR+L2sOi46DkojXAmx4gsIbFUFZw=;
	b=arpnpFyMvbhvR/gcY/xkAzVQqkplmAZJl9CstIrfoSXTXWCZw6AMTKseOMsOITnXPJsf
	 mgMIp6n3hzW3+KlBLdpIM+TAbzJidGRGslzqdYyYW/xzArlPsj9g9UGXQqyiKlthjI2JJ
	 CRnt/yyatGvHfS5zRKtwXZp+5Zxn7XlM8/5/tipLA9/ucQJg9S6ot/CmEw/yThEKD7+4U
	 sMuY7Bf/9x7Sv5Lc6ilqvBoSUyR/D6yehqoUZ9eOPoNDSp8Qw9JyWHchx7iPdxpdiz07P
	 jbOHdkTYpPA/hO1qvvUa6854UEceH1iK7u5cxh54fAPVy1ikURmWUl5scgkM+vzZIQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mMYR3ufJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3983E606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 06:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mMYR3ufJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4BD11F0092B;
	Thu, 10 Dec 2026 06:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796883449;
	bh=eGRS/DlX+AuD/upYR+L2sOi46DkojXAmx4gsIbFUFZw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mMYR3ufJ27jtKKrfykrqQeORFFIFbh9KzmflBYD/xcHFAEgfpCOXc40oTEPOx5Q1x
	 8au1VEhuZT7DZ8MSog2dBmNPDGFhbUPsxsbjJ7/Kz5iFSUB4jW5w06PPQ9HDtX72Lw
	 I2nO5AhoC22wMMl1VCfy7WbC8OHlMJe+Fe58f+2E=
Date: Wed, 09 Dec 2026 22:17:28 -0800
To: mm-commits@vger.kernel.org,kuba@kernel.org,hawk@kernel.org,
	tianyi.gao@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209144620.23733-1-tianyi.gao@linux.dev>
References: <20261209144620.23733-1-tianyi.gao@linux.dev>
Subject: + mailmap-add-entry-for-tianyi-gao.patch added to mm-nonmm-unstable branch
Message-Id: <20261210061728.E4BD11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mailmap: add entry for Tianyi Gao
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     mailmap-add-entry-for-tianyi-gao.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-add-entry-for-tianyi-gao.patch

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
From: Tianyi Gao <tianyi.gao@linux.dev>
Subject: mailmap: add entry for Tianyi Gao
Date: Wed,  9 Dec 2026 14:46:17 +0000

Map my employer address to my linux.dev address.  I am leaving my current
employer and will use the linux.dev address for kernel work from 18
December 2026, so get_maintainer.pl should pick it instead of the employer
one.

Link: https://patch.msgid.link/20261209144620.23733-1-tianyi.gao@linux.dev
Signed-off-by: Tianyi Gao <tianyi.gao@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-tianyi-gao
+++ a/.mailmap
@@ -977,6 +977,7 @@ Thomas Körper <socketcan@esd.eu> <thoma
 Thomas Pedersen <twp@codeaurora.org>
 Thorsten Blum <blum@kernel.org> <thorsten.blum@toblux.com>
 Thorsten Blum <blum@kernel.org> <thorsten.blum@linux.dev>
+Tianyi Gao <tianyi.gao@linux.dev> <tianyi@cloudflare.com>
 Tiezhu Yang <yangtiezhu@loongson.cn> <kernelpatch@126.com>
 Tingwei Zhang <quic_tingwei@quicinc.com> <tingwei@codeaurora.org>
 Tirupathi Reddy <quic_tirupath@quicinc.com> <tirupath@codeaurora.org>
_

Patches currently in -mm which might be from tianyi.gao@linux.dev are

mailmap-add-entry-for-tianyi-gao.patch

