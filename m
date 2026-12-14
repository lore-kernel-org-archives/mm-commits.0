Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272859;
	b=NZZLkeJG5nZ4WRthdSVqyetuPjjplrHIuiFyjhjLaQ0EMIAKJB+teQ7YVgpXzF72OLkr
	 xGmeWIH99DMw9OusMVKEBFwx0oZJkgK5XErzT8itlwponVlpb3k2t1YyiCSEcl0LEpTfM
	 voM7HGV3cgjNMDyyYveFfmbZIt/PKO+Ek7Ku/xdCwQtaeXq/wbeVCnc4I6LttrVWrL9T/
	 6/+kgZ9RljCN7N6/quogFFxy0+sQL256ZBSTIN/BSsWspd80S0scbkCTHbhg2I059BIZR
	 Hx5Og1oTBcyTJhkFldkLijxEJWbLXXqv7csbKfYg0goxWOuZZpIsNnoMpyO6E2bfBaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
	b=XtXo2kBmdY8hgfQyZJhDr0S4yqTOYHJ5EpnoVYoEVbQ+7pC6ThOv3TZYBGFOF5Mzeqe3
	 BmCnACxfe36CA51mo4T65YjelV+acpzjkMrFo1JxeOj+nnfRFxQO4M8990MVUU+IYGl6F
	 MZBiXWP+HnHFNEp1dKXCtn2s5dnuFadV6zs+zZY4mxWx4BgyJObMnjGeXPpFV6DAWAKIk
	 B67mAuy8h18oUTGDi329ckK/jRTm5wqocjOIWJ35gM3BkNa5v5LbqrLd6nNweW9mTmEVO
	 6h82QVSrFEKre8MEg6g/F1hzzWobsP7FbXFzul58ZcN9ccmPrvSyrBv/khhqe5oMYhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCF1mCNM;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1216606A329
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 18:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1216606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCF1mCNM
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f15523ca79so5413055ad.0
        for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 10:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272858; x=1797877658; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=tCF1mCNMlYbSzZjmmFvrbPdFGcM4f/H7cpmPlewB9DJNQivdOIutvuA9df3PCKUaS6
         L6mPy1DZuj6LotrB4/McMwEG5DeFMybPvKbNl6/cqXFO3s5MNWgd7bkSqoR6d42LE44e
         ku/H1jXHlA3BGsp2XVj52jWryDmQBlWXg+0373Xw5J2/hZPVPbEhnEezNcNeaJS+Gbp8
         Npm9hKQ1//BbXCtpCHK0bc9RgQRxvFhcezIWbLFeSA4XMOOL2BIvtHnTkUt1pzVMqIJP
         VKUx96QkniWrmSU+SHKXs3Ne2ffSSp+bElT9dThy67OxYhngVuciK8YLETr4TujGuS1F
         VdaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272858; x=1797877658;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=oSdCZPyedicZxcLBirWv7vZVaelhJapA5znaUnjV3i2QhOYAWIwRbFk99LMKOuWIbQ
         +tVIwDYujcwpVsgDmCR62ViwQ3KYmfqG/etuUQVeRauARsNF0tFTjH6+7V7oMABNJyTb
         j4CMLDwMhiWdW4xLZOEP69KrI9IlfPM4BmN68ceAL8qgXO6s3K7c0Hjv18AnpFOnLKrw
         oT29utYdQyPl7nV8gO9OSDqz0Yxgrbe3Bcdc2Zp1kSv/r3nRP89V0DjcyvjjZOBJiORs
         eg9O4EwKcCGWDzqtIYsHH8eJ3eHyltUB/G9mn1DKGEfK8TJIRyaYFPLITfsYhz/B2Drh
         bJtw==
X-Forwarded-Encrypted: i=1; AL+hErHnmSXwsHkD/6fCM6UeCr3m1F+aRjf98IH4GakDFWFymRq2ylhvh2E2Cee8zZVvC0JvJWV1ecdTe0CU@vger.kernel.org
X-Gm-Message-State: APuU4Z9cRcaej37D3wk9H/Aosa7dEgEiCvghNf7vehs9+PIMRUU3ZyZj
	YM8MyIRNeAfjidXdIkboVTn+HJm+XqumR8nkJlXIufHgOw+q78dZ5lj8IgGfb5chdxr+dA1d90Y
	=
X-Gm-Gg: AZFdTZcwo6s9fKRj9hMUZ5S/uglIBUYh/AZ75+ynPZPOMXtJYXa1PI+4ZMRz/1dbNa+
	QxZc7jrhoRInhfCInxvmzVtWk8s2a5v1+SWxjcRsoVUkxqP4p9NoGBn/VkZV/HSvCymVQ3xQsbV
	wPCRsGIvFyMlhXxBFRMX6NhJpcWaZxXaczaw0k3VJNh4+7Lw4Dj5qLPocdTyDJo3bkEs66dspP3
	b6+sMMudzuxadJVy2uXdyi8Z91FgFIQHB3E/hVVaceQo52gzAgxO6gc2Jm53gXCivAgWUEm8jiX
	FZyw8TRoqqr3l66Ks2/mPZnCEpSZZUiVzQNgqGePJWeq9Hu0ToOddv/p70OUwg3URCeDpUJKXrc
	fY+fqufpvC/lVpf2O+QOrJdGpWE1XlEOJVL/98xPC4Ux5dtDM5XryNEqiUrFraA1KSiakB8IL3h
	i3Rs0H11vi3H6Vf1iHodPwxf6HMyag32uvDmoMSzRoRIBQCMeTF9BSWT9DgA/4FJbAPNTC+Bgh1
	BHI41TWqYZ5cGDDp3JHR5W6xLRUVgMYAPHuBHcnPtNwAfLSx8XyfllbxzsqSN5HPaYEi2pctozp
	dAY6ifNlj10iKymwHgjbDTgYd2uRnNiJT10WIsXppLhbzZzUJ1tkGHeg1qEHTPllh7BMi7wL5oC
	OunnqKDdL4/tZqLXTqrO03e2ZaJGFTr6q3ssQ3SBybnr78DWyQO2h+tJl5Mia7w==
X-Received: by 2002:a05:6a21:2c03:b0:425:6871:4846 with SMTP id adf61e73a8af0-4268b424a07mr674750637.28.1797272857972;
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3 3/3] mm/damon/api: clarify node_eligible_mem_bp is
 access pattern-eligible
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156959.105.12170670520961034462.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-4-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:35 -0800 SJ Park wrote:

> The node_eligible_mem_bp is for memory that is eligible by the
> damos_access_pattern.  It doesn’t count DAMOS core filters.

Thanks for clarifying this.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
