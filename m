Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272916;
	b=R1Mmif97A3d/aDa7jnXdOU98Lwr0ySSiZ27PztKyjjSuR0HqKgCAfm8DoGZa7mUPXgAn
	 lUKOlzV1dw8OxqmVHu/rbGxCOH+BFu4zDJ9pZFH7lKtk9jfW1OwqC7VHQnyd2+LHwcg7C
	 K+KMEtZzsWz/i3SWQFSF8UzM3Wv0gIk4lKkK5K7J8sEsDcw/sLXTDitAnfADeXf7Rr1t9
	 7JnnXz3TvW19Fl8/AaUyRzcj/+3CPoRfqC8r6VkTPDme8+XFBRpoDtIWbYO2Y0Bv6oHlW
	 L0HbpSza6OUgiH3JFfebSn6gAX7mZnxgxPwfoGkYJcvTAmOx3FJ/KUJC2x/AD/BduRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
	b=pO7WFN4N7g+apn2TRUuzfV10vvgqgd/BzD+fcyTVm6ob1X1faiDqKiDRgY8rzYHFpPMZ
	 BiS0IOqK4J+g1Pz3v0qgz9AZ77xTbZ/lrwnIZr9M0TdpiVKZG4K9iCTTz5U4CscY41QHc
	 UC6/1rLJzg+JPOWmuWl6/KljrUtJVVFyzFFm4Nk70V8udBnzoOs/GWg8NFTKaYXJke64L
	 apQ3duxKHWas3T9OJlFsiPQb5Cg2zFLYTUaG7KiSggKWpWHBayXWnbGhpLz6WzUavEJEY
	 YY26TrE5oGXxX2xYmT2jIk7z+wCScSmJIX4tM8b0Ustny67LEYr96eDdliCX9fGtzsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeIDavsD;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF9C606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 18:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeIDavsD
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1c94c0bdfso626464a12.1
        for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 10:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272914; x=1797877714; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=qeIDavsDR6WqGslNYR/7Bvokt8SRkbwXcpFjM9ggh+ytUFLzchwzthd2mMQnTSij70
         VUOFYQvIjDOkiWHUWhHgGXjVNIHiJoQri2RfurqDSbRn5UQXdclkwhwY0uUK3T0xRZPg
         cJAmolL/ZvSwb/+dzbQlteHjCrdEuB66HjYmecltNB62kInCjm0PWO5DOfqv5H+iffEL
         Z86078CGR+2HJYgVL4k3L/QlceZ5EbMoc3e6VGw0H52ahznb9oM5ZTK8+MfG0ckqzG2C
         miEqmw+jMnkxy9zmcrMq237W9n7dqmeEUFaN94TGIHxDY50/odQcsVX3IIeg4JfxNmjd
         ieZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272914; x=1797877714;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=K1uM4yFXePVF4PjGV2hQ/tPCA3rH2EPN0Db6uLE+1QDR4sJF0n27d5lnXwqu027l5V
         Ig8f35lGdToG0iKAIqGWtvuXrIEsd5/EKl6EC+NSnJ7L59Nrxg+NJkFQhd2dbJdQGGp2
         MI3ZOLIY0HVftqbzeoMbzI31FHRFlT28sdqYVydDIIcJdChE1YCOuCwNmOdPENc14oc0
         t47S1zYOZHAugqA49KHi7ONyZTd6CHxMFfmRJd5TBBczq+xPijlDLwcsLgi8DJqxUmhP
         oCN3zJyEiUDPaYAsulifmurmpJ1GC7hCl0xeNgVvpIWMYX8BkpTlQoGxglyOB60zr4K/
         5h0Q==
X-Forwarded-Encrypted: i=1; AL+hErFFRKH+BvNqu+A5RMwCZdjbe18LXZd62A/14FdEPBOYxFFayK6G8R5f+myq6RRFvCO9i5ladZjtyLSQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/sLwtpLD6XGu/3Oqo+0BIn9Hkn8xyE/RxIJYVoJYzt/d4v5mcN
	U+rSNaXK6ungTePa6FPvGBh7TjIhXKmrJfwNio/Uer+MABC95VWnZc5g
X-Gm-Gg: AZFdTZfoIEWLdsNNwUgClqhCdxky9yqL+ZsWEJTrVVgC9oQEijSmGG3rwTEMlZelkSJ
	isqMQcwVo5inFxbHdMlmmXFKZcjrGIiSDUg4u7eC6UAa7B3TThCHghU6KsTSw5unaApLfjC9FUS
	kcAQCQF9dkld8d+sHDeOCLaT2VFh4AM9pfZw2K6EYl0tN4fcgp2IA5pjYd24FwmZdQMQX8CpHGs
	hl+9pgJikoFe47CsyDRGlNhIfqNC4J5pS74raBirObkG9+NyWe3V+RHdu00ZIrqD0rJBIDUFGlx
	f72vdMQx5B0UlG47LBLhhUg/41vumm2rBfXROu3sA+G0+ze1cPojJ0inszQb9Z0LkWipbItU0wS
	mEfnXEQyVUaCm/yn7bZFb/tQEPO5P+nvxFvuU5pYI8uBzuJLa29WupaqCqd5D4g8FreMO/+wo7N
	iQIdDfjdetoF/ohLwr6O8wzHe5a5NEoNiFmX0RE5sBRWJMS7ASeWTbMRwjZ5GMsGEFvj8q491Hq
	uOBCghVy6adNTi6KSMR7qmGUFYUp6khfbgXcpb7ukWGVAHOEO5NLIfWAYFHk2cVXVBEV0l3MtZu
	tZ697QW2qo3HvwVkohWd/lMSygQIGPfQAK0BxeiDZhibC7KlRPSHosFdAw9Xe3+VKkdTQ60Race
	UzLAURalG8Av1DmCyrhYXwtpN+A/NWfFfLm0cQnSG5+4gEeO3FPPhkADyGFqA3Q==
X-Received: by 2002:a05:6a20:eeca:10b0:41c:291a:befb with SMTP id adf61e73a8af0-422f362da16mr3988361637.14.1797272914430;
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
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
Subject: Re: [PATCH v4 2/4] mm/damon/paddr: prevent address wrap in LRU
 action walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157082.121.15341682643867397930.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-3-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:46 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
