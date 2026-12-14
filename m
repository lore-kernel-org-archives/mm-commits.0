Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272901;
	b=raO8FhRImPiqcNpCHYTWPtB9zpdzYyahnNIun1uz15FSAiIPYSBdTaCYAdkBllmFkSTf
	 WRhIxOajSqLVlc0xoCsSE37pge0nbonoESMa1zwIuepq/NomaKFTdo9l8IPPGhzgRCPXj
	 oWmpxBdwWvJo1DlNaNKAse58rUZL+xc7MXy8qKcTJeMEqjW4+q8NVzQ5QDUWGNMqp7LKf
	 woLpYNz+yFOo0XAElqngYg7k2kQISr3S/PGpD72LdalUZMi2e+dc8W1ssbuVOkgCl6wdv
	 Atzm2pNGlHk0q1P82YkrRQnyCgRGM8ZcRdvCkNBRn5b/LlHDQCxRJxY/NZjofHfFlvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
	b=Vtv5YI5Pgod9WDPjoemtbWhE8aKXeOvo5uor5PMOhIyivJ6uwHP3gXIAfF0pRKJy7fBJ
	 IrZ4C6lglQSdshhDCbSAS64AZ+CeXLxIVUw9l2UlwpzC6pxPWHxU3bja0JsUeLMLN3PL7
	 RiyJxqrNkPkE6J7zGorto3DfKME6UcwKL5W3DQ706rW2hoYwj1uyvJ8o4QxmiaybTHpuP
	 R+2HwxOeEW0CE9CWZT+kKY+Tan3/P1G1lRp7solMGqJk7uP6juRFBXoerjHMPJiPaIOLb
	 0mHN3gLO8UPWt1a7zP+nZby9bbv/4w2ARO1oR94Cmo+B9x19i2iqtjbqkAVuPVM55kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/CSHk5p";
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410B2606A324
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 18:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 410B2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/CSHk5p
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1ded15ffaso266384a12.0
        for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 10:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272901; x=1797877701; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=C/CSHk5pEsXAlDtWCMPvElNhsBlImAHUje44dyykaoROvsRlQfVfp0ppFhm2AlaWIf
         wzC4WKYfRRMRTJn9XiuhLWiJ9JmNhdRmjY7GSnkBaKMJIjOckSKEDOIQNAjWzYXh5/9n
         j3rBZCzFRxK4Fi86dE5eITw8bnsffE7RDP7Vbea4slrPbrMABWYB9GkNQhL6pUanhad2
         AUcuRzZ7FqRM00De+URBFVXUjOoz2nYAuAZZrDqyfEP81DjHEtGT0cP6czGOdkxdFft5
         BZ1SAYIUcjDU7lQOzUOlJKEgjPzEfiAfsLpw6Ygg3SgT7c4RjTeKa9R1A4tyFz/e3DCk
         S6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272901; x=1797877701;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=JTciRHf8hit0l9WFFhqHv5L5spVYHvYjrLXWtcb1ywZmQTYw6Nayxu7RKNNys5YY8P
         CjfdEn6tyjVo5CuNn8RVyHJ5V+TrcDWKP5IlSK84n5BDppOAZHVpl6SEPcf/+FUSCWwv
         hq8GYof/Dogr3WNQVh9Ty5H1aYR6NujkMb22LaR+BHKvxI0QtlZYaleXo5ITKGSBLTSM
         6I/hyvKPcsgsJI2X0TpQcFsm90wOSe3bzXONGefsnvr80YVi95+ZoL5tRsLeCPNqLxCR
         C7oz2wB8TzBglqwfjyhWNWfcYrWr8TSqI+NmESAVdlg3L3WbtCnKKkwl/wLK6Bj1z8ss
         Gx3A==
X-Forwarded-Encrypted: i=1; AL+hErFHqbNhIR6MxHVquOIq6kHeRkU+6Y+lgSOg3xhjakvJ6xDMFM7Kq/DNOjjRBq9rcq+wGrx+s6zksyyB@vger.kernel.org
X-Gm-Message-State: APuU4Z85gEAdv85GKc0YqoOz0NT6zInT16gmCWr/mpzC2zmPoKZIZIIH
	+thu+VC9Y3CL3xQzPc2s2iwWYZWjwb84bUHmdr+srncVbkMyPBGgBvcPUqoW8TrbqXVPxhvdzro
	=
X-Gm-Gg: AZFdTZeEDKFva1ehr4azayO5S3a18foxzy7McuZCMbe2iF5LCXPEM8ueT4jGZRtS9vc
	W2eHbHmFRHBhOoDSFrqeQ4/qZ/jn1scMoeztzbBH3BS5BfCfoRlLDeAnsbSHHwW+iRhylEkkxd4
	NYtzQKm+ItnWec+TP7bBYufuIMRfaM0JtoshjY6BZ0UOmRlUGmlHVGiQHgvDN0JO9tZ5jwutcM/
	23qQdxGfvS5foUUQXSyW0Wsj/9lVCUazDPDZCnvGt2gCM5nGbNXWzB9ixcgHYA9KQTqt2Gq/m78
	IxhPuEd5z+mMt+GtQX6h7KM+UPDY3gchJpv2WzMs7dcrmPQJpYh+MeC3u/xB1uPPlsYMyPgG0Oj
	SB9CSpgfTcJ990blUznLzt2HkPO9TQouGfMbSUYfgydnk9U4zXOmB7zAsQXZuRRaWhQXAxv9Xba
	4yx7Q8Qze40rHE44LoX7k5E+ryNyaUHnnPdJOIBoLDh/PQ3Oq/D500QovCIsGtyr+a7618JyJQK
	Me+M1C+1E8OWh1fOnPAYcqqxGsRQk3KLLFaCiOxomC2jfq7NHMAtV5FWaIwLvQewTl2UuZsJjtH
	HaNq2spmlqIiSxnv7hetWLR9PmT5il3cCKGjIIvwDHMyYV2FR0XSkVXyJaI9zRBkr77F8tZ4hS9
	oMtYJa4CLaBKPkS/ab8NslQto3o3pBtCbjUdbG0QZdJ5KWpBJH4PYmwudWi4mgw==
X-Received: by 2002:a05:6a20:c915:b0:3e0:c955:cd5a with SMTP id adf61e73a8af0-4234241134cmr6598342637.68.1797272900495;
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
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
Subject: Re: [PATCH v4 1/4] mm/damon/paddr: prevent address wrap in pageout
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157047.117.7813381870772802393.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-2-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:45 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
