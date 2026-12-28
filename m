Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427130;
	b=32DOYG50MXxdwWpp3k0Y7msgEnnrOKBcZ2fyCZ+yAwINV6G9WSskO70iEtmFSFzZdtwS
	 hKcVyWBJMNnzJflM/VROxJ1WeOACc7WnSTdCWWZXanN4j4wUEgYBY7R+4gK73hFnaUcKr
	 P/yaJ/4eaAUY1KIJpIYdg9EwV9Nes8JQM3WjK+TdDRVYIYmsiH6YMcWLkQ7VCRdG+7Ttp
	 0nkq76yi12U5s0J8GijFJHYAlGMCjtSqN6lT36AQZxJm7VA8i2bxS12iwRMgHqdVGGYLR
	 bSMRzDxTlTv6lVnUdmmS5lovmOYFCs6AKbiUm29TkXupwwWdGEUlQgl6Sv9MOgnlaRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427130;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Cc:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AyXrYvNXLFi+ITaFPpXXUCXqXvluWMyuT+7WtNVlGxQ=;
	b=po8MET9GmxxzSxWVeYvfQW1uD59hrioY8hXaoDpThe+8eQT1nJTytTwVlA3bK8/g0lLa
	 2H8zFyttyxHUK1z4GHIuqrMfY5YMEh9vaJ9hP//gny1F3WOlhYqAupdY3pbkuDIqbfbw8
	 W0h/srqz/2qbU3V37dCRbl7Czf0uzIkkanPlh1Xz+MfecG3BIzGNzyNVndBx6ngIkFjQ0
	 xSgA+Y+dHiA6iLoOKetVn4g5QwAaktT7/ejq2m2ogkQ4PXvkqF6bsSAuHXge3T1FZyW2I
	 dhUplIgsSwjeWVgWGkeJ4UTBnioO7uv/LbCN8Hh2WzuCjcQ4xdUpiSzsaSoh8Vng85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="IhQ/njAn";
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3306606A31F;
	Mon, 28 Dec 2026 03:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3306606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IhQ/njAn
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798427126; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=AyXrYvNXLFi+ITaFPpXXUCXqXvluWMyuT+7WtNVlGxQ=;
	b=IhQ/njAn3ZUa/psVX+4NzA4fNXXApBANKXUB43ODYNDbTgxRC8XCsHwRTMibrM9kPwMh9h1D2JTtxx0M/LwgdSq3vPbkq0iNl4OKuw3vzVYbc66G5A406QrMFSuWEt+Px0dvAszB+gaAXK2CkZJTzWpo8dCn8ikG8LsDEb9Lsmo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XIoMrUB_1798427125;
Received: from 30.221.145.232(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XIoMrUB_1798427125 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 11:05:26 +0800
Message-ID: <40994dc2-a774-4818-a390-c4ce62ab160d@linux.alibaba.com>
Date: Mon, 28 Dec 2026 11:05:25 +0800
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
Subject: Re: + jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch
 added to mm-nonmm-hotfixes-unstable branch
To: Andrew Morton <akpm@linux-foundation.org>
References: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
 <20261228025539.259371F000DA@smtp.kernel.org>
Cc: mm-commits@vger.kernel.org, tytso@mit.edu, stable@vger.kernel.org,
 mark@fasheh.com, jlbec@evilplan.org, jack@suse.cz, huk23@m.fudan.edu.cn,
 heming.zhao@suse.com
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261228025539.259371F000DA@smtp.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

This is updated with v2:
https://lore.kernel.org/linux-ext4/20261219072958.1277992-1-joseph.qi@linux.alibaba.com/

And I see you've already picked into -mm tree. So we can drop this version.

Thanks,
Joseph

On 12/28/26 10:55 AM, Andrew Morton wrote:
> The patch titled
>      Subject: jbd2: guard j_sb_buffer in jbd2_journal_update_sb_errno()
> has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
>      jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch
> 
> This patch will shortly appear at
>      https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch
> 
> This patch will later appear in the mm-nonmm-hotfixes-unstable branch at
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
> From: Joseph Qi <joseph.qi@linux.alibaba.com>
> Subject: jbd2: guard j_sb_buffer in jbd2_journal_update_sb_errno()
> Date: Sat, 19 Dec 2026 10:42:56 +0800
> 
> journal_fail_superblock() clears journal->j_sb_buffer when the journal
> superblock cannot be validated or reset, so that jbd2_journal_destroy()
> will not write back a bogus superblock.  jbd2_journal_destroy() guards
> j_sb_buffer before writing the superblock, but it first calls
> jbd2_journal_abort() when jbd2_check_fs_dev_write_error() reports a
> writeback error, and jbd2_journal_abort() ->
> jbd2_journal_update_sb_errno() dereferences j_sb_buffer unconditionally:
> 
>   BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno
>   Write of size 8 at addr 0000000000000000
>   jbd2_journal_update_sb_errno (fs/jbd2/journal.c:2056)
>   jbd2_journal_abort (fs/jbd2/journal.c:2628)
>   jbd2_journal_destroy (fs/jbd2/journal.c:2179)
>   ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
>   ocfs2_mount_volume (fs/ocfs2/super.c:1817)
> 
> This is reachable when mounting a corrupted ocfs2 image:
> ocfs2_journal_init() marks the journal loaded, then jbd2_journal_load() ->
> journal_reset() fails with "Journal too short" and NULLs j_sb_buffer; the
> mount error path destroys the journal and, if a fs-dev writeback error is
> recorded, aborts it and dereferences the NULL j_sb_buffer.
> 
> Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is NULL;
> there is no superblock buffer to update in that case.  This also covers
> the ext4 caller.
> 
> Link: https://patch.msgid.link/20261219024256.504843-1-joseph.qi@linux.alibaba.com
> Fixes: 62ec1707cb07 ("jbd2: replace journal state flag by checking errseq")
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
> Closes: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
> Reviewed-by: Jan Kara <jack@suse.cz>
> Cc: Theodore Ts'o <tytso@mit.edu>
> Cc: Heming Zhao <heming.zhao@suse.com>
> Cc: Mark Fasheh <mark@fasheh.com>
> Cc: Joel Becker <jlbec@evilplan.org>
> Cc: <stable@vger.kernel.org>
> 
>  fs/jbd2/journal.c |    4 ++++
>  1 file changed, 4 insertions(+)
> 
> --- a/fs/jbd2/journal.c~jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno
> +++ a/fs/jbd2/journal.c
> @@ -2057,6 +2057,10 @@ void jbd2_journal_update_sb_errno(journa
>  	if (!journal->j_sb_buffer)
>  		return;
>  
> +	/* j_sb_buffer is NULL after journal_fail_superblock(); nothing to write */
> +	if (!journal->j_sb_buffer)
> +		return;
> +
>  	lock_buffer(journal->j_sb_buffer);
>  	errcode = journal->j_errno;
>  	if (errcode == -ESHUTDOWN)
> _
> 
> Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are
> 
> ocfs2-reserve-extend-credits-in-ocfs2_add_refcount_flag.patch
> jbd2-fix-null-superblock-deref-and-lost-error-on-journal-load-failure.patch
> jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch
> ocfs2-uncache-and-release-quota-block-on-extension-error-path.patch

