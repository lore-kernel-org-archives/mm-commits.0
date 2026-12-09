Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839239;
	b=Wz/HPLZXvOdK/ZfAX4vgbKKAgM/9V1TWM2mAei8WAbP1RMezs4IQL708xt2PRID1b0aC
	 09WuyhJpiTbynyPPGgT+ev/6R6bPh8S07VaL8p1a+8gh3O6W4JK42T9+XseWhBpUDOsWc
	 52VBHIPs1R9CSPRJuMY2W7fGquo0eWmM/yT6ilBT1pxiCm6YL5vnh4JqFFnrbv8Un5INY
	 O36F+h727PlqOGkAs/W5+LEGXJxILMwtodj1psAEvFHypCoR/m3ni54JhJXLS0vd16xmr
	 4iE1D6WVK+aAUGhEKZll1iVjz/G4yDexj/xPN3Ryv8T1b0rOIvk4JP80aRoPaZBs54A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839239;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2fKJnmuRCDWdl+nAAXr99ceyq19A2J/uwtOrLNc/DJ0=;
	b=llxbcEaU+OmdfCIavtQYAAsLn5qyK7GmAEddnufNOK/Rn6kdIg7gFgNQZjTiJYqCeMGs
	 oqDla5HgwAXMMbA8BjPHx4Sid51cipape601KvH5JjAObewWlggUWJKDWclaiUaSrwxP+
	 BNLa+V6Pen1wxUeA6HrarH4G/rKLj+50ffu6XIKvM9ZanG8c5bXorZIbXwznMt4IgG3o/
	 y2pfdsk/g730yL2Ctflttb6Q+DQb6rpsU6DX6LcUh8vaDxzxWRPenqzU2dbb+Xz3YYs1n
	 4Y3EI2fKRuWp+n998cbzw6o4EhtkNRVjuZsyHMsZTcrnBorpl/HyHeO4WLZQUzNDChw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1RBvbOI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED16606A31A
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 18:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1RBvbOI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3AB91F0092B;
	Wed,  9 Dec 2026 18:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839239;
	bh=2fKJnmuRCDWdl+nAAXr99ceyq19A2J/uwtOrLNc/DJ0=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=C1RBvbOIf0RS7UwH+Zo838ASYqukD2wUMyxD8GyL9bCgbzCyPhitCo82D651tvee0
	 Yh8nN7mBa626kTLc22AVWUQaTx6mmph7RGqA94UTxBwXMwL0EsU1UHxPYH4duwpioG
	 soqoUB2oz7KQyoVitCbG4DwTjaSPOmIuYtlJ6cl53bRSJ5432njYNc1w7VZcFJjjV+
	 ys3OM3T2lo3mKfyQUUn9XMnQTw5HnoJxdRW3mnCZIt5GFmv59Sn9Ks50Ju3cNL+CJL
	 yMNYSNTZJ6qdVWDEmW+z+ejL2oGaYVGSkaZ4UDy9ZxLKk4MfAy7NeCRc4C9jgGMQsj
	 qMWKgJ6f8tGXA==
Message-ID: <28150b2e-f6fa-42aa-9a83-093f5138eb40@kernel.org>
Date: Wed, 9 Dec 2026 19:00:31 +0100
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
To: Andrew Morton <akpm@linux-foundation.org>, mm-commits@vger.kernel.org,
 vbabka@kernel.org, surenb@google.com, shakeel.butt@linux.dev,
 rppt@kernel.org, pjw@kernel.org, pfalcato@suse.de, peterx@redhat.com,
 palmer@dabbelt.com, ndesaulniers@google.com, nathan@kernel.org,
 morbo@google.com, mhocko@suse.com, liam@infradead.org,
 justinstitt@google.com, jannh@google.com, aou@eecs.berkeley.edu,
 andrii.nakryiko@gmail.com, alex@ghiti.fr, ljs@kernel.org
References: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
 <20261208072956.6ABDA1F00936@smtp.kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208072956.6ABDA1F00936@smtp.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/8/26 08:29, Andrew Morton wrote:
> The patch titled
>      Subject: mm/vma: ensure constant-folding of VMA flag operations
> has been added to the -mm mm-new branch.  Its filename is
>      mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
> 
> This patch will shortly appear at
>      https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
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

Hi Andrew,

this one also creates a conflict with core.git/for-next due to

ommit 76a468464a28773c99d67215ac573fadcfb6367d
Author: Tal Zussman <tz2294@columbia.edu>
Date:   Tue Nov 17 23:28:48 2026 -0500

    mm/migrate_device: do not migrate a uffd-protected zero page

    Device migration replaces a PTE that maps the zero page with a new PTE
    that is built only from the VMA flags, so its userfaultfd WP or RWP
    protection is lost. The same applies to the huge zero PMD. Writes and
    accesses to the page are then no longer reported to userfaultfd.

    To fix it, do not migrate a uffd-protected zero page. Skip it during
    collection, and check again under the page table lock before inserting,
    as another thread can protect the page after it was collected.

    The alternative would be to carry the uffd state over to the new entry,
    but a uffd-protected zero page in a range that a driver migrates should
    be rare.

    While at it, read the PMD once with pmdp_get() in
    migrate_vma_collect_huge_pmd().

    Fixes: 292924b26024 ("userfaultfd: wp: apply _PAGE_UFFD_WP bit")
    Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
    Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
    Cc: Lyude Paul <lyude@redhat.com>
    Cc: Danilo Krummrich <dakr@kernel.org>
    Cc: Felix Kuehling <Felix.Kuehling@amd.com>
    Cc: Jason Gunthorpe <jgg@ziepe.ca>
    Cc: Leon Romanovsky <leon@kernel.org>
    Cc: dri-devel@lists.freedesktop.org
    Cc: intel-xe@lists.freedesktop.org
    Cc: nouveau@lists.freedesktop.org
    Cc: amd-gfx@lists.freedesktop.org
    Reviewed-by: Alistair Popple <apopple@nvidia.com>
    Signed-off-by: Tal Zussman <tz2294@columbia.edu>
    Acked-by: David Hildenbrand (Arm) <david@kernel.org>
    Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
    Link: https://patch.msgid.link/20261117-uffd-state-fixes-v3-8-b617009d1a4a@columbia.edu
    Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>


Do you want to hold that off to the second week or do you want an official merge-conflict email?

-- 
Cheers,

David
