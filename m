Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121502;
	b=Ln2tJqMuj+bPAoE0G/+HOS63hcoN9f+wdVbSn6QwDcgR2fq3FtFXIe0Ov128G/5V1LZ8
	 3gPmP2nUi/+iVt8pGkywrFWmFtUgZzMjGAl71HDyyhZD91m2gusMXkSQUi6ataKYNdJ51
	 JIHKWYqbZCXqW7FEZqXb9/O+CEmqxiJ2BKXVC7YZkdKtxeTnLAXrdK8PCZrFe7RHxFAUn
	 rwSZrgSlPBg6zzn4uAG368vCkC9KfyAahUvo2HzylXGuX5Inwy5nA49bmA7nbF6BybaJj
	 TJo8qPCMWW5N3QQYYNI+c0V99uFpDA6NPOiO3Gn0JAtqgOsz2AyyQi+w3tXIgaTgjPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121502;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bh8WWGpqtMaQoGZqE+g7BHbOAeq80x3UKt9dEjMo3vY=;
	b=06KdbA6Nz9E/a7dUhnbYpAAAsyy734FXHmWwXS4oHy5mSSKwYoKrBW20a37i6bBt6Fyn
	 /e3ze7D1M/JX+uu3K7swTv3ynnWRebBz1yXG0eCmrlC0RhTJ0zWgkL6BSLDzM6/DmJex9
	 5nOu4hC9db0rBwEIoUAb8H6Nn+vzltPiaTbAzTh8rRhJHVnuek4MGtS9E3JLArMZ12k2j
	 KzDqmgB4RpDuOnfXcHTJnMrietg1QqRhk+eNtLySEH3ts3GMaMFxIZp6ihiKigvuA3nq1
	 6cmG4yYf4v8QeXQGfM60KFj/ghSZa4zngXMzYO9uMOd5RpHlLrl6RLHKhaI4b8ENqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHrUOLu2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D66606A31A;
	Tue,  1 Dec 2026 10:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHrUOLu2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4588A1F000C1;
	Tue,  1 Dec 2026 10:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121501;
	bh=bh8WWGpqtMaQoGZqE+g7BHbOAeq80x3UKt9dEjMo3vY=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=SHrUOLu2lyKy45PYysj2cKYbx+1hrconY49vdbNYSZGIbmdJS6EmnHE95cK34ypAT
	 88R4g8gQYA4NIehdzbSpuGxK2ffZEicMHNWeWoqBT2SXFseug98txNrnROMLmcRpyM
	 fWefYerfM7jLf8SbWPP0woA3zDFP7nvFMdalpoxPRKW3dh1Vw6Nflu4Zp3wNS6Tqw6
	 7ErZpsndXXMxdhJU0OQoLX+R3Y1aFpWOB0jp3JtqeIsN2hQyOIOVuo1QchaX9ICRSt
	 xoxpWAEW/v415DQFyOyudmhyJpzHPJmUVVJYgj9MwrIcnTV7WVjhY3lNWGZ5H/OD67
	 ScNTn0W5sp7vA==
Message-ID: <711c5dd3-3e93-4003-9ecc-887c9111790b@kernel.org>
Date: Tue, 1 Dec 2026 11:38:11 +0100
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
Subject: Re: +
 mm-huge_memory-set-memcg_data-before-a-split-page-leaves-the-folio.patch
 added to mm-new branch
To: Andrew Morton <akpm@linux-foundation.org>, mm-commits@vger.kernel.org,
 ziy@nvidia.com, willy@infradead.org, vbabka@kernel.org,
 usama.arif@linux.dev, surenb@google.com, stable@vger.kernel.org,
 shakeel.butt@linux.dev, ryan.roberts@arm.com, roman.gushchin@linux.dev,
 nico.pache@linux.dev, muchun.song@linux.dev, mhocko@kernel.org,
 liam@infradead.org, lance.yang@linux.dev, kas@kernel.org,
 hannes@cmpxchg.org, escape@deepseek.com, dev.jain@arm.com,
 brendan.jackman@linux.dev, baolin.wang@linux.alibaba.com, baohua@kernel.org,
 daejun7.park@samsung.com
