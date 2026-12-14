Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272944;
	b=wnZ8cpmY1xpeYQHcIwC6cdPDgPsIEO/DjW6GZqVZlZuIJhJDztm4hWYmdRj4DiNA02y8
	 iw3m1sPTm6vLyk1wBPByzVifL6wJ3rgOFql5/9g/QfkD4LhiTDWWFGxP/gg6v4+UmxgkH
	 WjM4um+IO6muIfoioHvZL8/k1AGcMDdRz11P/UnhjX0YcBAfk3shQoMuTPW7PiO+YZ+5P
	 +JKN27Evo9UjnIDRJXJYRsyc9TR7W3E/VT09yn2LY8mPn9I1k07/9vpZXHCSabOIR7l0S
	 kivN7Kzs2LI5ZAnq76ChUvryrjnsomGh8nUkZStHYAKy2X9MGLxOoktkTHPZ1dDveNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
	b=SeTnGvuNHIPpUSsf9k0QcOlnbcuEuw8woREFbQzbH+ggmY7O+6PS8PhTUwq37Ct+9v1w
	 SdgWBnkmlIcILAZu3wEB7AKCe/B1V99mcPuxalfCNNhPhu0iw4fHWWIYuYrjo3VtazUY/
	 WB/fACj5qNFRwJXNVUE7+h3fDtUp3TjUYhPDza17wKBdYUYAG++J5upT9riPz697wmghh
	 Pz2t3wLlvocKPU3WYoBSdLHPGGYIBCUpeyECMdx8b6Yj8EKeSElJqnl0/nHGHWlX7ITdW
	 A3OqrGc6voH7Ta+og/q50OIiXIBsOI+TF8Y/Q0tdTY+E8Cw/frXdtn4uQbMMQAQsSZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RS4e4eJi;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3334606A32D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 18:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3334606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RS4e4eJi
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so13031885ad.1
        for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 10:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272943; x=1797877743; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=RS4e4eJiQhOJsZgFE07JIryQT0ANIP58LOPawB4tOxf2QFB2pwR5YeTUE1BPjh8taV
         B4Prkm2yt/Hsgwcb3p0OjLn2YlxJmTKmQUoWjb/+oozTbE0trPqBjjwbvLR9Gq0Aw4Dj
         JxVjaYNxOZHwD+32LK4Ricnis/Zgry/id0yvmVZ0wIA5rlByItcCLBJ1xQOxNsiteiEj
         3Mjj93obv9vdGJZxDdaCMtIpjbsK6KQvWS0ZAC9RsyuH/lohwZQNELepU64hg9ey1yaE
         sruOHC6cpqfuIH3tpz70/NODyLUx/s41VGoKi3GuhDgdzH5ZLX81sj7jy27FqQDelrtE
         /WEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272943; x=1797877743;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=uhMmaBhppMQ0Nl/LgrKGFd85rMh6JU+FUj2rjq5/GzRnzl3i2eodnGioHBCVu1JEqo
         QELRR7A8g2Kbsa65FzxQa4sB2sRVzXMiFvTgHr2nyAmbUrFVnNwkF+XjuNOz75h3DI7m
         SrT+qUVTnzt1XUhKjuBBGzzBgeObSZQp7vk07lK6bCy+5Qu3zZrkkeoG4dDRTwXEFOIm
         LCvVdpikcJDQv9Bu+yoKyOwdO2oCihS/HrGZKa/Tw3kD6BmOplxo/Uri6lHPJOnzu/WT
         lvWaGtLotjqx4472eNBJp1hd7Vd2pOCoAioBNklD/9c3FWn52Ll86y1TNj59ZzGhUfyT
         T7cg==
X-Forwarded-Encrypted: i=1; AL+hErGwO3rCZm7CHYiuVpqhPXrCdIqBDB7UE3vFAGBbIUEXkJwoRX3GlDzql2Qi961572FArW4vXdAaPvfb@vger.kernel.org
X-Gm-Message-State: APuU4Z9QCoYG1acTUDALth2JpyJG4Q9F6N+USDUS9H0j3AjZRHgK46JQ
	Flby9gXITt0nr1N8OsBGqOUSP4/KAh0XDcGudCc/LInx0ykK/IryADUd
X-Gm-Gg: AZFdTZcDQIteT5XM50SyMfKYBGG5o8s3k6eU9+6MSmD0F6KS4WWTRINw73+rq8A0/s/
	EI0MeXWAH7JcBiQ4m3pCo2wqLJgC8LHY4JxWcmc2PCL5pcFjrmVoG+vFuczPPf3sA/URWru1ucP
	hN//9eKhnkijzBYTxD9p6JaK8XMswJ6YTbK9P98ks4hml7K+T7Bsr5k6IXmtplUSk87lm4SLccj
	ZKZAsvj8/gkdehrAMeuhTyPp2DtRg1e6XtJ4iTaLGCX+E//y8RqWWkyYdCd1CAiqhUSWkQZmU9u
	AtlIbCsKJQbuK8J1DLSnyJ++5ONUUAzeQUUwk5wHwKL12KTsuvhkDmJFKYzYEBdUgF8tj/s2Pbr
	cPO2ok+VUEoch2LCkKwmGdY+u2Br9Jz6zzvaITsKExP5v9IhbsZ4iXCYuTD/mPMAI3DJ/pWaBhV
	r/Ptpq8e2/BEzI9oqKdWkf9U9+0canjVBHyOeEb+w48Vr1/9NcyxMiHhPTmwzxBnxjYoD9dftox
	ycsV45H6P1wxVg+9MmFQnVaB65bTrX4jeYAN8QZPPViSAHWlBDMKy7NMqWE9+kIEovh8bBYI8OO
	rhiu4yjqQDOQjEEDwyu27rZUBMQuTvaK57YZAM0LfHXkYfUwzBhCHHLl21SUY29L0MwEzPZiV82
	uP+uAmeQ7QR3/eytej+vlQ6vC9D1QhhQBKy/mtMETZGkAonuyNL34hfAPfJoLNw==
X-Received: by 2002:a05:6a20:3d0e:b0:41c:945f:7083 with SMTP id adf61e73a8af0-42342219548mr6497547637.60.1797272943142;
        Mon, 14 Dec 2026 10:29:03 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:29:02 -0800 (PST)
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
Subject: Re: [PATCH v4 4/4] mm/damon/paddr: prevent address wrap in stat
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157154.129.11956166063088750168.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-5-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-5-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:48 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
