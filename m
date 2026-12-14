Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272887;
	b=v+UNVuv6H81vJXWQta/Gg+Xewu6QH+fQcX8FZGqmZ3uO2Dlo8N46BXolkc7hhbVBDZ70
	 Kz7CIYFYk7fJpKEW5L4xe0zTNyvvFYnfXF08qsOwWuuns0Xgave1YGMxyUfOYzHNHaoLx
	 S8DkL++vs23HX4vBz5fKEH0iMseSdOti/y9E9GhesOc7N/YpFOaf/i4Cf/gtGHT1KrUkI
	 umGs69MdOa97474E61vg6aGhBwHpLqFH2WfDiMWOfKlQ+FN9MsElPRsIpzlTIuoZSBXnZ
	 aKFHsc+/C/GbPGrcD6rkqvHij9gWk0zSXxJko58CxmWB/dSBlWWzZRffwiK5Ml3elfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
	b=v2beYkrUa+GoWiVNM66ra0ibCU30RSeYgNIgxR0cNt+e+qB6fHYMuTnXtB/5LVFJlhcT
	 BYqcV0RAYfcWyEOJ69qXU0qWSUTjpakSweFX3M4IOtybWHd2Fi8OxNrN/mbH0NtyOgQ/a
	 JYuzPZHaOfZO+z9UvtwPTKTSO07N56MhX1//8Ps3ifTrPIwocl1S7ENM0F1WfrMtkvr9f
	 gz/f47SN33UQDdw+rYxHzlMifQY2amwdyCet9cm1qHCCjYMAVrASdX5ojk4tQ2hzcQc5m
	 WFoVdYufEISroouatN1LTfQJWkCdAUaC/hAG9nxpE0ou6NVHqSfcRZu/iv5q02k9YSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WArST/hI";
	arc=none smtp.remote-ip=74.125.227.196
Received: from mail-pi2-f4.google.com (mail-pi2-f4.google.com [74.125.227.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE9F606A321
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 18:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE9F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WArST/hI
Received: by mail-pi2-f4.google.com with SMTP id 41be03b00d2f7-ce3344567d6so371068a12.0
        for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 10:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272886; x=1797877686; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=WArST/hIIomVjQzPo/LCFZnmPqsY8n1CaJD98bK2f3D4/FBjIg4AUNdcKJhf4S8W5J
         OZXAEEo2/DEc5Jmd9HIIfB6ZHF6fZeXY0Hi/1wdzKobkTVzauWrI1Q/pO6Q237XN9yPN
         q0QXKqTJpXhhBZd3vvPRLvA8kgH82vPnjMpOuJ8l/qvv0aC7QtEsJ32x6NWYf5BG85qa
         +jSDrNDOGxhMN60SqtQeF4QpCBN/pQS8kHus1agtydWhjhOgYYSVNOKdrpJBPZ+KcUck
         /3GdcSrJLoFb4TjISQlBNmKMaRiDL6/7K5tsCr+qNwWZqtJQmufyqhBfkjrrH98/6osc
         oOqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272886; x=1797877686;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=uzKwdn+DNEpmT7myRXRJPXNECHkRE8OHNeuRaSZyydZbh3cXMboZlnmcjeVg1WryBh
         RFdyJBiJbo/Bi4u3hrVc2rp4lH3kxgIz9Zwj22xKSwtueo24dA1o8av+8ELIypV36xLt
         vwfZiXWD8bp8ugj/Mbrw5293cJ7YhaiTZly33uUxhyZFlMr+X6xSkRmiekSQc1IMLWkj
         WU62D3VkuPS9BtmSK/CXyLqicbVDKE5621lhRqY/6C0pJeYmiVwWi2Ij8L7CeaXMKXLh
         LiBBVCs6GlnhLhVj3Sek2hMnhSLcpQ+q42qqHP3hbS+dM23u2tTmZsmI4b7H3N1l0nne
         NYFA==
X-Forwarded-Encrypted: i=1; AL+hErHkESjngkqs8RFMoxT5tzmDa2F+MJebTPlLDITiH9hy3kWA3hCzn8RQ6GwnvoxCmq35h3E5EEkv2pp7@vger.kernel.org
X-Gm-Message-State: APuU4Z/UmhaQ41/4GqbQCBJCmVpkzahtJae25Fl/kq5VhLyK2Ly6/zxS
	XfX05IhD1SYBLjj7ABabzzinBMZk5SuCixXiwNv7FSzsCA19IRNbwpVB
X-Gm-Gg: AZFdTZdGZfF8MZF/WHeD/q/gRwwnTxA8ObnOEqfAgEzfkcwPRKzTlu+lQxmDj5AScpV
	aTH0EGjzfy2JRzrw9PU9MxAl471OVfAtI5Znwaxc3stcR1Bxnw4bChF/LqVtoHLFy34fwIkE5Qj
	zOdgEM/8VOanZPCJCaSwfsm55JwYkSMeuef8hwQ62PMHrCWx0iRVjd4zcfQa/5/AEyHlm4OMvWl
	FVwXyaD55tZwIomP8CZIKOX5F9kgsNeflBqMPjeF3mPqGaSFr5nh854l4n67ffqAQt2GZwKFWEC
	PbFV/hEgYi9PCyEgcw/ScNqOh+FP4DwuCcWnEWRxVzi8bcSbT4PQgNVu8CxCBG3JCqph8ykaSiL
	5mCSHm5+tgAYBPU5wfKNktxO8007wqhtvnVnZs2mFTL8k2nVxJ4J8KbgPyW7L3R9AT8V3RJLXz4
	MLp2utDxOlrvwDa2UQs1LS15WIVAYuHrNVAUueVB4rr5sOqYTf0dVLzvkgvnqHlEzJwJIJD+boq
	t+5uSnVZPsOzqQ5AFmv6iykVdGVC6CT40QufofeGKHDSOdnyzE44Fost+7L7zmfUCtV6LDw39+u
	vdMNipOWW1rZhOf9rAoiUz1V4DmWPXUVIlQ3BZOuJ2KzAnRMYNMx6iL8VLAXWQ5sstxS/MTvn+Q
	dtcXliAR7HMb0nlRKW+ZSaUZGl4Fan/FmLUcJxXNCY84n5zY4pnnFxtyfaL8Sdg==
X-Received: by 2002:a05:6a20:e210:b0:3fa:6e4a:a31b with SMTP id adf61e73a8af0-422f456e630mr7548119637.51.1797272886431;
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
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
Subject: Re: [PATCH 2/2] mm/damon/reclaim: use age_ms filter for min_age
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157016.113.17343371785811521288.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>
In-Reply-To: <20261203153215.733163-3-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Arijit,

On Thu, 03 Dec 2026 07:32:14 -0800 SJ Park wrote:

> The filter compares the region age converted with the current
> aggregation interval, so it stays correct while the intervals change.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
