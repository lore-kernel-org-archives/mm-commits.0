Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322836;
	b=QKQlvdMpXBqxfKMAGdvQQRmsxrg2HMoqvvUI/RzWRfTcKcAN+qc3V2SAnWlrkJlnuFXD
	 g9ewdi+LzNdsKcFxDR9AOtxTWOSZCvNQdzXg1K3yzSwwf6Fcc92RjUS/6CZ3hd8/004Lh
	 Ve4OAqh70XjuLoVEUJdJPDk4MjUT21OfDCjPl79EgIjM/mOofe7VB5aTCyn84OprEubwX
	 MFUxWx1yCkJVfgZk0nlB1rhT9DVrH458sJcJY9WgyWDdbz3qqVdDcahO9ZBcY5E2rOdRz
	 IvXb7MNfY7Ahd2dkrPniL9S9C90vj1vNr7jRH7uI8tPxhAbuXi2eYhBaJgRvUjCKW8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ocq1HenlM/IsZsKXXp45dfYQhgFWjj3w7F4xhBPYEyE=;
	b=akMa4DHZFSuay4u4Op/KN0plRhjV0fQBEqyFml1hcsVlQk77oIwBPPjJKej5+ZLkvgTv
	 HuWi7zbTS/vCEY9GfV2KUrIaoIBzvgbZMM6O7KmKXg4QDUbf2kuo2qOdU9NX+3Y6hDrql
	 UZ6E57mH6javA1AFIT3VyOzRBpY13USaWBqeMcIaa3cHml1JenYWAa6HUiPSGvBjTbedc
	 byiKPgIWNOi4DF10THw/ICMi4EIgwCpMZKNCqsUTUjwexQDb0aUshWlo7ie7VvJURNiKk
	 7wncHepe8e764puS2eyloa7FbBDFFR27dFLMB4MvI95bvXaZAQQsOR7aWH5WT7To6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=D0SdBz7O;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B0F606A329
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 08:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B0F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=D0SdBz7O
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4e8cea62795so199504f8f.0
        for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 00:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797322833; x=1797927633; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ocq1HenlM/IsZsKXXp45dfYQhgFWjj3w7F4xhBPYEyE=;
        b=D0SdBz7OyrZT18NoVjAp/uJgHmmQISA+4JoESj/DlHTe/ywyc6eCvs0fZlvKkNAkNL
         2q4sGZPqB1ng2WmrRk/4VYuoQy1D8ZeZlJMp3UUKTNSU3fY0AaEL1Xi/YQXNR/WIGRsN
         uwYOlmDfgWLaTuQSo9xOv//PrrIa46K7yzNBjHhShG2HtVS8Fk1KQqZVWmvw1uO+u64O
         E3PeMfrtNla6HeklQ/kUHIXAM1oDq+daKwgrj2fV0rvZwG2m93tWVK10hHXlAM6u9uyE
         CbCZF8tJqf43ZXmdSnN3z8Ix2PJVdtuu7IPo6Jdz4m1IYbRoYmq+0p04dc7gSUlZXenq
         jPcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322833; x=1797927633;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ocq1HenlM/IsZsKXXp45dfYQhgFWjj3w7F4xhBPYEyE=;
        b=Zx+lK7XTBJTTI+388gwsNI5PV0/9T0Pc+CJIhSEonO2D4xu+bgbh/XYoHXGcA7FWXR
         w0XTsr9VQt8oMomv3lwN3FTKcQyOCIgs3g7ZBEkWttpnQQu+PXaFL1k+OQ19i11scGXB
         P4qz7XYYMb8A0O93T+mpuC3Jvb7ka+rPWjDYZjRemOI9p9H2U55AhTfiYkFMwsC+hI7O
         gHLtrE9Rx8xOEGqKQAJ1LDL6L3lq/UL8FpeZK2kl/7DVJZg41nSsSOjWQCe+IqEB9ge9
         GOKuqu9JLmaKD9JzwVaf/xd0vSt8AV+tjxcl123aQSlP0oB9Fmtj57yVytxzcl6WGJpC
         qBYw==
X-Gm-Message-State: AB4q+uHxGsngmTDXOSCv3kfHuua1cZr1AxSMl/oq/P8KKbi3vdYuLMiV
	/iqjOX++PzQiMUlbXcCZdtW1AaxpqtYbk4AHpnc7fAdzsZ8xV+hpw/wm4EYkdVHJ1dU=
X-Gm-Gg: AZFdTZfbpKFxt1IBBJW4MK5rZwIEZnBm2ON1LoDOUsFQkhSYJOlF6sOe82G/YyiGcmV
	tExAU7Fx6R//BXAAXyDd2hQjM4GYUA8chburbEZMudO/mwsd4YAQzmTeN06imb3OIaTlOEwsvgh
	fyrbPwiQUQeChcBowRRiJQ0J8lao2mjyByzg9RaXgXakOUyxXFXq48kq/LTHpmBWteW7C9OmV6S
	HUyCIepKKaaEZ7mkk8fmRBkyqG22Kiv5DP8NsGACBFaoW4ng39iomKbJmQmydGLZ+tJhXjWrr6J
	8femxVwJvr+puwZg7Fj3MxgroEMwBaK5tCOsUTsYQA+Dm3XYsZa2m3GFKjG7JOOOAy/y/ezEYPx
	3ySMR92wwY0byK+WUYGGVm1WhwTkmLxBl542uEgbbDe7qV3wJWbdE46FfYymvBkX2lWmgs9UzkH
	ljzSxaTzDfNXz112XqGp7eG2FW/APRMGwYwDc3TkMlFCE1687yh6t670+Ifz0kt7aKZqeWnqoYj
	hDG0o3vil/7CzpIvJgbAUNKYveAv8RX2CaWADqW4CERsxDHmdhRrZUB0f2zQhU6AAkQGrttxiDq
	F2az2P2w9J/kEajB4VwUCYkAsH+PK/Fhtk0XvIvTlLXQQDyZG89TUXzsdIDONBlLLA==