References: <20261104-kpagecgroup-split-v1-1-f70e947fec85@samsung.com>
 <20261201052513.4CB251F00899@smtp.kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201052513.4CB251F00899@smtp.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 06:25, Andrew Morton wrote:
> The patch titled
>      Subject: mm/huge_memory: set memcg_data before a split page leaves the folio
> has been added to the -mm mm-new branch.  Its filename is
>      mm-huge_memory-set-memcg_data-before-a-split-page-leaves-the-folio.patch
> 
> This patch will shortly appear at
>      https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-huge_memory-set-memcg_data-before-a-split-page-leaves-the-folio.patch
> 
> This patch will later appear in the mm-new branch at
>     git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
> 
> Note, mm-new is a provisional staging ground for work-in-progress
> patches, and acceptance into mm-new is a notification for others take
> notice and to finish up reviews.  Please do not hesitate to respond to
> review feedback and post updated versions to replace or incrementally
> fixup patches in mm-new.
> 
> The mm-new branch of mm.git is not included in linux-next
> 
> If a few days of testing in mm-new is successful, the patch will me moved
> into mm.git's mm-unstable branch, which is included in linux-next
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
> From: Daejun Park <daejun7.park@samsung.com>
> Subject: mm/huge_memory: set memcg_data before a split page leaves the folio
> Date: Wed, 04 Nov 2026 18:59:08 +0900
> 
> Patch series "mm: fix memcg_data reads during a THP split".
> 
> Tao Yi reported an oops in page_cgroup_ino() while reading
> /proc/kpagecgroup and traced it to the THP split in an RFC [1]. The
> RFC skips frozen folios in the reader. Patch 1 moves the memcg_data
> copy in the split instead. Patch 2 orders the same loads in
> page_owner and needs patch 1.
> 
> Charged large kmalloc pages are frozen, so the RFC would report them
> as uncharged. My review of the RFC [2] got no reply. Tested on x86_64
> with KASAN, see patch 1.
> 
> 
> This patch (of 2):
> 
> __split_folio_to_order() copies memcg_data to a new folio after
> clear_compound_head(). Until then, memcg_data of the first tail page
> holds the folio's _nr_pages. page_cgroup_ino() can see that page as a
> folio in the window and take _nr_pages for an objcg pointer. Reading
> /proc/kpagecgroup as root then oopses while folios are split to
> order 0.
> 
> Copy memcg_data before the smp_wmb(), as before commit fa23a338de93
> ("mm: separate folio_split_memcg_refs() from split_page_memcg()"). Add
> the paired smp_rmb() to page_cgroup_ino().
> 
> Link: https://lore.kernel.org/20261104-kpagecgroup-split-v1-0-f70e947fec85@samsung.com
> Link: https://patch.msgid.link/20261104-kpagecgroup-split-v1-1-f70e947fec85@samsung.com
> Link: https://lore.kernel.org/all/20260907124001.1544655-1-escape@deepseek.com/ [1]
> Link: https://lore.kernel.org/all/20261028040418epcms2p7ac0f584cdfdc6a0ea9b7f20eadeada3d@epcms2p7/ [2]
> Fixes: fa23a338de93 ("mm: separate folio_split_memcg_refs() from split_page_memcg()")
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Tao Yi <escape@deepseek.com>
> Closes: https://lore.kernel.org/all/20260907124001.1544655-1-escape@deepseek.com/
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Liam R. Howlett <liam@infradead.org>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Brendan Jackman <brendan.jackman@linux.dev>
> Cc: <stable@vger.kernel.org>
> 
>  mm/huge_memory.c |   17 +++++++++++++----
>  mm/memcontrol.c  |    9 ++++++++-
>  2 files changed, 21 insertions(+), 5 deletions(-)
> 

Ack, let's take this through your tree.

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David
