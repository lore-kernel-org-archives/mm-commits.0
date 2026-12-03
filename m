Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336719;
	b=mdV1KDsxS9epYHAikMhp0cKFe2eg3X1Kn/YOSlh+Vcxmjq/GOYoxE3WwgwrQ591DAbVe
	 Xe4nEn6Hh1FvokIV7nynmoI+5/cQAStU3v32QMzxNzmx5DwuEfFZ+h3+0KRfYKuUF0ugj
	 l3wBiQK8Jzh7lk2zuB5venZ1e+w+GdAc3f3va9hfTeR6pCtZWoix/GDlU0zGpSb/SDmjw
	 IYcLMDWlMmZvw5GeKuju2EyZnXsGZR6T/cMKZhUpNtP3ywV9UtPcZTx1QSgIgU2ICkuTe
	 s5umW6RimNCLA69hwxVX72MUGKMLRE8/V3/0OfDjuJTDy+7xExQowbxyfznj/e6OClg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=l5S1d1YjB+CXRzE+BcWvk3MbwcYpJ0qfloA4bKucmUA=;
	b=WbR1HiTJ4JrTxQXXo9tbkPEm1SsI8i+ho2oWdmLEZDPE6PFTAIya46f1SvS19YDu7LLx
	 FN5gEi2BSu4ExRDnrsKUgzmKUKOvUxhy9ZEJnXE806tG+te21zQs3XBpHUpZrQtX0bRw/
	 O6z+SB5L9W+xDZbTSYI8nt/pREH7Xegj1Ibj1kCqVj+LTfb8MzLf7IMhMRvenBkMmL9fz
	 HA1XsBHYWzd8Qzy5yJQ5PNF1raPTSv2iXgPjYeFM3lQaW+S7siebPidcrQSF/ZLLP3Boc
	 7w9iGxNI9WWfsedutM/XTDsfzCp8nnFxFuE1ETzqYOYRmPze+ZCYSiWWtFIXQzhM2wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rumwBbhT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275C0606A322
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 22:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 275C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rumwBbhT
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525912ac21so70016466b.0
        for <mm-commits@vger.kernel.org>; Thu, 03 Dec 2026 14:25:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336717; cv=none;
        d=google.com; s=arc-20260327;
        b=gm689xisG9zo/9LmrRAUu2m1dYGrBn7In8HO6ToyJgEEUVhjCTaF4ibVvON9qXitd7
         DxH9eGOtGbSiBXRM7Kidft/Dv2THl6Dc/jyEXH3rXjMdS4Lo9l+uCLf9ejSJL1ZbceMr
         hDZZsQYF22zYDZ49+5xWkuY1ctiQKfBBDuBIvZ+LOfd8udavBy9jlVHuJKzJm9hg2aUU
         66q5C4ubxRpy7dmPHt3UN3wIJYpyGNdw5klk7TpItJY7SBe2krChyzBqMj300Q0U4lur
         nRswQIA8WXbMHuNyhJ58eq+YQEyRQ+grK50AvQ9aHXc+yAV8XnItF1WnbSJ/k2bdYvkY
         VeMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l5S1d1YjB+CXRzE+BcWvk3MbwcYpJ0qfloA4bKucmUA=;
        fh=/0PyJVgAG9R1vTLP1JYWElwUCQF9xVXshyuDgSE+SJ8=;
        b=bEAMeh2o8v9fkAwqERV5wSk+X6OvqnNoXagj77IIQCbP+TcOwsFKnqf7j8zZ/BO3L+
         Y+Gne8SzaBVNQpdlowEWQRFQAuS3yQIkoh6n+mIEAaEgZsP3mYKEMzBGxaFLABYTJHcw
         lW50/yTOkakehuqOKjcf94Pfn54k8/4vyLqD56u7p2v18QTgAuD5R3cKFZuxRHFCX3PG
         Ra77uhAHau1/sBf5NbdmbhztaNMyCf57Th97qDVAj7bJmSKZTR0XNLge3NQc60d2llrM
         LctI0CCcj4mC/FFrAQ3KZe/07nh4CwBp9tplz2H90bEVDtbZgHGFRsXgwrwKjwbzEI9s
         ZZYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336717; x=1796941517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l5S1d1YjB+CXRzE+BcWvk3MbwcYpJ0qfloA4bKucmUA=;
        b=rumwBbhT3Wsr2dqhLShqnkAuD12U6RvNzSC7rF0gK9j+G2GIS/ZYup2IBDBqWJPCqw
         oPIrdPzH3YIkobiqWEttewUr8quE183q3pwxgPIDq/rUkocdNuxnhvdw2CZntJgoDOuB
         r6mC4VzIw+N4ZBoqCMEy3kmQAlMSY0VwJcdS1MFzs7ZEWTxbrPj2WUxRLAEYaPm/BNWN
         Kw3G6DOtZYvhV3scz3cND0IvSnQ6bTL1uJV/3RGOitUscaUYbSXb5ZrUFRlL5ez6pti5
         QvdyzLbwUYyeW0b9yN+p7OMXFVdj7qFBEn4upclwZCDmEkJuTj/L5rYIWbd1M/Nl1FoP
         WhdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336717; x=1796941517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5S1d1YjB+CXRzE+BcWvk3MbwcYpJ0qfloA4bKucmUA=;
        b=fHS322pULXOPjbt8ImX2h2Mxz3pbF/f3k6xhZSfmS3oNbAqqS8IRx2FwFRLUkK7kLd
         t9/9nciLAZRHWWI552KnLaf8S3eCHskstZ1oy/QiHAAvXvFRlcfBSi6OZvY6IQBBHLsl
         llg+/wiZpcKSnOg87kBdkMRqvSGAKh78BqYyg+exJ7/BsHPr39k3W6SrXdPx7IFvpDl0
         uLu1Zkmx8TL+RU6eL53GOl4m8QK8uwLny+xlfLVv+dpVyiGJromYS5cZxA8SHCdeZsKp
         5tFTySJ779gy6zUrzX67Oz6NS/CJER4+42nmopzlsmPjXqKbWxyRFHc0q82gNZJwOEUW
         rx1g==
