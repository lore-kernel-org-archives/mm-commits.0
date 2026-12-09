Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806056;
	b=4v1ddchbIyeUvCqUQelLEE/JjzKsdvusbh2NGiu7MDVysGnG97WMsFMl/DOpwIU6nvGh
	 NiSTrfILNJNn3/QamatUtI1gBvCnq9D890jbbWqas52En3cPrQBGpAghxv46/+cPrzfAp
	 sj3iZ9BP6HcLtU3y5fN9g8qAS7AFSn2yxBSr1Lju3n6mCt8uvjkwCTspbXt3/OJyEMipo
	 fyUpfbeddJ+78DttayMdlqaENVJRUuyV198hSjYW+C1rvL1cjsXHFZFcsTMEp3MNK/UAI
	 tkrff1HrZXpe09O10UdB4bNI+uYpFcfPEfA3InftSHQ2XaJYHXn2icIXZvtdO6suFzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lfN3QIUHUzomxN4iVdXxYOeR0Z4iRHXC2WzYJwuqbNg=;
	b=zVTE6aOeyOAFvsbfXv8LRGj7XXVAEN4F5DaF0yjVln/XzVaFuBV0R9+DCf8+Q7tIFYbY
	 NdZJQ5Ib2qvolhk5KsEe4h77RLMivpK3MVcrQomqKrNspvsD5bos2gd5PMDENcBjA+owH
	 00B6z3RA5FhxLDznyUDtN1JTgODWeVxZP6EdHFUhnwdl2ysQZAVuM+gqbEDbUM2WVOvar
	 4QCUr2wUmTapFA6ARIGQueLHg+T5WnnngYTpgNNttxoMHuOjVgAZqYM5FjD/na/aeNWe2
	 9P8EXpcFo9Y05BShZJ6SAMf4OnOX/seEkcOey65VIfmO+k75+Gw3P5GiSGb2jbwWsFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTYGWnC4;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76911606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 08:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76911606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTYGWnC4
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aaaso80571366b.0
        for <mm-commits@vger.kernel.org>; Wed, 09 Dec 2026 00:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806055; x=1797410855; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lfN3QIUHUzomxN4iVdXxYOeR0Z4iRHXC2WzYJwuqbNg=;
        b=zTYGWnC4Z9Ew0uShmqYU1KXX/yUktAf0JBpUOueJK7a5qhZ7fNUEcDiRAuhl2uFC95
         NmVUC+9BXa3gxPP6+aP3okAtcc78/TD0aWoSNvaadZZAGFtd5LFrg/bi3yOak0mUrEsU
         ntNQ1A0U9zicPXkDeB4mmpWy1LizMHpZdN4943lpDH8OI5gDtqP6WV2v/iZzKLPXSRS7
         Zf0G5yR3trSwUm3Ed4J8bsE6WZ/pSDhKg0LoAa6O6MBJMbzsW0aAc/b6SJb/CIaMaC4O
         jSKnQQ57KdnK8ZVTNgqhgM+K71c3EPv+ZhmRJpHMb4R7x8p4HWLpYQKiYhqWLdLr/bOZ
         3T7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806055; x=1797410855;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lfN3QIUHUzomxN4iVdXxYOeR0Z4iRHXC2WzYJwuqbNg=;
        b=XUi0Kbnq3FdxDOqzFNJy8XffyToEr9hpbCH0hUxGtlLNgYKaaD3XvG2aLUEvjKjasg
         Mv10HZNVEWwkPdQPPf5Wx3XgbxoPqwV0NDKkM24Q4RjmvWn6WbbmIXXXwA5QzTIewpFI
         yqj+QGm9aLwblJutO/ljgX6qFAuqcIf1lMnOL97TnDtjzp9fWvYTepzXDDSUDqCEXDIF
         sjYQfGyxyof5ieH9/98cSOymdm2+qkSfYOWEs2/4QlH9lGHlefL6e2OoUs0ea8WYaw8b
         iEQUqGyqKY7Zq1/UTwnbHolna8H4Ak7ylzxaEySu/sTxc/nNMpLN2smm1cA0eL7fI5KV
         WI8w==
X-Gm-Message-State: AB4q+uH2R6KBAGHBQFGbyod87D1qAd4ujCHoKXJcrhP6EVt4IYaytdfa
	WVxWlpFkpP+F+d6gCI3qpzedZHkEcXfD/1bcfbMFCDlNmlsEsEot81Ks0c/o0vna
