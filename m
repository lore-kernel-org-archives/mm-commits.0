Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946312;
	b=Ysgqv6voVwFtREbZ8NckG4PRSOBgc+SQ1ikqgdZ0f9LhWEx9u/N+/FuTE5xSIWptQ4tb
	 UxWd6J6nRBc9aWMP8tF0spZsdUKOo+zMMFkIJFjk8P5XUm47U0ueuXcTMZnxNg3GSgi2Q
	 fsbIn/MJYzNXKk/t5sZP/BJH5tM4+xQ7WLlUvsaZWT0BIDgNu970CURQGDbMAdoJZ7mWH
	 l37Kql3u3SEE7SgZcdj042l4VJKrAmGSoDpHyfL560fTanId9wj8nLWEKdNjtfSgfAPSZ
	 l2nIJ5jDpyEQwO/nQ/En30rnwBRITsJKTcyWfhNIQmBKeTcPIsqP+CD/4vpjTDk/aeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946312;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=iUgLSMXfMvqIjTpEjc9jbfmbmTJm9jV+/hY2Vh5ikoE=;
	b=EotNhxFThTDyWQ5cn4foh+enmwRVbFzBw0mT51SC4CHenu4eJKBTRuXlN/SesTuYGJYJ
	 pYCG5dqq9dz/WW4XSGToiSLmBDuEFcIzvN1QVOHMA+Ub6ilOnccDN5svT2upWkgow/nB6
	 WO2Rgt2grPbInbX2aYs+v/cO8fBFCKUD8v04J9kNgoopsLru+u/+xNqJmYVVQoOWAczH5
	 +5k/ljM0c7iT42tOr+rXaAuQIICWkBOHu+CFHRlBFNO+CdzrBLE+tXE1uUOmS/ag1bIVQ
	 gmha+gkJLmBPcA3lmyLDYuR8daFy0T5XcwFUhjVa56+QzVKB4gvXifWePU7mpXdXJ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qHJLnAHB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4378A606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qHJLnAHB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9371F00936;
	Thu, 10 Dec 2026 23:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946312;
	bh=iUgLSMXfMvqIjTpEjc9jbfmbmTJm9jV+/hY2Vh5ikoE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=qHJLnAHBLXIpiuXrr0SGGNM5e6JAUiaiSQq7+iO9/UFbzV+OR9xNFRCdMv14zyQ84
	 usGFSD/g28rSnPRC/72iNiVF1Z7nAyzTIA4Rby2Rp5kL6j+C9jlRQJjeuJA8a9MPbg
	 /DKcZPBIH/JjVVEszIAGYTx7kpNKaLAlhbSDgsPw=
Date: Thu, 10 Dec 2026 15:45:11 -0800
To: mm-commits@vger.kernel.org,tturner@lineageos.org,peter.griffin@linaro.org,
	kuba@kernel.org,krzk@kernel.org,alexey.klimov@linaro.org,joe.skb7@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209052858.5976-1-semen.protsenko@linaro.org>
References: <20261209052858.5976-1-semen.protsenko@linaro.org>
Subject: [merged mm-nonmm-stable] maintainers-mailmap-update-sam-protsenkos-email.patch removed from -mm tree
Message-Id: <20261210234512.0C9371F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS, mailmap: update Sam Protsenko's email
has been removed from the -mm tree.  Its filename was
     maintainers-mailmap-update-sam-protsenkos-email.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sam Protsenko <joe.skb7@gmail.com>
Subject: MAINTAINERS, mailmap: update Sam Protsenko's email
Date: Tue,  8 Dec 2026 23:28:58 -0600

Change my email in MAINTAINERS and update it correspondingly in mailmap
to stay reachable.

Link: https://patch.msgid.link/20261209052858.5976-1-semen.protsenko@linaro.org
Signed-off-by: Sam Protsenko <joe.skb7@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Alexey Klimov <alexey.klimov@linaro.org>
Cc: Peter Griffin <peter.griffin@linaro.org>
Cc: Thomas Turner <tturner@lineageos.org>
Cc: Jakub Kicinski <kuba@kernel.org>

 .mailmap    |    4 ++--
 MAINTAINERS |    2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

--- a/.mailmap~maintainers-mailmap-update-sam-protsenkos-email
+++ a/.mailmap
@@ -857,8 +857,8 @@ Sachin P Sant <ssant@in.ibm.com>
 Sai Prakash Ranjan <quic_saipraka@quicinc.com> <saiprakash.ranjan@codeaurora.org>
 Sai Teja Aluvala <aluvala.sai.teja@intel.com> <quic_saluvala@quicinc.com>
 Sakari Ailus <sakari.ailus@linux.intel.com> <sakari.ailus@iki.fi>
-Sam Protsenko <semen.protsenko@linaro.org>
-Sam Protsenko <semen.protsenko@linaro.org> <semen.protsenko@globallogic.com>
+Sam Protsenko <joe.skb7@gmail.com> <semen.protsenko@linaro.org>
+Sam Protsenko <joe.skb7@gmail.com> <semen.protsenko@globallogic.com>
 Sam Ravnborg <sam@mars.ravnborg.org>
 Samuel Kayode <samkay014@gmail.com> <samuel.kayode@savoirfairelinux.com>
 Sankeerth Billakanti <quic_sbillaka@quicinc.com> <sbillaka@codeaurora.org>
--- a/MAINTAINERS~maintainers-mailmap-update-sam-protsenkos-email
+++ a/MAINTAINERS
@@ -24963,7 +24963,7 @@ F:	drivers/clk/samsung/clk-exynos2200.c
 F:	include/dt-bindings/clock/samsung,exynos2200-cmu.h
 
 SAMSUNG EXYNOS850 SoC SUPPORT
-M:	Sam Protsenko <semen.protsenko@linaro.org>
+M:	Sam Protsenko <joe.skb7@gmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
_

Patches currently in -mm which might be from joe.skb7@gmail.com are


