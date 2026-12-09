Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793396;
	b=vsePzrjb+wHgSfcq8BZOQjHwe1pJ5TcREXFPkUoaDojeE75dcFHl8+7U+tOP5pEWqGlM
	 vmD/NFqUlvaZyS/9cI7mQkrFIaefHKDZ0C2UVyHz5Bk8J8vpJlU0HQwAFq7XTKpfX5Ix3
	 CqJew6NTDO4iiCZZj669GxuSswXue4lhK/o+PR7wT47TafTVYwnwIiOUcvISSkSUAbV+7
	 gsgupwCSNQzLABpuavJAoSLkNJb8nASq8rLGI2EbHj7IEPcl7uqN/JlosLhWzmyy4SZtW
	 wW9+u40/BOqJbSnxbm2vFL58LZyaBsjvgmpxr09J+dzNROlOFa4uhet+xFCe9N4FxsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793396;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zzUpNxZudgZloXITMHcl13el7hAFmdXtbvN/7pQx/VA=;
	b=qH1tXJZFA1pCnaez35mbeKKte5iIlytb8FQsXsasa93LIjGZUmn9k1lgXzEdu44H2e/2
	 ayJIhVu1yFXb28XGJQW+ATCEEfB1HKCpfwDlhXnEX2i9sue1AUG1RD9I2FK+7ryhXevx/
	 xFMDxxXSMbZ+rzMh2E2x3WFT/w/ZcbgcIPAOYJtj6P9rlm3Bk1OXW5eDeWR8A3+KcZwk6
	 VswmId2ybwtfdJA16J5rzovWEeS+2de0GT1ujUoIpE6sy8A58vbfG8utVnnxmDMJoaDla
	 wCzEf5xp8SikS5Jyn+bQcickqXpw3Sm16Hd2vHxXyo99ERHT6Waba6W044RA+7quHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iINyen6h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA316606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iINyen6h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B001F0092B;
	Wed,  9 Dec 2026 05:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793396;
	bh=zzUpNxZudgZloXITMHcl13el7hAFmdXtbvN/7pQx/VA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iINyen6hMNy9DIW90qXYe6tTqd8sOxjucaDYt+rgAd0kEgsYDyXFx4qIABrdEP0IO
	 7QyyHNkrJkvqKETESe4EAbtBdtLjqUPGWk0v1wuRIpCmDj/YAHVO1omMUqkqs1vzL8
	 SCe3s3ST8RkgELYWKnhljtzuECO9QgeCDJQse2aw=
Date: Tue, 08 Dec 2026 21:16:35 -0800
To: mm-commits@vger.kernel.org,veerendranath.jakkam@oss.qualcomm.com,
	kavita.kavita@oss.qualcomm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203061721.2486193-1-kavita.kavita@oss.qualcomm.com>
References: <20261203061721.2486193-1-kavita.kavita@oss.qualcomm.com>
Subject: [merged mm-hotfixes-stable] mailmap-add-entry-for-kavita-kavita.patch removed from -mm tree
Message-Id: <20261209051636.51B001F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: .mailmap: add entry for Kavita Kavita
has been removed from the -mm tree.  Its filename was
     mailmap-add-entry-for-kavita-kavita.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
Subject: .mailmap: add entry for Kavita Kavita
Date: Thu,  3 Dec 2026 11:47:21 +0530

Map past iterations of my e-mail address to the current one.

Link: https://patch.msgid.link/20261203061721.2486193-1-kavita.kavita@oss.qualcomm.com
Signed-off-by: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: <veerendranath.jakkam@oss.qualcomm.com>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-kavita-kavita
+++ a/.mailmap
@@ -522,6 +522,7 @@ Kalle Valo <kvalo@kernel.org> <quic_kval
 Kalyan Thota <quic_kalyant@quicinc.com> <kalyan_t@codeaurora.org>
 Karthikeyan Periyasamy <quic_periyasa@quicinc.com> <periyasa@codeaurora.org>
 Kathiravan T <quic_kathirav@quicinc.com> <kathirav@codeaurora.org>
+Kavita Kavita <kavita.kavita@oss.qualcomm.com> <quic_kkavita@quicinc.com>
 Kay Sievers <kay.sievers@vrfy.org>
 Kees Cook <kees@kernel.org> <kees.cook@canonical.com>
 Kees Cook <kees@kernel.org> <keescook@chromium.org>
_

Patches currently in -mm which might be from kavita.kavita@oss.qualcomm.com are


