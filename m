Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843361;
	b=uu2fabDdNhe2/h7fJuw8bEGF99FMAblz5ebEkx542DppjSgS/CfmaIz2Op1hPKeFjamx
	 qjU3iVj/9TuepBl0lFvx4ozi9lLkdSIW89uQ65Vp4mcIro7JjO/sa5uTN9d6LUQbhsqM4
	 QLErWZY9PE8/i6DHVtIJyqIVQrYhyDgnv+8uF2xD5FhuXJBao1p6IK9oGheK+trSBpqFv
	 aZ/l0Hg8E0yE6fldO73VO+0zvCpAy/tICPJG3iD6Tk2dxUJBHzFtTX/IfvjnRGJ0/S/6w
	 H0kfZCrmrp7wmJ41IcjQUvzedtNVeOoPOuVoMrCguaLgfFeVfu8UR+kzW7GP1a5vDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=87JP/dOGpOFVgI4m5zxmQkqagK3Xt0R1fl4BbPB8lD8=;
	b=yHEYkI93tF2dzf3bwxjydvMNfKwqk6yOUtHz9VwhJgJL+oq2gCS+jOxE+ImhscN2zShl
	 bDRJlKHKxF5kBTh2Fr0WH9yZE8mQQYGZiTRWZ5Ni/pgp2JZfcqptgPvjA9f4kMN6ARloa
	 taazF5xv94q6zji6KM2he7NQAoHJqCD1SGWxt6QOHdzP3qx1ygphtkBRI5rxuvewXOdpz
	 ajuEy6gKxmMhcGMElMrQI8DAyFDUcG+PMckZvMRaV9TwRxBGEqDQswNWuGMiDy+ZMzIZg
	 rPDKo0NENy48zrIOMoO1QULVxp3cTaYnyKS95S5i7ECB+2udoVbvyiyixeKptBEf8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aOyHWKn7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77538606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 19:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aOyHWKn7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CB011F00936;
	Wed,  9 Dec 2026 19:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796843361;
	bh=87JP/dOGpOFVgI4m5zxmQkqagK3Xt0R1fl4BbPB8lD8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aOyHWKn7xd/65TMOLKIegg+zzbq+G72EBE2qoA05HB4I0l5WiX2Y05vVH0S/ZSsiq
	 VZgSdz+w2tQuWvFnWu28XOOYjPr8nui83nDAK8/2Yij88o/9QIkZ+wfep044oehcLk
	 4/tQ0ZPf02N0Wq/6ubRZ4CTrdUHeqsNIg8gVH/k0=
Date: Wed, 9 Dec 2026 11:09:19 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: mm-commits@vger.kernel.org, vbabka@kernel.org, surenb@google.com,
 shakeel.butt@linux.dev, rppt@kernel.org, pjw@kernel.org, pfalcato@suse.de,
 peterx@redhat.com, palmer@dabbelt.com, ndesaulniers@google.com,
 nathan@kernel.org, morbo@google.com, mhocko@suse.com, liam@infradead.org,
 justinstitt@google.com, jannh@google.com, aou@eecs.berkeley.edu,
 andrii.nakryiko@gmail.com, alex@ghiti.fr, ljs@kernel.org
Subject: Re: + mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
 added to mm-new branch
Message-Id: <20261209110919.cd9509a2f82b6ec6dbf478bf@linux-foundation.org>
In-Reply-To: <10073b06-cc89-4e07-aec4-7b8073f31aaa@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
	<20261208072956.6ABDA1F00936@smtp.kernel.org>
	<28150b2e-f6fa-42aa-9a83-093f5138eb40@kernel.org>
	<20261209100654.e4a47f321330b7669132cc2c@linux-foundation.org>
	<10073b06-cc89-4e07-aec4-7b8073f31aaa@kernel.org>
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

On Wed, 9 Dec 2026 19:37:40 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> 
> I also hit a small contextual conflict I didn't report yet:
> 
> ...
> 
> Due to 
> 
> Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Date:   Fri Nov 13 21:45:19 2026 +0000
> 
>     mm/mmap: free gathered pages before MMF_OOM_SKIP

np, that's in the week 2 pile also.

It's officially Against Linus Rules to do what I'm going to do here -
fix up conflicts at the last minute.  He wants to see the inter-tree
conflicts and fix them himself.  I used to do this *all the time* for
many years but one time I messed it up and got shouted at.

But this is short-term intra-MM sausage making and we shouldn't expose
him to it, IMO.

Also, it'll be fine.

> I'll send out an email before the merge window opens where I summarize all conflict
> resolutions I applied so we know we're good.

OK.  I'd be interested in seeing such a summary now if it's quick to do.
