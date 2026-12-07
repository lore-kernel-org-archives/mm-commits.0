Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671998;
	b=SLR3W78ZDWRc+ZbcIxNCSxDmHDAiAvtXQGw+Q0WwKsmyIts6WbFELqsL8f8u/8iWtc7s
	 8rvVDUifbNbuwb1fiqreLOqSsaLwr7BdmyzX9rT1GPsc6OuDlAtntx+IuFSkRGKJURk9m
	 7p24RJGB48yfDuO/Ml9agE/sa/NYX+MddvmbSRjXH8t3cqMK8cK2blL5D9H9Ns5QeKp2v
	 uraYcw/YWgxzDgBQPTAn17RL1U8dPh4p4XFrfR+Zy5/uro20QvzeHNYXYHwK550kAloQQ
	 sjcIRv0nad4+W1R32/bzwpnuuZdmnULHxNtoargFJqZ+d44XYu06wPjdgkFDejxu8tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671998;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4VPNCvr1tZdUyZuhKscaRyUnFMHuO89noE9F4TO4RIU=;
	b=3uSsSVTeYu09uqghVcjQVrzkZUZTHJ5Woy/qkottYvTpNMBvinGDu/4vLy+XqFoUpI93
	 ot9oJX+DGJmZBB7Uy2DtkdrXpcYLZEsV47VQ2VRLzCdnHukToMWPOLHJnDnZHl23dmAGc
	 gIgNNYdIti+FUTQG3BN+c7CuP8UBzgM+FYoouYKFp2n6fsVsw/blx6zUZ3kvLW7dI+KPT
	 ojUobil4daqqBrb+OsSGznNOx2KV0llSxddiJq8OdWAp+T1xiJBYYdAkrnyt0dML9X4EQ
	 Es7L1joVF5yJrX3NwCTSgXYC0kAEo/ZRuEyFoFDaFd8ndTVi0idawg8MwYU/MklRxDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUlO6Tb9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C50606A31C
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 19:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUlO6Tb9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376221F0093B;
	Mon,  7 Dec 2026 19:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671997;
	bh=4VPNCvr1tZdUyZuhKscaRyUnFMHuO89noE9F4TO4RIU=;
	h=Date:Subject:From:To:References:In-Reply-To;
	b=EUlO6Tb9XmvDmk2oRZ1eIdtbu89HdLmr42LdfLYl8PgoPedkeST/+lDKnaxCvyTob
	 qyv7nwh3YXgZa6jV7jLx6Zm5nt/FHf+EiyORofg+7YTJhD+8JNUbrCdtR+N/Br+zx1
	 N/ZyOxlxaJJfc2SmCJeZfmDXRBrj8iWL/Tf1ea320uXfP9A5JBdyVNArjrQ9uYno+2
	 EpkOTbeNUJp4/Mik96tIuGEY74HKz/fL6DqKbP1PLiJjGbagSrZtz2bs1nGmXL3/FE
	 jXib5pISQs/yMQGH1eiLVjVUCrL+Vi3pqqNKrREGZrDNo0THuMvpBvLMnu/CMNgtog
	 8EkvlCslwFFhg==
Message-ID: <f49d1d2e-3b9c-44bc-a3d8-03aa0595faf1@kernel.org>
Date: Mon, 7 Dec 2026 20:33:13 +0100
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
 mm-userfaultfd-store-the-childs-new-uffd-context-in-the-wait-queue-entry.patch
 added to mm-new branch
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, mm-commits@vger.kernel.org,
 rppt@kernel.org, peterx@redhat.com, azpijr@gmail.com, tz2294@columbia.edu,
 Linus Torvalds <torvalds@linux-foundation.org>
References: <20261101024557.3C3DF1F000C1@smtp.kernel.org>
 <8b5bf041-e580-4942-a477-09822f54ea4a@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <8b5bf041-e580-4942-a477-09822f54ea4a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 20:30, David Hildenbrand (Arm) wrote:
