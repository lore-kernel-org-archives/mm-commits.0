Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272873;
	b=SQsRBWZWXtOSvRNTZH0+hKDrbe1shwfjiJaKE6+HN6Pr76gUY3kwXgUP6604sSEZ0cPi
	 eFGdz6Q2VycfLdWUIJI9/Ut0JItLMj8okhzv35hadn9kMV5bBfxmHCfskiXM35a3wILa8
	 4XMzyV0TXS20Kk+39EmY4pgRen5fTwDogvgxNjsGBrDixXHuQbLWWZySaegaEAyuKo2VZ
	 8+9+AS5gmtKiRSkVAToSfHjZKDrxMLxyf7vHS/LAi9TMMpbo+LswNJvF3Zi/UXihtihXT
	 qvDwY6m0ynn2QDBPv+fnnE+LCT6hzeVHyTUorVsabhwdAjMfoRx55gdGxsN9nGDZhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
	b=lUGxFdZH6ghzP5IAO+bPIq2kA4m540aF/9DoD66dw97Mctb9COuBZVWILRHLhgpARdIQ
	 +ugNuscVC4xUWD4PR5IKBrMK5rbXsBcwwhVEQOu9/BHnwvifgZXrFV/TV31h58tt0LrJU
	 xCJh8f0qS2GxSxWpJ4uGMqxx+npSdbLTMKf2zRdrHVU6aMZFSMLGg9GHe7sr0JjjhbCYc
	 Y9IeCqcv8y4OX8vqi4/9EHcpgqsuW8Fr3Qm8XCFKba+oz7/ojD1/I7q0aHPDg+grEIw19
	 MybRQ6R3h5WecIiQc4Wlr9Ce/47qK8RZXyJTtbbGl8c3vrNg/hp6+A3oti0RiIpqIAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUCkY0SW;
	arc=none smtp.remote-ip=74.125.227.196
Received: from mail-pi2-f4.google.com (mail-pi2-f4.google.com [74.125.227.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545C8606A322
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 18:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUCkY0SW
Received: by mail-pi2-f4.google.com with SMTP id 41be03b00d2f7-ce3344567d6so370931a12.0
        for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 10:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272873; x=1797877673; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=WUCkY0SWrV6XtXqoZIwvlwxgCe3NaRacJqWztNontoEYqZryT+WLRASH/Fk887Orfg
         du7krwrPyhWUdv91wczH2nRAp+SHkMCCxAnEC5yBNq4uFlPquv7sgK0CTWx08jOffVlP
         XjuuyNQzYTLPhmYMHMJzT2ECPozMpGj+KFqPlN/Z7vs33W1OFjUIrG6m3LfT3VPrgzfE
         PcpmXIYNgI+7486o8cPhLO2uJnHKx/3g8hlfq1CmVdFggdFvrBfd5CwNCB+C93hOMDIc
         vU6fGjmXgQ5iu6tIHwUuZSFGC/yHZZouan/tdc8RDt75PQgl+g02Sf/oapepVyUZmZRW
         wXng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272873; x=1797877673;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=N91VxAZfwPUg1pYmKljZ42c+nbe019WD5UArD3MXQUvkLz1+INb5FFX56pvEQdVfKW
         8yCZEKiZ4B8Zmu8IINWvmkgDC3Z9Cy/BBUOL//Z/7ssoj/+VAlShbotKxTHiI2vS+TGb
         GDOOKiBVIgj9mQuUzcAJ9Tls9nTLxiyBXTUGARQY3LztAbDu9iOE43xIVwlpCC0iDfZh
         WdD3IDJefhbVEYhTMZxR0XZjO9xpkFdcwOBdickNVhvKCm7r9fD73FOOpw+7+wo46QFR
         yzsOdGpqwKtO1YtlrZIdA2yNW05uHFuj/lMJmqpnw1NGjR4uDprGyP4dhv4CuoF2s2Jz
         Qvmw==
X-Forwarded-Encrypted: i=1; AL+hErEzXiiiPA7p/KV2XUzmwMyey+cZH+UA+1uwpGh0ON7k9eVFjHEHLHb84Qen9dd0/OoSHrfYwOw3wlGb@vger.kernel.org
X-Gm-Message-State: APuU4Z9LD1ZYMIXMRJq1d5f+QWLGfDwDHDTf+/HO2oFmlFdC6ut/ocJD
	66RmygNBJ5F2oXKZ7qqL9q6xWyyyWcAKcuZ9Z4+PLMv+Ii/OzI2cs8Sx
X-Gm-Gg: AZFdTZe5ObnfbZX/8juU78MkZXvO/riJ+UAAx2nUaGpyEqpY+rBN6EZdHldKLXbXG+b
	qTTZCKPLtxkONE7slndXyVVpbp4Vcj3/n0hWqrVTcRIwM0XCDxy+XOK2oOb6u/Zze8kecJ4MxF2
	QTM7tDzgTPS/o4VOjoYtu1frwR2MkxBgLaAQxfQSU7nw3ArImhFghvetBbAiRoXXmClmYBVJaXn
	SbWkG5zu2bvGbRHeMAFqxcH2sDVBqMHsga29cJvYKkaL9iU3jRMxMglN5pCHh97HUSc+MzdjXyS
	mDdlnwxJJfxbJyIsHyrQJD73lUNW0UywldIVgU5/YfmBeFpT6N/pcNi0lW7fdPGyCF97tv3ndpF
	l/7KzoqRUa+qZCCs/Qcyxj6YXVlW7ME91e6v8AAi57SuItST3jUdRdx4APK3rl9z+fVNyzyw0G7
	XKGwJCOKDJTLCR34+iFqAlDIykYKofruT/rBXWj9qQM/a+c6K5YJ5gabPXjG1VKp2EztsxK6ZOS
	qelwbW1DJ0Ad1Lb63wBaKr2uYy2H+piByHPYJG7kc5oER6I/UCoeoPRjbYb45/tBpX04oQb/Au6
	PBl9PLMr7VcybEy7XbTw75HGh1Oh2EPxeVIAALEZ7fmzlT+xLplAGdJs4X62Bwq9Ua6y6S9TaGW
	Ce5GwvAXP0BBxSehSowuHw8eWeMZyPvbXsoeWSf0NVeugIAoUk05/ck8Urwg3PeA=
X-Received: by 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr7302091637.12.1797272872494;
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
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
Subject: Re: [PATCH 1/2] selftests/damon/sysfs_memcg_path_leak: use common
 check_dependencies()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156988.109.16599159984299142050.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261203153215.733163-2-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Enze,

On Thu, 03 Dec 2026 07:32:13 -0800 SJ Park wrote:

> Source _common.sh and call check_dependencies() to drop the duplicate.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