X-Gm-Message-State: APuU4Z+FPE60wIQVplatLQxsksJs+PxupjlF2t5EainuAoYaqOfASuZM
	V7HBf5FmK7dMjSkYSxsXS2zqeb26cxYigqbzymwY149h3vZBpuSo15tNQh8F1YOTWGVJX6t+8AA
	PIBtgaZNBEQKU3XCkdBDLrA6l2mhkSgs=
X-Gm-Gg: AZFdTZcBC5rQfoySDKyZFyDXFRj4XROJJVp8tCFf/XzQeN2DtqKhn0VL9BKOKOBazjO
	Tj+H5motOTpCxxPOFGOBsVUUYU/l8yUYWhZT/lOyyaEpyXykMJNIKq2/UnzY3xLGKlxYhX+Xthx
	Lg8OxW/DPqWnnjq/1dTjNl1fM1L18AwZnleWgqVjTYMabR1k+9jGGRBiUsoCNhyXr2REYwJv8ES
	5aJNErId0rwOKXtVthXmrULrRBs4r4PjxHVZn4jsqUYE2HyX/2wqOEEHiNOhLLsnVFkbWyRHdBc
	h8UejrOAd5yXJ6lVa+3q3hHbbmK1fEsL+X2aNEkuQfW7V4Z0/NG5tXyeGY8v6SXFgpv0aPFcizx
	LZOEv4PkpjjpZ6dvPnbWb2tJ2GL8skd5nP6pVkh9oPgOgvCzzI8mnH9xVlFcIvKwerH6TbIrmGB
	RZTeO9uJRSYowl1EYPI0qqLVk=
X-Received: by 2002:a17:907:3f1d:b0:c41:4964:90b6 with SMTP id
 a640c23a62f3a-c5262542ce8mr1204566b.36.1796336717345; Thu, 03 Dec 2026
 14:25:17 -0800 (PST)
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203165851.2505535-1-julianbraha@gmail.com> <20261203182343.519131F000C1@smtp.kernel.org>
In-Reply-To: <20261203182343.519131F000C1@smtp.kernel.org>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 3 Dec 2026 23:25:05 +0100
X-Gm-Features: Aa3M54q3iDFeWavyYLAXxVY2DZv5WiCiowkxTrdGbFDcmcYncgXjlxwuu_ySHKk
Message-ID: <CA+=Fv5SMOxorvXB=yFPz+3wNCivS0h-AM6MAirge5L--MSooKA@mail.gmail.com>
Subject: Re: + alpha-cleanup-dead-alpha_large_vmalloc.patch added to
 mm-nonmm-unstable branch
