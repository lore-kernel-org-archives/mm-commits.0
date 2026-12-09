Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843632;
	b=2Kpl5QveduLQu+3BEhSgaFwh90r8+xMG3u9kUAMpcDhZjLrOd/B2jk2ipnAQYgmvvhhE
	 LM0UwqnriAllbAs/Upd4+jnQ1iWPTegsfpWs6b67uo/RRwt9k4fVRBSAbyj/CSfyG9nPd
	 X25WonKuBYx71nkaj5h4aPcjuanBDji790NXicTPt2mHGjGdV5NKuAVggFsMhJZajZl5M
	 iQHZscHegMAdX+7hoqAnI335FOfUR/XPS+fZgaSe5RThjLMqwv68bj8YDJesvrgIXTeNi
	 6O3WbXy2ZF+zTco0lFPNF4BYrsURjXo5Y1ESCq8s7zM63z5zcP7ekbKTAOFdyo3ZlDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843632;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CRZ/yQRsRFlGTeWfXhFkSvphrv36/OnZZMlX5IQu0T0=;
	b=AWuHkzRDKM+VBMDMSo79A+qgHHdrUyQff/zEKSEDTYFsypskPexxyZp11PbYGQ3DTubk
	 7A4YEsXkhzJ5xfKNCH9qeCgX0oofr02R7gdnNvCRtZ/ZqLtWFfVruXDThKcTMO59Tiu+B
	 nKR07JDDrBkDivZ8WP0Fnll7kFghtWphVeRICefW4jJQ9k1qSoHD4BJNJRuE0tzuARlTV
	 3cgUlHMD1kD25ahr/nAwBtZntN55g9x7F5GTPw2XUzwZkg6N09eVDQibivrv+n3SIK024
	 Uq7q3IzFn9eIqm48P2mkULnBKZIvyndioKolGo7eTDCeCZ1+Z2H2lxATqre66/rVdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pe9tyeGh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BBF606A31A
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 19:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pe9tyeGh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87341F0092B;
	Wed,  9 Dec 2026 19:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843631;
	bh=CRZ/yQRsRFlGTeWfXhFkSvphrv36/OnZZMlX5IQu0T0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Pe9tyeGhAhvhRKFQ/hlM815kiUqLiVcZfDLVeXH748W0xYPdSdmaVaHA8JSltNKSB
	 h6Tw0JxDLSQvsZOEWcAzwzChGJal0e2VxOc73CbAt3ieIUQwk20v1rlVUQSKogL1kx
	 CK+WmWJrk5vjRwZqSh+qKYz/Y4t5NNq05llU3X0iSPt5zaQezUNRfeHtqfbjRv8VUR
	 LGuiM7nOhCsz2UfC9ADvB/90Hphu4VWxadCNovnTWsxUOAlMPqjzANNVUJWzhO5Con
	 gWBBng4YR6LumPT6L6YRB2X2gYvywiGf8OTBE8bvwrDy+PMoUUKzQ++p9782zHCpGc
	 aFcFNnFx5XS7g==
Message-ID: <ab15f745-d522-4481-bc88-f3850ff8c253@kernel.org>
Date: Wed, 9 Dec 2026 20:13:46 +0100
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: + mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
 added to mm-new branch
Content-Language: en-US
To: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: mm-commits@vger.kernel.org, surenb@google.com, shakeel.butt@linux.dev,
 rppt@kernel.org, pjw@kernel.org, pfalcato@suse.de, peterx@redhat.com,
 palmer@dabbelt.com, ndesaulniers@google.com, nathan@kernel.org,
 morbo@google.com, mhocko@suse.com, liam@infradead.org,
 justinstitt@google.com, jannh@google.com, aou@eecs.berkeley.edu,
 andrii.nakryiko@gmail.com, alex@ghiti.fr, ljs@kernel.org
References: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
 <20261208072956.6ABDA1F00936@smtp.kernel.org>
 <28150b2e-f6fa-42aa-9a83-093f5138eb40@kernel.org>
 <20261209100654.e4a47f321330b7669132cc2c@linux-foundation.org>
 <10073b06-cc89-4e07-aec4-7b8073f31aaa@kernel.org>
 <20261209110919.cd9509a2f82b6ec6dbf478bf@linux-foundation.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261209110919.cd9509a2f82b6ec6dbf478bf@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 20:09, Andrew Morton wrote:
> On Wed, 9 Dec 2026 19:37:40 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
>> 
>> I also hit a small contextual conflict I didn't report yet:
>> 
>> ...
>> 
>> Due to 
>> 
>> Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>> Date:   Fri Nov 13 21:45:19 2026 +0000
>> 
>>     mm/mmap: free gathered pages before MMF_OOM_SKIP
> 
> np, that's in the week 2 pile also.
> 
> It's officially Against Linus Rules to do what I'm going to do here -
> fix up conflicts at the last minute.

Through a rebase on mid-merge-window master, or through a backmerge? The
latter sounds much worse, but IIRC he also yells when he notices the former.

>  He wants to see the inter-tree
> conflicts and fix them himself.  I used to do this *all the time* for
> many years but one time I messed it up and got shouted at.
> 
> But this is short-term intra-MM sausage making and we shouldn't expose
> him to it, IMO.
> 
> Also, it'll be fine.
> 
>> I'll send out an email before the merge window opens where I summarize all conflict
>> resolutions I applied so we know we're good.
> 
> OK.  I'd be interested in seeing such a summary now if it's quick to do.

