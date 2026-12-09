Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797041;
	b=IBs5MDgAW5E9YXM8BYiOW0Mj1a1ugXWPFkGU7NLBwGVmD1zJtzog882Vm61uv1icC0dJ
	 hcQWzKLwW1f6cdM1NHLDbA+3lPRp7ownbrTOm9Asg560GjOsuMFJZSxOFVhwL5q6ttIgv
	 5bOOgZog5WJKkR+rJhpr/K1/JzZ5IEDj/zkw6rZmsrT8eLCxjVrP/KOKot3Kg/JYTwTM6
	 2QH8EcLyAfyRDsqElRG+La4P/8jvrdfRiYk0zCVV+xYe4Id9NNvW8FLzR+jYgXPrBhDkx
	 8EEaAZhb76ArcsWecExndjzxmCdiw6t2v8PawKKrQqQ//iH57g5qa3+r4+kI5ZMucTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797041;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=KsI2wxumbQFZ2koAo5pmOxJv8BBoIEhd4IqVy0B3Fi4=;
	b=BWl20cx150H9xkxTPPaKET8H1B/Ft1QdU1k45e8Wo6xzObP7IHaPaOJfVpllP9JiwKJR
	 8k+1umtnneIrcJEURZwHt1Oyy4TycyTyjFOyDk4/rwf1c4Um6vxKJep4MC4jPad4JAFyU
	 caxtMJmaSjbDHXaTG4FiSL2hycB66K+imtBhCGy34rO6VroaA28AXLo9HhF56Q07LlD5a
	 aJuYUg5Q7z/xhyyzS/Mjf3cMYicXjAOkGQQIApGDzhlDHr0eVZF+mAqxjXLHB1/c91Sfi
	 1hw6KL2r2zXy1n39wzOgqT/1MQ+fNn3rBZldUaQTm2Fvt7RnwZGyYN5ulKbRZJ4jsmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yZT9jCQx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1F9606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 06:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yZT9jCQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A24C1F0092B;
	Wed,  9 Dec 2026 06:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796797041;
	bh=KsI2wxumbQFZ2koAo5pmOxJv8BBoIEhd4IqVy0B3Fi4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yZT9jCQx9rCfRfmBZfiuFRInf9BzWkOsA03qyeYtDlfpE1oMl3iTF8+Juni9CQLi5
	 rPtLKUgPeM6V/wHHWzzSMxaZXPWtFxJCrRCtgNDrULceBGnalfxyYTLky3I+qNhG68
	 kVf51DOS3M3oT41b8lEx4A/Mn993LoWRZvIVC6HE=
Date: Tue, 08 Dec 2026 22:17:20 -0800
To: mm-commits@vger.kernel.org,tturner@lineageos.org,peter.griffin@linaro.org,
	kuba@kernel.org,krzk@kernel.org,alexey.klimov@linaro.org,joe.skb7@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209052858.5976-1-semen.protsenko@linaro.org>
References: <20261209052858.5976-1-semen.protsenko@linaro.org>
Subject: + maintainers-mailmap-update-sam-protsenkos-email.patch added to mm-nonmm-unstable branch
Message-Id: <20261209061721.3A24C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: MAINTAINERS, mailmap: update Sam Protsenko's email
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     maintainers-mailmap-update-sam-protsenkos-email.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/maintainers-mailmap-update-sam-protsenkos-email.patch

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
@@ -865,8 +865,8 @@ Sachin P Sant <ssant@in.ibm.com>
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
@@ -24971,7 +24971,7 @@ F:	drivers/clk/samsung/clk-exynos2200.c
 F:	include/dt-bindings/clock/samsung,exynos2200-cmu.h
 
 SAMSUNG EXYNOS850 SoC SUPPORT
-M:	Sam Protsenko <semen.protsenko@linaro.org>
+M:	Sam Protsenko <joe.skb7@gmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
_

Patches currently in -mm which might be from joe.skb7@gmail.com are

maintainers-mailmap-update-sam-protsenkos-email.patch