X-Received: by 2002:adf:ec08:0:b0:4e0:24a1:6428 with SMTP id ffacd0b85a97d-4e90626bdeamr2234619f8f.26.1797322833010;
        Tue, 15 Dec 2026 00:20:33 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fbabsm2033201f8f.1.2026.12.15.00.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:20:32 -0800 (PST)
Date: Tue, 15 Dec 2026 09:20:31 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: mm-commits@vger.kernel.org, rientjes@google.com, paulmck@kernel.org,
	mason@kernel.org, ljs@kernel.org, hannes@cmpxchg.org,
	david@kernel.org, bgardon@google.com
Subject: Re: +
 mm-oom-move-mmf_oom_skip-after-page-table-releasing-in-exit_mmap.patch added
 to mm-unstable branch
Message-ID: <ayD4T_FdK-AYxlvZ@tiehlicka>
References: <20261214134257.37706-1-mhocko@kernel.org>
 <20261215011633.A077C1F00936@smtp.kernel.org>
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
In-Reply-To: <20261215011633.A077C1F00936@smtp.kernel.org>

Andrew, I will route this along with the rest of the series so you can
drop it from your tree.

On Mon 14-12-26 17:16:33, Andrew Morton wrote:
> 
> The patch titled
>      Subject: mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> has been added to the -mm mm-unstable branch.  Its filename is
>      mm-oom-move-mmf_oom_skip-after-page-table-releasing-in-exit_mmap.patch
> 
> This patch will shortly appear at
>      https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-oom-move-mmf_oom_skip-after-page-table-releasing-in-exit_mmap.patch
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
> From: Michal Hocko <mhocko@suse.com>
> Subject: mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> Date: Mon, 14 Dec 2026 14:42:57 +0100
> 
> OOM victim could have consumed quite a lot of memory through page tables
> and those are currently released after we set MMF_OOM_SKIP in the
> exit_mmap path.  If the memory consumed through the address space is not
> sufficient to recover from the OOM (e.g.  most of it is shared memory
> etc.) then we could go after another oom victim even though page tables
> could have released enough memory to prevent from that.
> 
> Move MMF_OOM_SKIP in exit_mmap path after page tables freeing to capture
> as much memory as possible to be released.  We need to wait for RCU
> callbacks to see that memory freed.
> 
> In order to prevent oom reaper or process_mrelease to stumble over freed
> page tables they are checking MMF_OOM_SKIP under mmap_lock for read which
> is synchronized with MMF_OOM_SKIP set under exclusive lock after page
> tables are freed.
> 
> The move is safe from the forward progress POV too because oom_reaper will
> run concurrently in case the exit path gets stuck and also if RCU
> callbacks are not making forward progress for whatever reason and it will
> bail out by setting MMF_OOM_SKIP.  Up until exit_mmap takes the exclusive
> mmap_lock they will cooperate in releasing the address space.  We are
> going to see less memory freed by the oom reaper because it cannot tear
> down page tables directly but that should be acceptable.  Please note that
> the reaper execution is delayed so the freeing should be typically done
> the exit path.
> 
> Link: https://patch.msgid.link/20261214134257.37706-1-mhocko@kernel.org
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: David Rientjes <rientjes@google.com>
> Cc: Ben Gardon <bgardon@google.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Paul E. McKenney <paulmck@kernel.org>
> 
>  mm/mmap.c |   18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
> 
> --- a/mm/mmap.c~mm-oom-move-mmf_oom_skip-after-page-table-releasing-in-exit_mmap
> +++ a/mm/mmap.c
> @@ -1314,19 +1314,11 @@ void exit_mmap(struct mm_struct *mm)
>  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
>  	unmap_vmas(&tlb, &unmap);
>  
> -	/*
> -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> -	 * killer will only skip this mm if it's already freed all it can.
> -	 */
> +	/* Free batched pages during unmap_vmas ASAP for oom victims */
>  	if (mm_is_oom_victim(mm))
>  		tlb_flush_mmu(&tlb);
>  	mmap_read_unlock(mm);
>  
> -	/*
> -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> -	 * because the memory has been already unmapped.
> -	 */
> -	mm_flags_set(MMF_OOM_SKIP, mm);
>  	mmap_write_lock(mm);
>  	unmap.mm_wr_locked = true;
>  	mt_clear_in_rcu(&mm->mm_mt);
> @@ -1335,6 +1327,14 @@ void exit_mmap(struct mm_struct *mm)
>  	tlb_finish_mmu(&tlb);
>  
>  	/*
> +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> +	 * killer will only skip this mm if it's already freed all it can.
> +	 */
> +	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
> +		rcu_barrier();
> +	mm_flags_set(MMF_OOM_SKIP, mm);
> +
> +	/*
>  	 * Walk the list again, actually closing and freeing it, with preemption
>  	 * enabled, without holding any MM locks besides the unreachable
>  	 * mmap_write_lock.
> _
> 
> Patches currently in -mm which might be from mhocko@suse.com are
> 
> mm-oom-move-mmf_oom_skip-after-page-table-releasing-in-exit_mmap.patch

-- 
Michal Hocko
SUSE Labs
