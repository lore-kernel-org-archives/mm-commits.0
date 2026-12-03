Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337317;
	b=ZcbkmCPoNXWFQqtQa6dVsaIKeECSzA1hT6geGSPNf2O7QAxpwaoSdBA5lmSvG98VV1Bo
	 WALsGKlhb2QkqbhAwvQfbWE5t7MUsdXI0iz6JxLI9eHSihfxzUVn6Jmj6b624uWkdMlb9
	 cNKV/nL9gGYPsOOMsRkMLA+kHhtZSnbX68c5SNHvaedRopMeXjYLDQF8SjmzzSURit3+2
	 Q3JnK39ohZDKnIieNREh62i+wgBobV6E9wbs6799Abs4ltrbnabd4cst/F4pEYn41WGn9
	 hb/lzcXbXekZer3vuPfSHIQiJwt4tqXdyfoJ24Rkt2CaUQoxXZuUvssNAEBXSaSzfxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337317;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gGiPaPEjTIZGfw8aKGKgt9IbZLvsbuBS6YxqhYBWDXY=;
	b=NZ0LgreN8FjnQY/z3Yf+wW5dFw2Khzu2YKiRznXXr+8aOriOGIeAgN6cHkM1GSYeRjyS
	 32lB4jo9bbj+k00BUBomUNgIG75yK8T8cVEFAxuItTqstBZIZUZti8rH/0CGyl1bLh2l6
	 0l61YjZoGGNTUcq+oGGUH2aeX0lGYJpissJP03TF2c0AF1O4vzvFkhAS/HvDOLJ9aUv4M
	 PO436rGCjSCpTvd/Gwnk8qcGvVZDuwK6kImsYgh6rplt8gP/mzp0bHWscggSSngO0xfca
	 VxDsX9d2riWjrZygUfsk3yPXjhfHWLI/Nmr2vqEkXXmZqTBfJPQKdgFewRzZ4xeZizA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Q7U1hUAK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5542B606A32C
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 22:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Q7U1hUAK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CDF11F000C2;
	Thu,  3 Dec 2026 22:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796337317;
	bh=gGiPaPEjTIZGfw8aKGKgt9IbZLvsbuBS6YxqhYBWDXY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Q7U1hUAKyLbCY9Y2HkNca/NH5pgheEuck/cBCqg8lrMc0ImcsMYrLq/OcJ8K5JrW1
	 OKPqolCdk1sPFbCJiO5t8ghnrsuiBUzg6u8Y5F2oH67JAmcFlQEtTpFZPXBc+57vB0
	 trj4ztKwrJxfW7Puc+VqZ0CR/fFSdqSLK2zhkvXI=
Date: Thu, 3 Dec 2026 14:35:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Magnus Lindholm <linmag7@gmail.com>
Cc: mm-commits@vger.kernel.org, viro@zeniv.linux.org.uk, rppt@kernel.org,
 richard.henderson@linaro.org, qi.zheng@linux.dev, julian.braha@gmail.com,
 joao@joaoff.com, geert@linux-m68k.org, catalin.marinas@arm.com,
 julianbraha@gmail.com
Subject: Re: + alpha-cleanup-dead-alpha_large_vmalloc.patch added to
 mm-nonmm-unstable branch
Message-Id: <20261203143516.262e866c391e0ac111c63a19@linux-foundation.org>
In-Reply-To: <CA+=Fv5SMOxorvXB=yFPz+3wNCivS0h-AM6MAirge5L--MSooKA@mail.gmail.com>
References: <20261203165851.2505535-1-julianbraha@gmail.com>
	<20261203182343.519131F000C1@smtp.kernel.org>
	<CA+=Fv5SMOxorvXB=yFPz+3wNCivS0h-AM6MAirge5L--MSooKA@mail.gmail.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 3 Dec 2026 23:25:05 +0100 Magnus Lindholm <linmag7@gmail.com> wrote:

> >
> 
> Julian posted v2 of the Alpha ALPHA_LARGE_VMALLOC cleanup. I'm
> reviewing it as well as testing it now on my ES40.

Great.

> Were you planning to take this through the -mm tree? That route works
> for me and if so, I'll leave it out of the Alpha tree.

oops, sorry, I was assuming there was no alpha tree!

Let me drop that patch ;)
