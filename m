Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839616;
	b=MD6FhZH7u7wMOGQEgpt3bIOAO3LUtKCzNOHvyvgQlAgZiBc5yzppk3UBPCKx2GOGQAkD
	 rLIakQ1waQl5NMBy2aGc+xxh7k4CHlqZXspwLgFNe9DVI2W5av1PFcOEn4vA/8oAqqYHd
	 fic2CRrpqFCW3P+nkK6rxet+18rWf2CyIpFMqqgpcbl14VVsF9brTlLsvGpTbITrmTW81
	 /qpDoCDKDr7v4mG1Mp+BJAkEfb0XmK+o84O7IjdLyr4m80icjiHcX5fUotaba2zntiJMJ
	 tz5DFTHkopCmfTaHIomOw03H6runmyDuM07lK1u28Way4/yRwuolKbRv2zAJzur6Lsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839616;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UB0Y2OxvTbBVFQOkkyLhGb6nZoyljjZBIeO3wJF4OsA=;
	b=kd2nqDtoEOU2S03CnwIN7frfapNWNWBrMJUeq9bhkzqTfWgPhj2QkiR16g5u3U9kEqRC
	 0/kA0saPjMlXjCgN7IOAbjfVRYJb+zIpXVYbEZ3cWQ7I+sfrpTLMgC72b4dRS6w2dW73X
	 O/Y0H7VamdZ6FAJH0wywe6pqY0CLR+86Fdhcml3ecluDKDEM6MrQB7JKQtZACviFsPcoI
	 bCN7ALuf2RtRokQBLXS08dqo9fqTyL1IQsSokbxuUte8+7y1R4s0DwsLcqTLkeYzHXpkh
	 Z4TZA2j5fkIpsBLeVcz5NJ92xopbJKSLcMs8R7q3Z0frR9ngm6SCQVJ5poWcfonAWxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VHwiMIq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53467606A31A
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 18:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VHwiMIq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BE581F0092B;
	Wed,  9 Dec 2026 18:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796839615;
	bh=UB0Y2OxvTbBVFQOkkyLhGb6nZoyljjZBIeO3wJF4OsA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VHwiMIq4TkKgaZ6mE03VBJPIQBZu+F8RiYiTuANr2thuRpxSjWsvq8h/nptsYvr9s
	 2OARcziCDI9sThkhVGZQ0qCq8p14UIPJNYlCkOyHk4IFcbf9sby19e/lwvfPyHwb1S
	 6x/696SNR+ca/Tg01ikqjSFFD+ggTgzSyiH6V2MU=
Date: Wed, 9 Dec 2026 10:06:54 -0800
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
Message-Id: <20261209100654.e4a47f321330b7669132cc2c@linux-foundation.org>
In-Reply-To: <28150b2e-f6fa-42aa-9a83-093f5138eb40@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
	<20261208072956.6ABDA1F00936@smtp.kernel.org>
	<28150b2e-f6fa-42aa-9a83-093f5138eb40@kernel.org>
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

On Wed, 9 Dec 2026 19:00:31 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> 
> this one also creates a conflict with core.git/for-next due to
> 
> Commit 76a468464a28773c99d67215ac573fadcfb6367d
> Author: Tal Zussman <tz2294@columbia.edu>
> Date:   Tue Nov 17 23:28:48 2026 -0500
> 
>     mm/migrate_device: do not migrate a uffd-protected zero page
> 
> ...
> 
> Do you want to hold that off to the second week or do you want an official merge-conflict email?

yup, thanks, I saw that one coming yesterday and have already bumped
that 2-patch series into week 2.  I think that's now 5 fixups I'll need
to do late in week 1, all pretty simple.

