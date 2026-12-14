Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272930;
	b=2o1V1G1EjliiEYRPPD15uKaTaN3RQU8IgmsFDk8gawrIxwYSSakdrrQmILLhFPQljMbY
	 DPz8iKFA7vDp3tMZuCX71r5pA+bv+BWPm8nFLj1HnoVhse99l7DGFWWR0qK2efpZ9ytAn
	 /oxyJbAPcm8npWPJeTxe4Ro3Tqyrww6GNHEKLdX6iq1GYys1bYflQT3HQFp6WpjW9SMN6
	 pSw2/ZkU1Y81mjCShQmlKhpbz7OlqhsEgct57Wm1jeGdVXuWwnt+eMF25JgqeoqwPTFox
	 6LXssWP0tYe8JFhFnGtG4dFov/FMu7H2hxK2IC8X0IyUNswwaW8jpPJxtxDxJ2WyP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
	b=t1BfNQKdwJ/IvQpIpLJW89NA2KRbopZqjfZvZWM2Q/7CukLmuzMdFer7XmA1AGKh7PlW
	 hGjJlYk9v8TnWJfqw9266DDTtBM8mjZjS5tqzoiwdxb02HA5qzm4RXg6zKlqRsoiw8ung
	 m5fXDn3uu7OcRxdZtDF3/DBdd7cDULBGU36To+Gcamd3nvg8HqgOKZ1fMna9+bWBKcWVY
	 rQe7RkJFGY49F7sPF+1NRVhe/UH9paL4fJZSaDHmxPZ6cBhyksjQwg3lBlW6qK1h+Hlv7
	 4A7G+32KVpipAiakixb+fmAK/w/PKB+J6Nb/0fUW9pDDnlljqLS/9ZweIsyk6eVxfeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAmmd5A3;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3385606A31F
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 18:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3385606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAmmd5A3
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b56fd1ac34so173192a91.1
        for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 10:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272929; x=1797877729; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=kAmmd5A3/L6pMkUBRfnACOYE/NSZSQuKrsYsDiVy/iihCiixztFoknhtAqb7Q9QtUD
         HUwbcT8IvenPloMXtkqST5UkjHZ087wPP1m23AZpIZjnfyCds3sRNuP657SNHehXdnC8
         q9Q5uEp0lKKTMVRhITuGwD7c6FwlXrBgDcF9/VIkbB/LaSjViZnWoL++66lvs5ynMNKW
         iy7DRO3MLMfZ6BaYV4y9jdgXNzWGcd0WKP/FiMfIxJdKXR0aMqmglPrpn9nVzB8cpVmd
         nBSIy6r8DwblAk8cDTInqTM0YeSoDnCOJhv8khUDxgtd9bs9NbaMmwMFPhAhHvy4P7hV
         XuDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272929; x=1797877729;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=o1J7IdnoFTEBNT79K8PHpN3rB16v85DMr841ckJrxccGPFdLbXaZackLO8+wC5+jc6
         2cEga8pLqFoYKGCHvEQJjmIMXQzOS2N9zV07bdMdmxoiGO19m4Bdwu+dqw+giIpBC2sV
         23E/A/kI9T1mE3vraAjvozfwo9B1r84oyV/LIpfFnKL5aBmZb8ymU0ifv0bUgs9+cTBT
         uTTTyjxqYClgb03sQ3cSVV9e3e8wBlIrn6H8dGlxwz+aiEoe6GYCm4COA05+uoRXoB89
         znCbgPGw9SrKgCDbUicgYV2FrsH9IKUNr8cJRjdYNSrfp4gCs+zf/A9Sip05e9/u7f1k
         RzkA==
X-Forwarded-Encrypted: i=1; AL+hErFkmg48EInmSg6tNAcchUDIhcyghP1kCw3uB9ghqnC5N2+AWIkCoHabSYOXh/XGFR91cAymT8PA2VUk@vger.kernel.org
X-Gm-Message-State: APuU4Z8amPBX8vkqTd1mD+ArQbwVuXiACMN61WB+KUgfPAg49Nyxz2J8
	unMDmvIlwhbRJ9kgoGlydDwAMEgNVRsiaRlJDtKwmNSbhOvP+Za4f61O
X-Gm-Gg: AZFdTZckWs4siYzuTPZoz/aXQ4T6tBN8ItytFRRocr3fT1l6w6mjJtsn3qIqLL2F9QC
	1mpStwSfhpK5jb5zODwpt6f2zpyff0QUHlfY9NVeFn+kC1WOGvSLNcThJJyurHM01ljDyfPX+bO
	+x+WtZFMyQ6NskKP0u6QUOu/zsW0kLKIUUemXPl0W4bNGnegMfP+m7HQ258Tl+5+M3aGFNX5nAD
	ry/9RnzRDEmhmv7Go5Y1nwkE/Ry2W3ipmEK2CTm6Z6xcFfUNL7inMZKtV4twOe864oJQZrDoztQ
	s3DZxHgiHYgf1KoqFWsOYgYem4BcbEHsNQw32WM/pqQJT33R3XsbDPdR36WtjEN6oXc+Zx5PtG4
	7lycynIUwTE3Oiml5Ag402By2M3CiENbnUE/P3g92NK6GHIfXni90YX6hsLXUcUW5myPfrbP1c5
	MIl9BcXy9uWp+LQ27bGCHRArC7kK/DJAcAkFD9V0GPOe3sEVR8X4AV1geusZawIcRs+qig5hxU0
	8q1d0y+fryHi0KgcvsMD2M61sjELXskZ9nG2YhFEAVPz8no6eobDR6OU8wpWs8Qj3RuTARol9Ft
	b0i8hEB1GDhfLsB4k+uzMCBHj1g5w2DOJ4uTut1AMoS6EK8GSJgOWcaXHaIUpPZoYlaB6gXctEr
	nWonTnZPDhHcdxsdPN0RvY+u9Mqk7S7cg8iDYW66nAEDNtTPQLSgSeu7Oj6HvfFo=
X-Received: by 2002:a05:6372:4587:b0:401:e4c3:7fbe with SMTP id adf61e73a8af0-4268b91b16cmr693543637.32.1797272928989;
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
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
Subject: Re: [PATCH v4 3/4] mm/damon/paddr: prevent address wrap in
 migration walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157118.125.16985240232662714689.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-4-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:47 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
