Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862721;
	b=0ChGi4ByfCkWfsBaUgk7JTP08VS8+tA8cNstCmyiw6q//4BW4ZLkZSv1csUeCV0T4Q75
	 wVd5Rum1fQzP+PxyXDf9J+fRuibOsmPuTc7Rh+GUD9AFoRf0Jf1e6zOTerV94571G7KOi
	 V+CYj2v3jyCznY722uDRIVnNhvIzzFXhTdQ9ZQDFU6QsClhgooRD+oRcvizjs6caBttMG
	 jQlWE8WYQOJKgrIDWGfQT9m5ogcX+G153jA/ac3RuQPsHDYYF2Ebjl7tJJzUHVH+Il9vH
	 V9hZcEHA1/DfTqTlwkiU2ahq7knI1vMe/fLy+51zDyq8gc3GmlaCV06tC5gsuoIwETA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=JzqpLaJkI23rSIJqEjB/0NXTcDW+gfLiHKiQBFLjE04=;
	b=DiNGe8vGxpf5AuqE3loYDKD0h+GwyD2xc2am5l49+q+MSaJ9va1FjaZYew6dPEPJEOzP
	 HKBRfJ5+CkupnVDut6lY5g820SgBTqCoGKZpR2w0tsdbYzWKijB3R/T77XqZ/SDLHThT4
	 KDJonZKsQXvOdm/RK8xZQ5cTgjdLuwy/iwp+OnMHyyjkZ2uXsPaAbC33T0zcvOMdDqqMR
	 RdenK8DqgKMWHAVf7OKWklYYmbLIC2NWaOR+Y9hvSgROAJCO3ISnCG+OxvS53riphZzYd
	 CPydS7/ZJHpL06Bph903Td/cYU0RlEhLq9IYLYgX6vFdm6ujclX4P34yNgHJQHiILEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C6SrOIZk;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DDA606A31A
	for <mm-commits@vger.kernel.org>; Mon, 21 Dec 2026 14:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C6SrOIZk
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3248667f8f.0
        for <mm-commits@vger.kernel.org>; Mon, 21 Dec 2026 06:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797862720; x=1798467520; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JzqpLaJkI23rSIJqEjB/0NXTcDW+gfLiHKiQBFLjE04=;
        b=C6SrOIZkNXM301y9aVTArmC2YYpvPdtgCz7BgigPHbeN2oDF5QG+57veXXy2teUnH4
         Akj9TPpP8Fh19pj1/+I4ZvuJgbY2/kYBAGY46420WAOryD72djgOENf2hf6ResaUpm+k
         sYygvbSgvgu8/xylHug31uAhaCmB0PA0PziE8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862720; x=1798467520;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzqpLaJkI23rSIJqEjB/0NXTcDW+gfLiHKiQBFLjE04=;
        b=om53vyTPAvz4vx3P4guyPnaNDWexqKMogQyhEROLfiJZGdSAk5t8RJOvl7qFrfnRgu
         LCF1wYyEaWdVILKBEAUE48J+8gg1rzW8dGeFXI1x1D3+87e3jf9PQ0eFiVkyRLq+6ZHL
         ZC7fTmso9nUtn+xYIxWtyBToAACIy8nRvglatRy809n8wRmXitfaQWFnEwDDJ9Fe5KAc
         biE5bnZfe5Mywcczh/c/jkq+cy0/lO4kBoOq1uMTdz1y+qpPrYK/P45tOOJvnpRQMrpZ
         X4jDvOQb/WhMoXbPDZz2Uzg5o5uj0e7vFeB5QEQtwmN95iLWNMuE4k8byeLaOVIwg7Jv
         j35w==
