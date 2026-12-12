Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091272;
	b=ZMUfKTUVwJVZJ9f7gn8rc7LTyg/pyprBB4AHzvv0G17oMbmanlrbhHu2KI7g3awq6gb7
	 t/lmQH4h87eESRPx2GVZFo7Kjqk2cS5Gm5vzT4bOIJIMAhMZVVEWEuYyYFrGa8+A8fS0O
	 prSDoVTvs9UTznHrTL0ilbKbgo+/aGPbUqa9yLHa5tilSTwX4+r3QAT6XnOuU9m95vMJE
	 J+2DEKEeaP40hH7BgyTWUTkvS56rc8lfbEv3iy+mcSzIwaMOHsVvKt4ff1CEFPCDcceNl
	 hf9RM+a8dmerk1l7ECP5S90L29XduZvePkSeLt0vwsLw0y06VFIxQqYB/a1S1XiR1ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
	b=zFUX/dIXUbNTpuCC7LuBcpnRSuMI2x9VfTVU61QPBJ8EzWsju2m/S96wBpzPSt3L7OLY
	 n3JY+DO/Sy4X4oELt92JdqFuGahsvVE84vOjoYINX8hqAwr19WBKNBM2Wfr/6iASq42IW
	 Dw28akT7Jg0I19CsoBkkz0isrFkMl1vb5XN9GMXlia4J1rtQJEa/ULOnGrimlSflTIhaQ
	 V+3eTYQmhh6Kxe5pQ/46AsGb9brkvXTyHsRnQFuDINIsTmwb/mcjN9GCrssDZzr6YNUbf
	 vCylfrxVS3Jx8/7iY02vFWg1lpZ5U6pwm2Li7IX1ImoQOePJmY747vLh+06InbGU7gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/sTsnpo";
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C33E606A682
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 16:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C33E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/sTsnpo
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so604982a91.0
        for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091270; x=1797696070; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=m/sTsnpouoGZWD6eZBFfEEf+UOK7DF6g/bj4woC5tmmO3w7QtFhzyJ30Q9piRj8CZn
         kkCJ94e+ldJiu8rJAlzDyg+34PLBiFQD/RZQZtuybWB2kCmi5tp3XyhrINZ0ESl1jqLg
         TjC0dRN0YYsuktsLYa9NzXXmDoYJXHM4suUXi0dg7wHB1ie/aKpvrwfg0SBBfkxyU4Vw
         HSsYeo0wyHR/tvEEEPp9NYnI4etAdojGoRLiE4680H1wKy+p92X4pSYXaexMM2RsIPsX
         YXzvlSs3vKKIqEiVAtZzV+HWG9q0haa0Y0J4NJZ5WdlotAAzzvB1XLiuVCQd3MuWHVwb
         3uKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091270; x=1797696070;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=G9zE4saaKTC7hstvZKxnF7A63OInx6xH+dyQl5vUNWuzBatkyACz8ALCRmsK6uAM+W
         HUxB2pWyEAaQNCo7mhItKz59O7giFcRDWkXybJ5BWOrrnVsuwU+zpVN0WW8g0GdVLiC+
         /6SuKCaywEz4pa6BVehApnjzYHmnkCYfVTwFOjmmqI+Ga8+N/aG39BpsdaTwwlA1qwxi
         RCVSOJE0SBssi6aNW0fsBIXFvfK6/NPz2WuI6maitOCRtHqrcTZUEwvl8sdiKR9FQElk
         xQNJ8znXlWQI38QjYb8PDDQUNQQXR18EUXWxmEgIYe3+y17ZU4HMqo8Beaq6Z0JxAnEf
         42dQ==
X-Forwarded-Encrypted: i=1; AL+hErFox3TMobJOpgQr7uSQgGjYojHc26vZ6x1yvuYaRwO+j2orzwPSt16381+ODgLzZk3SJLWFpSL+r2Ms@vger.kernel.org
X-Gm-Message-State: AB4q+uEfmZlj6N52r6pArLJ6jltKbyOIiujRy3r59tEK5qK1bvPgSqTE
	Yh2vLRhxHy8kPfjiu29u5q/JzLy6eLDUcX4hlKS7Kt72NajDbOdo9tRBGzLPM1UN6iQhtw==
X-Gm-Gg: AZFdTZfIXZO0iOANlRgwQbwD/ka9DH4StF3UgU6fcxKcs2KI8D9SGUu1ehuvzAFyGSA
	+PNmlosJ1h8zQnUX4cmEn9U8ATYolJtxrXcOMsGxhc+73HjVI/8fD0UyAKLOl0e+2jVv2FE7129
	ekzG0AGHa+VKQbTJXkPeFxwI5Oue0oE9IoYWGHa4JpImuF2cTtIpQVLbhcHM6WwE34eN8QWcSQe
	k+mM+K3TB7BWlBad9WzCGfXZNDzh1ngwkHMy9SU6gNDhUvf2ySdCxwJ20G48TZYIKHkgD1b4KbH
	rInIUikmg4xbYdKotBw4nFW9voQ6uTbLUdNebomFIMiTlmr9cTbsfsMJL9DcXH0QpPfGoanao4c
	oLablQQe4sDBATz+h0oaR+OkPH4Ef1mmhlVumB722J+LWYTokoJ1lhUABw7sI1he+7ZLd0HS0gv
	3vf/zWlAnuN1wpNc6zxxVhjZNE+eppZE0/Nn8Q2TZLa+JWH/+z7yf+GEh4MAqXPiG93s/llL0wB
	HxCbIy/VKIQzOs1Ah3q8gYTJyUzhX2QpSLT2OMUphr8m2PD29G+GyMDcyqJauQiqnyyjMfEAZXa
	XiA5fmpvXiWTao5dydH0ug0vVp8dIz9qciAmiBYkbg7jDFRhrlJJaakdiMPrzhnsSabhU7qnZ5S
	F8WNsr4xoAWgGC75y1gtzmKjUq0Ufl2gYls1KQzzjRfuRexdLTtcQJNV+en4Q4/s=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr906589a91.21.1797091270413;
        Sat, 12 Dec 2026 08:01:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm8843626a91.5.2026.12.12.08.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:09 -0800 (PST)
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
Subject: Re: [PATCH mm-hotfixes-unstable 1/2] mm/damon/core: use pfns
 covered physical addresses for eligible_mem_bp
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114873.3.11840247103806270126.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-2-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 06:26:37 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