> On 11/1/26 03:45, Andrew Morton wrote:
>> The patch titled
>>      Subject: mm/userfaultfd: store the child's new uffd context in the wait queue entry
>> has been added to the -mm mm-new branch.  Its filename is
>>      mm-userfaultfd-store-the-childs-new-uffd-context-in-the-wait-queue-entry.patch
>>
>> This patch will shortly appear at
>>      https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-userfaultfd-store-the-childs-new-uffd-context-in-the-wait-queue-entry.patch
>>
>> This patch will later appear in the mm-new branch at
>>     git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
>>
>> Note, mm-new is a provisional staging ground for work-in-progress
>> patches, and acceptance into mm-new is a notification for others take
>> notice and to finish up reviews.  Please do not hesitate to respond to
>> review feedback and post updated versions to replace or incrementally
>> fixup patches in mm-new.
>>
>> The mm-new branch of mm.git is not included in linux-next
>>
>> If a few days of testing in mm-new is successful, the patch will me moved
>> into mm.git's mm-unstable branch, which is included in linux-next
>>
>> Before you just go and hit "reply", please:
>>    a) Consider who else should be cc'ed
>>    b) Prefer to cc a suitable mailing list as well
>>    c) Ideally: find the original patch on the mailing list and do a
>>       reply-to-all to that, adding suitable additional cc's
>>
>> *** Remember to use Documentation/process/submit-checklist.rst when testing your code ***
>>
>> The -mm tree is included into linux-next via various
>> branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
>> and is updated there most days
>>
>> ------------------------------------------------------
>> From: Tal Zussman <tz2294@columbia.edu>
>> Subject: mm/userfaultfd: store the child's new uffd context in the wait queue entry
>> Date: Sat, 31 Oct 2026 11:47:48 -0400
>>
>> A UFFD_EVENT_FORK message cannot carry the child's fd when it is queued,
>> because the fd has to be installed in the fd table of whichever task reads
>> the event.  The forking task has to hand the reader the new context
>> itself.  It does that by casting the child's userfaultfd_ctx pointer into
>> the arg.reserved.reserved1 field of the UAPI struct uffd_msg, which the
>> readers cast back.
>>
>> That temporarily puts a kernel pointer in a struct that is copied to
>> userspace, and results in ugly casts when passing the uffd context around.
>> While resolve_userfault_fork() currently zeroes reserved1 before it is
>> exposed to userspace, this unnecessarily risks leaking a kernel pointer to
>> userspace if future modifications are buggy.
>>
>> Store the fork_ctx pointer in struct userfaultfd_wait_queue instead, which
>> is kernel-internal and passed around anyway.  The casts and the zeroing go
>> away, at the (negligible) cost of 8 more bytes on the stack.
>>
>> No functional change.
>>
>> Link: https://lore.kernel.org/20261031-uffd-fork-ctx-v1-1-a837fd576ffc@columbia.edu
>> Signed-off-by: Tal Zussman <tz2294@columbia.edu>
>> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
>> Cc: Mike Rapoport <rppt@kernel.org>
>> Cc: Peter Xu <peterx@redhat.com>
>> ---
>>
>>  mm/userfaultfd.c |   19 ++++++-------------
>>  1 file changed, 6 insertions(+), 13 deletions(-)
>>
>> --- a/mm/userfaultfd.c~mm-userfaultfd-store-the-childs-new-uffd-context-in-the-wait-queue-entry
>> +++ a/mm/userfaultfd.c
>> @@ -2443,6 +2443,8 @@ struct userfaultfd_wait_queue {
>>  	struct uffd_msg msg;
>>  	wait_queue_entry_t wq;
>>  	struct userfaultfd_ctx *ctx;
>> +	/* UFFD_EVENT_FORK: the context created for the child */
>> +	struct userfaultfd_ctx *fork_ctx;
>>  	bool waken;
> 
> Doing the mm-next merge today ...
> 
> There is now a contextual conflict with Linus' tree after
> 
> commit 266bb18a180c86e80a4f9fcccbb91cb3b15d1fa2
> Author: Lai Jiangshan <jiangshan.ljs@antgroup.com>
> Date:   Mon Dec 7 23:13:59 2026 +0800
> 
>     userfaultfd: remove the unused waken flag
> 
>     Commit f9bf352224d7 ("userfaultfd: simplify fault handling") removed the
>     loop that checked waken to decide whether to sleep again.
> 
>     handle_userfault() now schedules at most once and returns VM_FAULT_RETRY
>     so the caller can recheck the fault.
> 
>     That left only the initialization and the store in the wake function.
>     Remove the flag, both stores and the comment about ordering the store
>     before the wakeup.
> 
> 
> No idea why that was taken through Linus' tree instead of the MM tree but I'm
> sure there is a good reason ;)

Apparently just "obvious cleanup".

https://lore.kernel.org/all/CAHk-=wit5VjmspAG3LF5GVnUd1uPnsir=OYUB=Rz68iY_ysO_A@mail.gmail.com/

-- 
Cheers,

David
