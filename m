Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272845;
	b=NEgFL3hB0T4h081JCfkCDp3K9SND5oJMZpK8GxpLM97QZheKtyD1MA2OEgdT2W26Dd5+
	 StCq/+thiGMTNC5uVX8bqPzt+gLzhAizc/jsAf/Z1tW9eqPixkgTl0jPvPFC9AzGCc3dB
	 6CeifEnwYRg9w03uEQondb92l626uk3p3x4IOD9X3/lvHQ+NWlZs8fz/ZOlZ06hFxCf4X
	 DeNyBCP64N4WxWzSiYeF2AaLSlh8VvPdy3y3GaZj7RKcuYrHhbzNXnXTGb0WVe5X30r8T
	 clu6tq9wsjLikO7VzqhLX/+bO0CqUmtQ3SPPIj62uYQBB0IsJNJxwqDyhjgUry5o3dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
	b=HtUv04Hz5yTQ/4WYNBttdgZNN6XSCThGuOaV1CoUx2m3Jkf02Re0xHQD/zqL6RTiKzy3
	 bPZz8NY2B4/h1OsbBbCIRZa2K3tkLq2RphBqnkz7yoNOqtZxZR+wNhubyBGavYEtUhUJn
	 P595L2aOC4xYcUnOwpGc41eoKQBUI/cpsdlqZuB0dXINKBkIE4G8iP0mQ7ksU1WL8HZgY
	 ncavTIqyr4RB9Jg2/WCsRVbUhFh6eCCHF/7AjJ6OPAvs5E73DyHpy6f9qxTkhzjYnGB2k
	 /wCvIrKdJpRtL2kjIoHqAF4qhQ7dpTo5DOhcdQD6oci/dtT06INMUFM0oGx8kS+Tz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCQShNYs;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B0D606A322
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 18:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B0D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCQShNYs
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so25432205ad.1
        for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 10:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272844; x=1797877644; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=lCQShNYs4Z+VkjejdtzMv/kc3T3to73hjUHgujhM6c6CDGqKoUE1GTCgm1HdeWCS82
         CaQ+3gucKoy3L4z9WEoe4D9hFbVYhBFyx8nra2L9bwOTt+N+l5Me26uQ7Gl5LjqTjgvy
         jwX93SJgfByQaqi1/7FEgGhSdgUKlwx+Y+ItE+vYBjOpFtgqUpqqQIf4Q1Xb1PUEf37d
         Br86H9AhEBk4T2DBOQDnGLsrIIec6zb3lWaPTKct3m7gE5q4hXCBtnSthUXKBwtU66Nm
         ZMUg5gGcVzm1RH4o0GNdAQPOwzO3LCl6kM6Wvt6ULOpN3NH5MDTsZ1FvHQ+qrzTJ+vo7
         hfZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272844; x=1797877644;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=qyqqM1KzrlpepbpAW+XFJCIoXEKtY46VsJU5NWNJAjK1sTCY564zEHK2FFfScx79Av
         +pWxcSARXw4p09jR3bkNtasUHHJiU152Cj1zcTA4RefKYORyFg/Ce2XzTJF7hbfZh8oW
         ZnEvUl2V+8RyKiTDaA1NRugLVqGrxxqXnaTsCvIOLlF+EJrm2AonrYpkl1YcvZxJOCY/
         E/3nsd8Eh34on0WmyhEVOS7vXplpvK6cKW84TPDtD3+wN+SWuN1zX193jzFI0p8A4rPf
         YZMJzjhmA6LJTD49x6lkklE+G09ypyXnwd+7kqrMZ19/a805b1s2T+YivQIjs4s2RGd9
         7brA==
X-Forwarded-Encrypted: i=1; AL+hErEqdkh2zBR4r1fMwPti2IHyVFWeg8R7f8zS0sgk0RhZ3fMGF7wwB8c4CvZrJVoYYaZHXB5OIIB9ehNZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9hZKO2PjtD0dcKcjQXVZzbJBDeFsHJAGqW9dg+FOzbs58bntxr
	5qa4+qELmju8jvmeBvWDrbbl0XjB/rx5c4sjPF3YfA8DQXLokp8S+l1z
X-Gm-Gg: AZFdTZeTJ5g/zLbLZV1PWbeGXGa4/wJa7tsFEoPxGR0ruEte4Yy/7XJUCzlYm2BWEya
	t/kAqvc0LiGOLOi5hsliwV4hFClwqpcIl4+aCsJkpNVsQ5gzHWKDAGcMyZYtSEr08e1oqniAZ/p
	GP3V4gUgJ8QuYsCvg9GPIwthJdoOW0zrLyvKqhP+6QwX83yGJSWdCPtLIn+AJ7UlsffznYN+ujg
	5/R1uGymVQCV2BlA6bVTIw3tK0LN9D4tuduKtZHXcFSATPKwzzDseVBQ5UZO//JRHhKwhGFvBmi
	g3OKKOGHUFDJmKI2wy80p/3CA/TO+2BFoGvNpdRkDicqZiLNU7Tf1QMIAoDH/wpbSrTKDkYX9kc
	KtreQEa+4rwb8qCYo/ImN72nbKVLk3fo7XHBGcXhKWRl8sF82vRMOrwmuldzZD5tyToHIMIatU2
	0Hwbuu8LNE89Y1uFupTi1xv/6otybmskHorxNTjQD61EYzFF0aLjrVEkTkJe/ONlHsJO0Omvbhc
	B9GG197EyIumMHDJbgmiMloR1a6mJx+9UcMNaKGRqLITxEbAlsHXyB3/o9h1SLVYoFwAkziHHTJ
	6cdJv7vyxS/a5Rf3aippQTcUkvyOaG6YS+KAWH+SvMFjbdgubU7wwivP+IXeyvhtwM/m92uxxr5
	B9y2GgQNuexaMBmz1tQlg2hpQbKtfTuF2xuY64O9ClHX0paMK8K8FnAr4X0KprtbvX6x8GYXS+c
	3q2ZFo8R0=
X-Received: by 2002:a05:6a20:431c:b0:41d:bb2:654 with SMTP id adf61e73a8af0-4234181518amr6165535637.43.1797272844141;
        Mon, 14 Dec 2026 10:27:24 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:23 -0800 (PST)
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] mm/damon/core: apply damos core filter in
 __damos_valid_target()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156930.101.11108558616599302603.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-3-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:34 -0800 SJ Park wrote:

> Handle core filters and damos_access_pattern together in the central
> region selection function, __damos_valid_target().

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
