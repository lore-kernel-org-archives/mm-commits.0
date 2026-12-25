Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160362;
	b=iX8/vEGBkYL8M1FvHPP8qTi+V9MBMysxNxhoo0jHhymXXnklEAFaAsxPNVvHMpAz5+cY
	 hbJBmMEbSGrRHjLXpYr47PeH3vLw2EFqcMTE59zoeZKOwB8I5pgDV0G462IsCRRxR6uzM
	 uiggQyonLYloj3FByVKs8GNyASN8AJuh7tZBnLVBFjVxkiIQeCZ50pfrqQoElrPfMg4SE
	 fGe4rVHErwVon1Ryc4X20JEqj7R+24z7QbXHBrH2kHcbZprB/6CvWAtt8J/9fbM/pVEMM
	 JUfBx3x7RodGq0vwwstQipWY9nDSWIz4tN1+iR6bmDWwOTDZBLcI0Z33rFY1sugvDzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160362;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4gMTHtZkznapTe1eTuN8GLK+2sP6e+UE0PLtoRdm3VI=;
	b=ZCsqdh6dLYqKf5RbUwLmASxKWib8+T3exqbE675Zx3n6FJuPp4tCc/pHYg/QyaPdL6Ek
	 JYuclqgG+6gj1Br9x/6gAMN2Uc9dIXTsOCjs6fPF588uH3hZq5dIUYFA4E2lNLdBE3kuB
	 mS8bgvT71NN7xg1k3JZUKjWAgZ5YQ09DkuX2of3QNsUbFH9ONPW9nDuw1M2t5RwHyabVZ
	 hxFckOwcbeu+6mm5z31G7xHguVVoY80NI2vjZakDXtsVmu8FWsnZ7S63ne9HgnzjsNn8U
	 NlA+h94+McUn5iq05T0gAE1cVwTXZPo5MWZCGHSHd7TqFBAFjchq/qUMXnE2xBh2huQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QpfwHtBq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B33606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 00:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QpfwHtBq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A087A1F000D9;
	Fri, 25 Dec 2026 00:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798160361;
	bh=4gMTHtZkznapTe1eTuN8GLK+2sP6e+UE0PLtoRdm3VI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=QpfwHtBqBwVPVBx/wg5w35zG4K75WM47Y2b2JyS0fKUwmfEcALrI/knqqEAapnirY
	 5GMyAoJlj1LJ/APCWFRruv7U2eXL1ZKrxTpc3amyFWTyaKPHNXMMdOAVpuK94utyoz
	 9K7uuXipc1yb9w6dyRDnrjjFM9bkbD+LEpfTikjw=
Date: Thu, 24 Dec 2026 16:59:21 -0800
To: mm-commits@vger.kernel.org,tongweilin@linux.alibaba.com,
	stefan.wiehler@nokia.com,leitao@debian.org,david@kernel.org,
	2024302183046@whu.edu.cn,catalin.marinas@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261222161059.2390225-3-catalin.marinas@arm.com>
References: <20261222161059.2390225-3-catalin.marinas@arm.com>
Subject: + mm-kmemleak-do-not-block-the-scan-thread-on-scan_mutex.patch added to mm-new branch
Message-Id: <20261225005921.A087A1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: kmemleak: do not block the scan thread on scan_mutex
has been added to the -mm mm-new branch.  Its filename is
     mm-kmemleak-do-not-block-the-scan-thread-on-scan_mutex.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-kmemleak-do-not-block-the-scan-thread-on-scan_mutex.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
From: Catalin Marinas <catalin.marinas@arm.com>
Subject: mm: kmemleak: do not block the scan thread on scan_mutex
Date: Tue, 22 Dec 2026 16:10:53 +0000

Writing "scan=off" or "scan=N" stops the scan thread while holding
scan_mutex. If the scan thread has passed its stop check and waits on
that mutex, kthread_stop() never returns and both tasks hang.

Use an interruptible mutex wait. kthread_stop() sets TIF_NOTIFY_SIGNAL
since commit a7c01fa93aeb ("signal: break out of wait loops on
kthread_stop()") and wakes the scan thread, which rechecks the stop
condition and exits.

Link: https://patch.msgid.link/20261222161059.2390225-3-catalin.marinas@arm.com
Fixes: 3c7b4e6b8be4 ("kmemleak: Add the base support")
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ebeb15e5-7e6f-4398-8d28-5a750a157d70
Cc: Weilin Tong <tongweilin@linux.alibaba.com>
Cc: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Breno Leitao <leitao@debian.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Stefan Wiehler <stefan.wiehler@nokia.com>

 mm/kmemleak.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/mm/kmemleak.c~mm-kmemleak-do-not-block-the-scan-thread-on-scan_mutex
+++ a/mm/kmemleak.c
@@ -2267,7 +2267,9 @@ static int kmemleak_scan_thread(void *ar
 	while (!kthread_should_stop()) {
 		signed long timeout = READ_ONCE(jiffies_scan_wait);
 
-		mutex_lock(&scan_mutex);
+		/* avoid deadlock with kthread_stop() callers holding scan_mutex */
+		if (mutex_lock_interruptible(&scan_mutex))
+			continue;
 		kmemleak_scan();
 		mutex_unlock(&scan_mutex);
 
_

Patches currently in -mm which might be from catalin.marinas@arm.com are

mm-kmemleak-ignore-the-kasan-tags-when-splitting-an-object.patch
mm-kmemleak-do-not-block-the-scan-thread-on-scan_mutex.patch
mm-kmemleak-stop-the-scan-thread-with-scan_mutex-held.patch
mm-kmemleak-track-partial-frees-until-the-scanning-has-stopped.patch

