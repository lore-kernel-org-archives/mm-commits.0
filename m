Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272832;
	b=OziT1DbheRB8dF7aXpaX9UqL67mLrEkfQPHVWIgL7XKJu95LixfTF0lL5dlea66Sj2lW
	 9SjwlCx2THF219qVehaI4UViKw12oG0BR8Dlax77fL094HQ7nbo4nv7ziX5IY+Ma1/Ahv
	 TZfgFbVeZVIRsz9oiMfDSTt0kgKlbf6q+ceUvkghhPvQHFu8Dy0y7A3iBzgUm1vVkW0Ag
	 nYvwyAEEnOOGghaX2fJsTjbg/k7pP8y0Lc+Us8YgSPOUaiIyEy3krtxitvXgRBuKHn+96
	 tSmUatZMpHjaIdmCgAG/KP4ez9UlztuI4TTgWwG8lME53hmPQdV+EokZ8Sao0mn1eCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
	b=jTdoO/x1PbpvymYTSBDhakKhPyVts/I9+VU7TWk7F+xtAyugPefSLRP0gvwnYjjkm/aR
	 fOnWFR4RDNItkoild3Y95p6ZIjjqfjuPK10XtxjNMQf9ReKNKYqqeqZQ2CJJ28p89dhqj
	 87SBZAz/RyREIipw9HSW/TWyf8/T9bgHRkZl9fF1j2WqhW19TImlgzuIk167uYi241Bsp
	 zpC1PlKTvd1EDXBp4inUa/lROfCiHe6mkQwHA4cgGS54nzN6i+FEezdiYVZDmINQk6oKM
	 b2WGoGGPeI3TPInD//kWWYl5uYO2aJJSzFqIHB26X4ltt9B2qqbN7JYxAANWLYY2Fvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ut9WBBlU;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E08606A322
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 18:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E08606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ut9WBBlU
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b17ce7a2so547418a12.0
        for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 10:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272831; x=1797877631; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=Ut9WBBlUIdGBRBP8+qJqAswP8CbGbOqBa9wwu7i19RGuCHlzoWj7mHZG7B8ZMBEEtf
         2fZbVO4C9AUiOZcJFAOGYM9V/JCzguUX9KWTHi3wpCYBJu5Y/99Fyfyv3HVNzCq0+E6Z
         8QWt+moOPj72hLtvTiSJU5eIRZIa1nBnL922fOvUfudC9MEeA1OmANftSuWpcyB+EQno
         WMbwbO9IkuJoYIPoZIkCCZQ/jS8V1RsS5adQj8uoA3r4hEoyDnCrecxEGYPyRJJtSbUO
         lr4OteIj6lR2i6zjAOlUiGfZBkO/ExDu6HcM1W50dZmO+MRWeMchxlCf2Vd3ClWemCAg
         cWTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272831; x=1797877631;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=yg5TJX98iacFANJD7/SxX8XZlbMOo/RNkYzxI77hD7FpBq8vn2qheO9CNKfUfe/of0
         6kBGpskkahdusTm3N6/JkVgQnmqEWIuNPLL0uletkEwrlflPOJUWOiuFKIEiPIsPlb0T
         CnhmhePIbVCGEdKEycOZwkdeRsV/+iSKTTKVhdlBa3FGGrDiSLZQ0wTQtwKZXSJrtZKP
         Ks6yvR8jKp5djtVFOaVrSfBk9HR0VzD4A1xZt1VnIx3naFKJu4lsWlawKRuuZp8eDrAI
         CtQbLFjw7iylnHQhdKjWv6WBDGYtTqGDlxV/tCEfXDLw1JENipIjcewCTwmvK/Gle3LC
         +kVg==
X-Forwarded-Encrypted: i=1; AL+hErFrwvnSaHOQZW3x41WqxDLOGGnAUUC84qKDCQ5BzWxZTGGMSVgKkHimI15tOa6SY4S0zdeWBrjUJ5VF@vger.kernel.org
X-Gm-Message-State: APuU4Z8/7EyGcO9jBcAQ9nOw0XoExkuEbxBXodpJUR72gjCu92zVaTrd
	fSp8mtEGRNUJSaPW7tawrNr+X1Su9rbVT9OTrZtit2sqXPivvyc82wYc
X-Gm-Gg: AZFdTZfWCJMubOid5rR4EaCxf6y6G+uPMhV2vznC22DqN+0SF/vkGRYTFMv4GGkg+8/
	ywwvOR/2LetjaZ2Ea1zJ2iVCDOEBBWFSOySH/A0O30QJWqVlZLk0/Zdako+kzmUAhaDWp/3HW0c
	UwgUHDmPEJdQl69h++s6epP7zvoclndQ5UEpyXYw84Q5w6fKgkmkn06/KWFWQ/4KMHaTqkhPQv4
	fPpKIo/aZe2RT4BrPwLFWKw+hjAT6cKHyRP/3w5QAEMpJ+OTEp01+i5B0dCHdSuj2PTaQZ9BcmS
	yWnwtrHXNtTGhraEOcso71ZEqYY6R+p4ejrxIKiYRYf+W6TTCk/IGsjVubd6LzJlsMad73RrJbw
	0zaYqmeDwzUGff7upASCltwM6DZSbF3HsPY/4LARAsjUXruk4xlWiet6u1RVhHmHoKFQSGu7Zwi
	NNJeIX4pp+aJd8X/XHCC/BJl5txSvOj/H2LZYc0HipvtdS0JCV1hNlNqKVaa4AkO8nQ5qlVAyHX
	X3cZoW4VlagotEFrRj9jehfIbXTQmd85I58HHLZ6IlpIXMMdl22TI+JyXfBMjGzwT2QkCMHsKFI
	wz2p+kH9QUXKOflvDhpn0NC3zXa+q9QbAdSMliL+gV3KqnAFSqmWpHBS+WTrxiI3/+yR1wRSydK
	oPB/u6BmPA4daWHEzRDbDDZxmY/H1zjz88zB9+SHjkS0ADrcLpXvreI+q2Ok+0w==
X-Received: by 2002:a05:6a21:8216:b0:425:f153:f9f4 with SMTP id adf61e73a8af0-425f1540ae0mr2150867637.92.1797272830855;
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] mm/damon/tests/core-kunit: drop
 apply_scheme()-internal filter tests
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:21:35 +1100
Message-Id: <179727249513.36.14550889476002583128.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, 
 Donggeun Yoo <donggeunyoo.kernel@gmail.com>, 
 Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>, 
 Jason Angelov <jasonangelov@ucla.edu>, 
 Jiayuan Chen <jiayuan.chen@shopee.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, kunit-dev@googlegroups.com, 
 Kunwu Chan <kunwu.chan@gmail.com>, Lian Wang <lianux.mm@gmail.com>, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Mattathias Pinchover <mattathias.pinchover@uber.com>, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shu Anzai <shu17az@gmail.com>
In-Reply-To: <20261204234637.93274-2-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:33 -0800 SJ Park wrote:

> Those are testing core filter functionality in damos_apply_scheme(),
> only because the filters are applied in damos_apply_scheme().

Makes sense to me. Glad to add more cases :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
