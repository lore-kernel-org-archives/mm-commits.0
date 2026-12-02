Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183456;
	b=2DW72yttt7hmXtuJznUT86idKyNy0fcDZakGjf8hQxGx99cgyu2VkmxjdmSw+wfHjYH/
	 ilmHUgPhkMWQpz3+xzGiRDpjdCQE5YTEHpQ8nFH6yJMR4ij1sDrtRupibx7HbHG0jktmo
	 0SKYf/7jcEdNadKJPKBuS6TcXeXAKrFd4zQ8NazFybFx6Gt98xspKJDicHO2MszKl5bNv
	 zWKDY90Ggc1nfdalYXf//07Df5M/hH5tNOa2mSioR5jjHEkrM1ZdP5wMqC1PEMxjJyzrZ
	 dAQSwhixE5VuPWB5HKcoRV0ud4KKxAgHCevNtrRCjvt0G9yvgQr9cF78Fpu6Nvta/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183456;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1M2+BSyTq1Mi+oTChyE04iqqdaik4gfDK3EyLz5iKkM=;
	b=z4EZIImuoZRMjs15LoPw2svePcmBecekvg5ujTNITSPRlxrOs5s71XN0+pLIBB66pGLW
	 Zw/wOip8g5YeS5Ta+J34BizkiwT76vRZst7cjfyucbTvTXTfxQmwlFw7A8cnLBjzXynSY
	 5Q8TkbRHrgc8QaQ8Kr/PmwIEro+J2MpkZL2hgWjGjXVFsl+friI0CoCfERIN9gPUDxhgx
	 gUs9LAznGFTSIqUS8B79EBYZ18GACnnZ6uEbhbkPbz7dG6y1hw1MN6NjlXjC+ZB4j61Uk
	 PlrhCdyBaOKt6ZPo1QUE5M8MxvO4mYQBXaQqKk2FNzYTVXVX4MYASJTs6ypArym2esg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QP7uXTzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DB1606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QP7uXTzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C76261F00897;
	Wed,  2 Dec 2026 03:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183455;
	bh=1M2+BSyTq1Mi+oTChyE04iqqdaik4gfDK3EyLz5iKkM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=QP7uXTzdrHjTGkxoZ6ictxY4V9gczPkRY9/6JV6O6Abv5lD5LnoPSUt7/ka/3RVie
	 9F8X83r2gts45W/0ppSBY59Y6QGAlKIOsdEMWATN/dvcHYrgHFubtDLJN8kyWrrHRl
	 rFwGJ/vQdS7UhfocNornDSBK8cYVpA2iRNKAvA9k=
Date: Tue, 01 Dec 2026 19:50:55 -0800
To: mm-commits@vger.kernel.org,jeff.johnson@oss.qualcomm.com,
	yuanfang.zhang@oss.qualcomm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120070941.2814556-1-yuanfang.zhang@oss.qualcomm.com>
References: <20261120070941.2814556-1-yuanfang.zhang@oss.qualcomm.com>
Subject: [merged mm-nonmm-hotfixes-stable] mailmap-add-entry-for-yuanfang-zhang.patch removed from -mm tree
Message-Id: <20261202035055.C76261F00897@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mailmap: add entry for Yuanfang Zhang
has been removed from the -mm tree.  Its filename was
     mailmap-add-entry-for-yuanfang-zhang.patch

This patch was dropped because it was merged into the mm-nonmm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Subject: mailmap: add entry for Yuanfang Zhang
Date: Thu, 19 Nov 2026 23:09:41 -0800

Map past iterations of my e-mail addresses to the current one.

Link: https://patch.msgid.link/20261120070941.2814556-1-yuanfang.zhang@oss.qualcomm.com
Signed-off-by: Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-yuanfang-zhang
+++ a/.mailmap
@@ -1046,6 +1046,7 @@ Yixun Lan <dlan@kernel.org> <dlan@gentoo
 Yixun Lan <dlan@kernel.org> <yixun.lan@amlogic.com>
 Yosry Ahmed <yosry@kernel.org> <yosryahmed@google.com>
 Yosry Ahmed <yosry@kernel.org> <yosry.ahmed@linux.dev>
+Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com> <quic_yuanfang@quicinc.com>
 Yu-Chun Lin <eleanor.lin@realtek.com> <eleanor15x@gmail.com>
 Yusuke Goda <goda.yusuke@renesas.com>
 Zack Rusin <zack.rusin@broadcom.com> <zackr@vmware.com>
_

Patches currently in -mm which might be from yuanfang.zhang@oss.qualcomm.com are


