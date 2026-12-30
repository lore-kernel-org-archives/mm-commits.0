Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620261;
	b=2VSTxYBhRsmAJqvZMpY+Rz3AuT2quMmV3EcLAXgoq7iDjXqeHlU/lJBnjzk22pmwEuxo
	 XzfQvOKwt8Mpsw2xPQytBn+mI46VK0BJj2uhoGyVBAuCRMZX+65FrDJxIA5c+s2Flzfkl
	 eDyYJOr1Yn6W9UR8jxnJqMS2Ze2xcFqPE8g3z8SEjg3fD4FSDkzoTatQlIOU5W6CjAIya
	 xhmOjwUIJ3f8KFQZj1pqHtl4r0FXUbTAF3LXYGtDC7QijXeSu93hkoJXGZFlLKPNMs2Un
	 45kHLznQcho+Ad7T+E7wLsChHCoTDBfaHiKNQdldjcSR5maZSksy+boqRnlgYi5JciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620261;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dZMhc1Nc7qFSKda33GiSiGHTBcidZqX+Ez6oGqvbRaE=;
	b=Ew3CueQRGHvAe/pB/SBucMKO1hhzDkLLhRYbWl28j9uxGXWfMoEIbn3i9bs6M7c4v2H6
	 YPRLn9DWW8Mfd3CR2VNzdiMu3pDaf/YgCDuvgqdKTBE/2nphkML7ieyJYNaAFZceDHeoF
	 XK71NbKPzOiIibuRcP6sY7KBajnhVFE/kp6yGB5jlwGp0y+3K4pM+cf3nuJ+mRzqnjQHP
	 aXY2b+Qg6nc+OdONTxpL7iaaqqGq0hXLpMN2Lr19qtsyQDh+z4nZmPXx96cYjGf4wvsZb
	 HJQjsLyg/gdq4dRZcVlRIVbXBgAEF+vub5y/WvQtzJpU7tghJWw/pZJ3GjlTdtSJzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dEDwwOWK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E61606A68B;
	Wed, 30 Dec 2026 08:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dEDwwOWK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE69F1F00936;
	Wed, 30 Dec 2026 08:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798620261;
	bh=dZMhc1Nc7qFSKda33GiSiGHTBcidZqX+Ez6oGqvbRaE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dEDwwOWK0DRkvzYQd4n37o5EInTJkmuWBvAthoxms1ZzIoBleLR6ZUJYGPDlQTxC9
	 78J/LCAq9gchF/7bYONMOzgU6FVFSv44hFu/TA4f6Mr0j1TieuCXaB4DkPHVMg9/5z
	 NndSAcqC0Dszo1d+R8fYPFBTCQE9lnYn4O3mUFgo=
Date: Wed, 30 Dec 2026 00:44:20 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: zhaozhou <zhaozhou@loongson.cn>
Cc: binutils@sourceware.org, xuchenghua@loongson.cn,
 liuzhensong@loongson.cn, lkp@intel.com, hca@linux.ibm.com,
 oe-kbuild-all@lists.linux.dev, david@kernel.org, linux-mm@kvack.org,
 mm-commits@vger.kernel.org, rppt@kernel.org, mengqinggang@loongson.cn,
 xry111@aosc.io
Subject: Re: [akpm-mm:mm-unstable 174/211] WARNING: modpost: vmlinux:
 section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text)
 -> hung_task_init (section: .init.text)
Message-Id: <20261230004420.d0dcc5e9030ff3a31a723f34@linux-foundation.org>
In-Reply-To: <20261230081318.33173-1-zhaozhou@loongson.cn>
References: <20261215194853.JJ9WajCp-lkp@intel.com>
	<20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
	<20261230081318.33173-1-zhaozhou@loongson.cn>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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

On Wed, 30 Dec 2026 16:13:18 +0800 zhaozhou <zhaozhou@loongson.cn> wrote:

> On Tue, 15 Dec 2026 17:54:13 -0800, Andrew Morton wrote:
> > LoongArch GAS keeps a local symbol for each referenced DWARF string.
> 
> Hi Andrew,
> 
> Thanks for the report. I posted a patch to the binutils list to reduce
> the number of local symbols that LoongArch GAS retains:
> 
>   https://sourceware.org/pipermail/binutils/2026-December/153622.html
> 
> I reworked your original patch and extended it to cover eligible
> relocations against local symbols in other non-code sections in
> addition to .debug_str.
> 
> Do you have any feedback or suggestions on this? I look forward to
> your reply.
> 

Who me, heck no ;)  I haven't worked on gas in decades and the only
thing I know about loongarch is that it seems to contain too many "o"s.

Please go ahead and do whatever you think best.
