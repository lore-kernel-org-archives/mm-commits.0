Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946244;
	b=OfLy+VUS/B8vPRkK+5E4xgs+F0mKih1ySrZ3ZOCrg7mjOn8xmnxPtTVrerQsKh4m/P33
	 XFSXEdE52LmboAxZsHK2v05l/bspLVGmg2mErvyK4jcL8WrP/9FKlt+vEjHZ6wr5KHu+c
	 Prh1pGVJDjAViUhEdhQ+ZwXDG4EKPffuIJNPX+p0ERY4/yaPkiSa19sTEVO6126CfgyCW
	 AORZ2Fs9rgWnY1dXv5958QgD9C5cs3SvBSkz8ai6pSXQI4LKm7wzt+a3llkDUptERrOKo
	 3qT+OtjwTPzos9jxgcNgLhrmoanPKrhpIcFH3U3z7djknTlCD/a5iVWb+zNfMRnBHZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946244;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=yj3LC13j0ZF5LMFhNVIhn8Pzi78DulcEssfC0wbOGpQ=;
	b=nC7+W1Ydc07trZYw8na0DeKfAC0qdkufIZ4eiuKawsTn1sRQF+/LVaMnDrC6m+hupSdC
	 IbMBiLRHIh46IBqe9QR/vSRYphOCUphap0vORf58/EytAdX4GYS9rNRau44nsMfY3ZhxL
	 FHabHNpY08n06goNvmQ/+q35PuCa9gXifXF5/XsAHNZVZKVDw0R2+zzerO5y6qJimnUSD
	 VwkTsKE6uYBoOym+5CS2tjKBdovmHx6zvpiYxudAB6wJV5dHhPKCsO48GeQ1l0C/tHy+p
	 xi4247xHjUOqpjMzkZVT6pB9FxuWqybhqEpN/R78O6xzoU+t0el0upaqH1XwMJ5+ztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rb+JyoRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B80606A330
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rb+JyoRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 512191F00A10;
	Thu, 10 Dec 2026 23:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946244;
	bh=yj3LC13j0ZF5LMFhNVIhn8Pzi78DulcEssfC0wbOGpQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=rb+JyoRfD7BuTUKdyRcjvZ2MUd/UDmBBTj95wIobj1dclWYDmkPnlCAUDnd4J8AV3
	 C5e8c5UpLJahsM2/dwFEmPHwp+Pe6hBaq+XWvPX4ITmV96SeTSV/jbYTGtoh4Zt+G/
	 2IeptzGRkLxdxL0spYbkZZSGKrs06BJurvqSxGyA=
Date: Thu, 10 Dec 2026 15:44:03 -0800
To: mm-commits@vger.kernel.org,ycistak@gmail.com,linux@roeck-us.net,
	asafbertizlioglu@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261126170501.49888-1-asafbertizlioglu@gmail.com>
References: <20261126170501.49888-1-asafbertizlioglu@gmail.com>
Subject: [merged mm-nonmm-stable] mailmap-add-entry-for-asaf-nuri-bertizlioglu.patch removed from -mm tree
Message-Id: <20261210234404.512191F00A10@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mailmap: add entry for Asaf Nuri Bertizlioğlu
has been removed from the -mm tree.  Its filename was
     mailmap-add-entry-for-asaf-nuri-bertizlioglu.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Subject: mailmap: add entry for Asaf Nuri Bertizlioğlu
Date: Thu, 26 Nov 2026 20:05:01 +0300

Map my old address to my new one.  The old address appears in existing
Tested-by and Signed-off-by tags; I will use the new address for all
future contributions.

Link: https://patch.msgid.link/20261126170501.49888-1-asafbertizlioglu@gmail.com
Signed-off-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Guenter Roeck <linux@roeck-us.net>
Cc: Asaf Nuri Bertizlioğlu <ycistak@gmail.com>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-asaf-nuri-bertizlioglu
+++ a/.mailmap
@@ -128,6 +128,7 @@ Ard Biesheuvel <ardb@kernel.org> <ard.bi
 Arnaud Patard <arnaud.patard@rtp-net.org>
 Arnd Bergmann <arnd@arndb.de>
 Arun Kumar Neelakantam <quic_aneela@quicinc.com> <aneela@codeaurora.org>
+Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com> <ycistak@gmail.com>
 Asahi Lina <lina+kernel@asahilina.net> <lina@asahilina.net>
 Ashok Raj Nagarajan <quic_arnagara@quicinc.com> <arnagara@codeaurora.org>
 Ashwin Chaugule <quic_ashwinc@quicinc.com> <ashwinc@codeaurora.org>
_

Patches currently in -mm which might be from asafbertizlioglu@gmail.com are