X-Forwarded-Encrypted: i=1; AL+hErFqtSyK+LyZnhITzwCwkKjT8VpfeVwJ1jVaH0Xlgjq6Qq/B/5GnC2rPNs3xn0I6WX2IsL5JIPD8IlJ/@vger.kernel.org
X-Gm-Message-State: AB4q+uG/WYkC8eklA6Dg9FkSw+ynzJ0JIzZQZCJyw3hnpvJCSL/UjykW
	pCTsuBncsrEZOk7l7hXqSwWnXShBKWn7r50ubyyQ42NF4yrD6doQ98IpIiBQ8FMmvnw=
X-Gm-Gg: AZFdTZfc5sL6P6OBB117aNXBqT5MCVuB/0C/30YLO+g60ke3A+F1KDv5PsqOslgzz5Y
	66gmR2gm+T9wVuwC0VpFYNcNgmYsLXPwUPO0RM+fHgqQGWeJ2eWmNr/VlXSdGadxWil+4H6afz9
	OfY/x9KuK1bmdDKP7mhPhMfM0kBpCemk1GQy6v+Il78BErfx+uDyDJPxnFcPi7xYjt/EH4f/Hoi
	twEsQlE2PX04TDgDl9o2vcRSr6SnNDOFAD5RNca8p3qYOXzVEZj6eLHqVUYcNLmggtLmCPrbudA
	CaXosnBCYMAF+tZzZmNm78W3ZX/Gm83lKQz7wd4HokXkrYCdA34wbqv06Dxj3iKL3OOLwWkDGOe
	BMZB/zQ1OxsdRr00r9RQogSsaJbepUjJGqozH3q3Awgq6aBGF3krUdvcXchTyvnEWA7RZnMxxkV
	PqIAUbcZhxPM6BeQmG7N5E0xsKtFCc4eEQbaGDtLeiUvhOB5mWuGa0o2pmidz2eGC+GiEkSoJtv
	JktSgR/974C71EI2z6K8LUSoRyorPVdI2t4QGz+nWvS7sKeIuWRI14D5qHrM7iw4Znado0nAmad
	UzilrO5n4VJp9kMv5y4vwHgseUadXu2HiXVC8m6ypIeqOfLQXuubKuNdHQ71jHD17cMK3AZo+PP
	w/h6DVrj8CQmT/WyVAre8r6UoZVc6tQOLYjm2lL4lTQaLvz94i/LYefOvZDUf8oUA9FdlwPhqcc
	I7/+1UacrtrtyCWDPSTNvLDJqcQgkkZJIciH+0a020AsfqSpcUPY5jOO214fSlFHMA0cgQL7r2o
	aEgvGhY
X-Received: by 2002:a5d:5c89:0:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4eef68e269emr10336996f8f.21.1797862719237;
        Mon, 21 Dec 2026 06:18:39 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm16449743f8f.59.2026.12.21.06.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:18:38 -0800 (PST)
Date: Mon, 21 Dec 2026 14:18:35 +0000
From: Chris Down <chris@chrisdown.name>
To: kernel test robot <lkp@intel.com>
Cc: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	mm-commits@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [akpm-mm:mm-unstable 173/211] WARNING: modpost: vmlinux: section
 mismatch in reference: constrain_rate_if_locked+0x30 (section: .text) ->
 start_kernel (section: .init.text)
Message-ID: <ayk1Oy2sUyGgmZlv@chrisdown.name>
References: <20261221075710.RamxOrYX-lkp@intel.com>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221075710.RamxOrYX-lkp@intel.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

To save anyone else looking, this is the same 32-bit LoongArch randconfig
business as the reports Andrew looked at last week [0].

Andrew's workaround in e7ef501f86dc ("LoongArch: avoid ELF32 relocation
overflow in debug builds") [1] is in mm-nonmm-unstable but not in
mm-unstable, hence this.

(Also, -fno-merge-debug-strings only removes the .debug_str labels. In the
x86 assembly for a few files I spot chekced those were a fifth to a half of
the local labels needing a relocation, so I wonder if a larger config may
still go over.)

Chris

[0]: https://lore.kernel.org/r/20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org
[1]: https://lore.kernel.org/r/91ea80ca73e64519bf037c036390d4e1.1@linux-foundation.org