To: Andrew Morton <akpm@linux-foundation.org>
Cc: mm-commits@vger.kernel.org, viro@zeniv.linux.org.uk, rppt@kernel.org, 
	richard.henderson@linaro.org, qi.zheng@linux.dev, julian.braha@gmail.com, 
	joao@joaoff.com, geert@linux-m68k.org, catalin.marinas@arm.com, 
	julianbraha@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

On Thu, Dec 3, 2026 at 7:23=E2=80=AFPM Andrew Morton <akpm@linux-foundation=
.org> wrote:
>
>
> The patch titled
>      Subject: alpha: cleanup dead ALPHA_LARGE_VMALLOC
> has been added to the -mm mm-nonmm-unstable branch.  Its filename is
>      alpha-cleanup-dead-alpha_large_vmalloc.patch
>
> This patch will shortly appear at
>      https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree=
/patches/alpha-cleanup-dead-alpha_large_vmalloc.patch
>
> This patch will later appear in the mm-nonmm-unstable branch at
>     git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
>
> Before you just go and hit "reply", please:
>    a) Consider who else should be cc'ed
>    b) Prefer to cc a suitable mailing list as well
>    c) Ideally: find the original patch on the mailing list and do a
>       reply-to-all to that, adding suitable additional cc's
>
> *** Remember to use Documentation/process/submit-checklist.rst when testi=
ng your code ***
>
> The -mm tree is included into linux-next via various
> branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
> and is updated there most days
>

Julian posted v2 of the Alpha ALPHA_LARGE_VMALLOC cleanup. I'm
reviewing it as well as testing it now on my ES40.

Were you planning to take this through the -mm tree? That route works
for me and if so, I'll leave it out of the Alpha tree.

Thanks,
Magnus