X-Gm-Gg: AZFdTZf/2yVI0U6IYRBcKg4Gae0/ly+VEJWMYbht/xOEy1GOTZ2VDXDmwEEXt1mTA7W
	WweriqNV3u18+sy2WjRum159cVLPwndMKo6Pawv9K7jJPwvAJg/YeybJCifcOw26vNeA/tbJdN5
	7roVWXrJWT9d6O8lCbX4/EzINO+/3JwVcP+hxccekizG9bNpKRrFjY8jy1WpFjwo7GiIR66QBKu
	fXNSvID/OvVL7QfE/ntoTzQRW8ipi0d0gfTA2ewLYVMRHWQhAXS96LZTDJZ9dWZiLZ/bY3dGB3t
	26qzOzKk+UqkmlcNiBnzy/5jngNfWsQewFjI7P0fP2A9roRdj+HyMkDhJoHp8u+ATcqEG5g7Hyh
	ypqyLhUnuMYgjwpDBu99HVSBTgY5TU2xi5h3Jb51/R7PFsuxQTaKi06qt91r7ccOlX7F9ki8PFj
	dCGEuCQqEnm+wsdKRhxfWWyWdkH+x3qC0zmVMdjaeRneDl2mq1sOcAcyAku/RzEx+QMlQU8DLh7
	W6xPq9excbtLFT8yMwGjUQy/xW81rXopILkAHAPEOXe72HPAc/RSbcDyWqtW108R/31
X-Received: by 2002:a17:907:3d44:b0:c55:27be:5f34 with SMTP id a640c23a62f3a-c559627b7d6mr149458166b.47.1796806054701;
        Wed, 09 Dec 2026 00:47:34 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a61esm59204166b.86.2026.12.09.00.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:47:34 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 09:47:32 +0100
To: Andrew Morton <akpm@linux-foundation.org>
Cc: mm-commits@vger.kernel.org, urezki@gmail.com, azpijr@gmail.com,
	liuye@kylinos.cn
Subject: Re: +
 mm-vmalloc-drop-vm_dma_coherent-from-remap_vmalloc_range_partial.patch added
 to mm-unstable branch
Message-ID: <axkVpO6j0ARQc5U4@milan>
References: <20261029-vmalloc_remap-v2-1-c4705cbf26c2@linux.dev>
 <20261121212044.A1E331F000C4@smtp.kernel.org>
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
In-Reply-To: <20261121212044.A1E331F000C4@smtp.kernel.org>

On Sat, Nov 21, 2026 at 01:20:44PM -0800, Andrew Morton wrote:
> 
> The patch titled
>      Subject: mm/vmalloc: drop VM_DMA_COHERENT from remap_vmalloc_range_partial
> has been added to the -mm mm-unstable branch.  Its filename is
>      mm-vmalloc-drop-vm_dma_coherent-from-remap_vmalloc_range_partial.patch
> 
> This patch will shortly appear at
>      https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vmalloc-drop-vm_dma_coherent-from-remap_vmalloc_range_partial.patch
> 
> This patch will later appear in the mm-unstable branch at
>     git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
> 
> Before you just go and hit "reply", please:
>    a) Consider who else should be cc'ed
>    b) Prefer to cc a suitable mailing list as well
>    c) Ideally: find the original patch on the mailing list and do a
>       reply-to-all to that, adding suitable additional cc's
> 
> *** Remember to use Documentation/process/submit-checklist.rst when testing your code ***
> 
> The -mm tree is included into linux-next via various
> branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
> and is updated there most days
> 
> ------------------------------------------------------
> From: Ye Liu <liuye@kylinos.cn>
> Subject: mm/vmalloc: drop VM_DMA_COHERENT from remap_vmalloc_range_partial
> Date: Thu, 29 Oct 2026 17:19:07 +0800
> 
> Patch series "mm/vmalloc: harden remap_vmalloc_range_partial against NULL
> pages", v2.
> 
> remap_vmalloc_range_partial() passes vmalloc_to_page()'s result to
> vm_insert_page() unchecked, oopsing via page_folio() if the page is
> NULL. The NULL case never happens today because VM_USERMAP areas keep
> every page mapped, but that assumption is nowhere checked.
> 
> Patch 1 drops VM_DMA_COHERENT from the allow-list -- a dead entry (no
> caller maps a DMA-coherent area through this path).
> 
> Patch 2 fails the mapping with -EINVAL instead of oopsing if
> vmalloc_to_page() ever returns NULL, with a WARN to mark the broken
> invariant.
> 
> Patch 1 is a behavior change (no in-tree caller affected)
> Patch 2 only changes a failure path that cannot be reached today.
> The two are independent.
> 
> 
> This patch (of 2):
> 
> No caller maps a VM_DMA_COHERENT area through this path: such areas
> come from dma_alloc_coherent() internals and are freed via vunmap(),
> never through remap_vmalloc_range[_partial](); all 13 callers pass
> vmalloc_user()/vmalloc()-backed addresses.
> 
> The flag was added in commit fe9041c245196 ("vmalloc: lift the arm
> flag for coherent mappings to common code") as a mechanical
> translation of ARM's VM_ARM_DMA_CONSISTENT.
> 
> Drop it so DMA-coherent areas can never enter the path.
> 
Looks good to me!

--
Uladzislau Rezki
