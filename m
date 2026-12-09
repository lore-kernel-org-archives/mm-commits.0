Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841469;
	b=IL3hKCP340EypBy5Y56f+y+haHZf2Oe8hGLJ97pwvS2k/z33MazVmcHza6HXrGuv3l5x
	 xs1K8/L2R5CIMZmyjCupNhx6qvN6IB3V4VNH06N4K/tkMRmWGqwwUvNawYlFl+viMP56+
	 JnjmGSD1EUmUakY96Itr88GjYIrEo7C/istRVKughFF9zsdpX5n1+Nh2Lp4MCEloPchmE
	 F88oEqXJPwMc5tzjr5tqNsPQXTIFRocBWkfCBmtpHMaFyRjvqPSzZdmOXLo/RZeGG/TWc
	 bNnJrUrNHTj9DiZN+GRtuzIlF1bmzJ+Kq9ffnw+yD1n6Zng7fpuoZIgtOqpqInfskWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841469;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=T4LxoH6sa+7whsvQfmpJvgehimfK7+mI9p657NeSWQ0=;
	b=KS7DNUzPLKDWcerU6q+otTJoPpW1kw5mzS972MldUTl/S1l8LSbSyY+eUOyR3QGTc1f/
	 Jk3TEcWJY3M2kGJVwvFIankNdOiMmU/uTxa48cXhFtP0Hv3nxgKE/IHeXuR1IcvGLGJQi
	 FmAJjeHZjggm9dZo6i8qCY0OvLEcAxolaqlQqnbHECUPb9M1BRPqpEffYMCPnlwCDSsa7
	 +R1qD4+nF4EDKo9jwxP8jP7L3mYaOd1cJL89+7ndTzBZTdcjfCWK1Bo8ikclar9i1vuWz
	 2l2i+RCCO9IYtRp509pMhGvbblwgjOxFEBzp8EnRx8/ctKPfui7wZoI/GOcsjvcW4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsEDHvag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D29606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 18:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsEDHvag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E26E41F00A1C;
	Wed,  9 Dec 2026 18:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841468;
	bh=T4LxoH6sa+7whsvQfmpJvgehimfK7+mI9p657NeSWQ0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dsEDHvagP/lfE/ybAIMxF87YIfpi1XBgw9gAAIQv/U7wtpZ4WdSqHjRm0yq9CNtak
	 Vs9fF6zsve3E3RMHRqm0RmVzqtqltU6cTyzggCs055FlgVGSCEfJvESlwhHVhnOo3c
	 qAaEbqSP5ureG18IN9145yPe8IJVLXRSV3LT9yjilJ6hB9y/C+mfzvk32mjEmWPNNF
	 TzVYnKFReqJHKj5/Ng76PIxffLeW4+BWo6VNB8g0d1lE8UnEHr0nm7QbP1nK1lHx3j
	 9D73HpMEjSd3jxnMPgF1n3obOGrOgL6utejxImnJVJd5zuM6yHbYSENDeGDzrJcM/p
	 ZhzI7CPFpgt/A==
Message-ID: <10073b06-cc89-4e07-aec4-7b8073f31aaa@kernel.org>
Date: Wed, 9 Dec 2026 19:37:40 +0100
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
To: Andrew Morton <akpm@linux-foundation.org>
Cc: mm-commits@vger.kernel.org, vbabka@kernel.org, surenb@google.com,
 shakeel.butt@linux.dev, rppt@kernel.org, pjw@kernel.org, pfalcato@suse.de,
 peterx@redhat.com, palmer@dabbelt.com, ndesaulniers@google.com,
 nathan@kernel.org, morbo@google.com, mhocko@suse.com, liam@infradead.org,
 justinstitt@google.com, jannh@google.com, aou@eecs.berkeley.edu,
 andrii.nakryiko@gmail.com, alex@ghiti.fr, ljs@kernel.org
References: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
 <20261208072956.6ABDA1F00936@smtp.kernel.org>
 <28150b2e-f6fa-42aa-9a83-093f5138eb40@kernel.org>
 <20261209100654.e4a47f321330b7669132cc2c@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209100654.e4a47f321330b7669132cc2c@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 19:06, Andrew Morton wrote:
> On Wed, 9 Dec 2026 19:00:31 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
>>
>> this one also creates a conflict with core.git/for-next due to
>>
>> Commit 76a468464a28773c99d67215ac573fadcfb6367d
>> Author: Tal Zussman <tz2294@columbia.edu>
>> Date:   Tue Nov 17 23:28:48 2026 -0500
>>
>>     mm/migrate_device: do not migrate a uffd-protected zero page
>>
>> ...
>>
>> Do you want to hold that off to the second week or do you want an official merge-conflict email?
> 
> yup, thanks, I saw that one coming yesterday and have already bumped
> that 2-patch series into week 2.  I think that's now 5 fixups I'll need
> to do late in week 1, all pretty simple.

I also hit a small contextual conflict I didn't report yet:

    # diff --git a/include/linux/oom.h b/include/linux/oom.h
    # index ce077092c110..0963319ab74f 100644
    # --- a/include/linux/oom.h
    # +++ b/include/linux/oom.h
    # @@ -76,12 +76,6 @@ static inline bool tsk_is_oom_victim(struct task_struct * tsk)
    #       return tsk->signal->oom_mm;
    #  }
    #
    # -<<<<<<< HEAD
    # -/**
    # - * check_stable_address_space - check whether the address space of an mm is
    # - *                           still stable
    # - * @mm: the mm to check
    # -=======
    #  /*
    #   * Use this helper if tsk->mm != mm and the victim mm needs a special
    #   * handling. This is guaranteed to stay true after once set.
    # @@ -91,14 +85,10 @@ static inline bool mm_is_oom_victim(struct mm_struct *mm)
    #       return mm_flags_test(MMF_OOM_VICTIM, mm);
    #  }
    #
    # -/*
    # - * Checks whether a page fault on the given mm is still reliable.
    # - * This is no longer true if the oom reaper started to reap the
    # - * address space which is reflected by MMF_UNSTABLE flag set in
    # - * the mm. At that moment any !shared mapping would lose the content
    # - * and could cause a memory corruption (zero pages instead of the
    # - * original content).
    # ->>>>>>> akpm/mm-unstable
    # +/**
    # + * check_stable_address_space - check whether the address space of an mm is
    # + *                           still stable
    # + * @mm: the mm to check
    #   *
    #   * Checks whether a page fault on the given mm is still reliable. This is no
    #   * longer true once the OOM reaper or process_mrelease() started reaping the

Due to 

Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Date:   Fri Nov 13 21:45:19 2026 +0000

    mm/mmap: free gathered pages before MMF_OOM_SKIP

    Patch series "mm: batch of (urgentish?) fixes in oomk, cachestat,
    dev-migrate, percpu", v2.

    A bunch of fixes for oomk, cachestat, device migration and the per-CPU
    allocator.


Conflicting with a patch on core.git/for-next that adjusts the doc of the function below.


I'll send out an email before the merge window opens where I summarize all conflict
resolutions I applied so we know we're good.

-- 
Cheers,

David