> ------------------------------------------------------
> From: Julian Braha <julianbraha@gmail.com>
> Subject: alpha: cleanup dead ALPHA_LARGE_VMALLOC
> Date: Thu,  3 Dec 2026 16:58:51 +0000
>
> Currently, the ALPHA_LARGE_VMALLOC config option can never be enabled,
> meaning that all references to it are dead code.
>
> As Al explained [1], the code for a larger vmalloc area set up only the
> first PGD slot at boot.  It added PGD entries on demand and relied on the
> page fault handler to copy a missing entry into the faulting address
> space.  That synchronization was racy.
>
> The 8 GiB vmalloc area fits in one PGD slot.  callback_init() sets up tha=
t
> entry at boot, and pgd_alloc() copies it into each new address space.
> Later vmalloc updates use the lower-level page tables that all address
> spaces share.
>
> Let's remove this dead option and its associated code.
>
> This dead code was found by kconfirm, a static analysis tool for Kconfig.
>
> Link: https://patch.msgid.link/20261203165851.2505535-1-julianbraha@gmail=
.com
> Link: https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/ [1]
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Julian Braha <julian.braha@gmail.com>
> Cc: Richard Henderson <richard.henderson@linaro.org>
> Cc: Magnus Lindholm <linmag7@gmail.com>
> Cc: Qi Zheng <qi.zheng@linux.dev>
> Cc: Al Viro <viro@zeniv.linux.org.uk>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: <joao@joaoff.com>
>
>  arch/alpha/Kconfig               |   15 ---------------
>  arch/alpha/include/asm/pgtable.h |    4 ----
>  arch/alpha/mm/fault.c            |   24 ------------------------
>  arch/alpha/mm/init.c             |   10 ++--------
>  4 files changed, 2 insertions(+), 51 deletions(-)
>
> --- a/arch/alpha/include/asm/pgtable.h~alpha-cleanup-dead-alpha_large_vma=
lloc
> +++ a/arch/alpha/include/asm/pgtable.h
> @@ -50,11 +50,7 @@ struct vm_area_struct;
>  /* Number of pointers that fit on a page:  this will go away. */
>  #define PTRS_PER_PAGE  (1UL << (PAGE_SHIFT-3))
>
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> -#define VMALLOC_START          0xfffffe0000000000
> -#else
>  #define VMALLOC_START          (-2*PGDIR_SIZE)
> -#endif
>  #define VMALLOC_END            (-PGDIR_SIZE)
>
>  /*
> --- a/arch/alpha/Kconfig~alpha-cleanup-dead-alpha_large_vmalloc
> +++ a/arch/alpha/Kconfig
> @@ -521,21 +521,6 @@ config ALPHA_WTINT
>
>           If unsure, say N.
>
> -# LARGE_VMALLOC is racy, if you *really* need it then fix it first
> -config ALPHA_LARGE_VMALLOC
> -       bool
> -       help
> -         Process creation and other aspects of virtual memory management=
 can
> -         be streamlined if we restrict the kernel to one PGD for all vma=
lloc
> -         allocations.  This equates to about 8GB.
> -
> -         Under normal circumstances, this is so far and above what is ne=
eded
> -         as to be laughable.  However, there are certain applications (s=
uch
> -         as benchmark-grade in-kernel web serving) that can make use of =
as
> -         much vmalloc space as is available.
> -
> -         Say N unless you know you need gobs and gobs of vmalloc space.
> -
>  config VERBOSE_MCHECK
>         bool "Verbose Machine Checks"
>
> --- a/arch/alpha/mm/fault.c~alpha-cleanup-dead-alpha_large_vmalloc
> +++ a/arch/alpha/mm/fault.c
> @@ -152,10 +152,6 @@ do_page_fault(unsigned long address, uns
>         if (!mm || faulthandler_disabled())
>                 goto no_context;
>
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> -       if (address >=3D TASK_SIZE)
> -               goto vmalloc_fault;
> -#endif
>         if (user_mode(regs))
>                 flags |=3D FAULT_FLAG_USER;
>         perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
> @@ -288,24 +284,4 @@ retry:
>                                                : "access violation");
>         force_sig_fault(SIGSEGV, si_code, (void __user *) address);
>         return;
> -
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> - vmalloc_fault:
> -       if (user_mode(regs))
> -               goto do_sigsegv;
> -       else {
> -               /* Synchronize this task's top level page-table
> -                  with the "reference" page table from init.  */
> -               long index =3D pgd_index(address);
> -               pgd_t *pgd, *pgd_k;
> -
> -               pgd =3D current->active_mm->pgd + index;
> -               pgd_k =3D swapper_pg_dir + index;
> -               if (!pgd_present(*pgd) && pgd_present(*pgd_k)) {
> -                       pgd_val(*pgd) =3D pgd_val(*pgd_k);
> -                       return;
> -               }
> -               goto no_context;
> -       }
> -#endif
>  }
> --- a/arch/alpha/mm/init.c~alpha-cleanup-dead-alpha_large_vmalloc
> +++ a/arch/alpha/mm/init.c
> @@ -45,12 +45,7 @@ pgd_alloc(struct mm_struct *mm)
>         ret =3D __pgd_alloc(mm, 0);
>         init =3D pgd_offset(&init_mm, 0UL);
>         if (ret) {
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> -               memcpy (ret + USER_PTRS_PER_PGD, init + USER_PTRS_PER_PGD=
,
> -                       (PTRS_PER_PGD - USER_PTRS_PER_PGD - 1)*sizeof(pgd=
_t));
> -#else
>                 pgd_val(ret[PTRS_PER_PGD-2]) =3D pgd_val(init[PTRS_PER_PG=
D-2]);
> -#endif
>
>                 /* The last PGD entry is the VPTB self-map.  */
>                 pgd_val(ret[PTRS_PER_PGD-1])
> @@ -147,9 +142,8 @@ callback_init(void * kernel_end)
>            On systems with larger consoles, additional pages will be
>            allocated as needed during the mapping process.
>
> -          In the case of not SRM, but not CONFIG_ALPHA_LARGE_VMALLOC,
> -          we need to allocate the PGD we use for vmalloc before we start
> -          forking other tasks.  */
> +          With or without SRM, the vmalloc PGD entry must be set up earl=
y
> +          so pgd_alloc() can copy it into each new address space.  */
>
>         two_pages =3D (void *)
>           (((unsigned long)kernel_end + ~PAGE_MASK) & PAGE_MASK);
> _
>
> Patches currently in -mm which might be from julianbraha@gmail.com are
>
> alpha-cleanup-dead-alpha_large_vmalloc.patch
>
