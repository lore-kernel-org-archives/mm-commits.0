Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438361;
	b=s187gAGn5Kwnq9J527kMdKcOOSdYt0a6nTxhcoAick4dbx2HvxOap2X3g7XW7muccdKb
	 NdjSUcYo5tqWDvzF+ixHDy3gz5JrOuswZjIBvyuf3nmDrkaIkaj1sOntsYslRDZJnTrds
	 BzFcIGI/Ujx4d1rh3eQHR2qrOFam27kXmyC81MRr+C5kC6YZj7SS/5UKr44XxaXmCD2mA
	 86VxP2cbIhpRBPEE5+wdwoomoXIsqPvNQA8Pv+KFPnJOl+bjdrUpSP/U1HsopqFLj+A8y
	 ho7Pi+ulZfiv9F/mfOeOWtg0MgYR+PTN7Ala6n58zngn82SoM4CfV8xusc2yvZdvhJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sS4al5KSfYIbcLGs26M6znZPo33TPVcPilohth2q5zs=;
	b=mP+R5pIz8xcxfhNDpQBm19rJKBDfx0C6o+C/CFtNkIkyC2FbnlsTPLNcKjdDZuwM4HcW
	 lTVoOB5rMqW0ZGpklaR29tUZzzbdv9Tc/Mq9JNtzRldfwR4vdMboA3oVg2kvrkHsTZ9ka
	 3qzCZCJWMsI3TM+7yOV8NO95w+MG8uGli171/DsAx6YZYqBaolITnatX2Y2Te/fsTxvhN
	 6PpzOo1yhji5p+wHdH1py/tPzuZax3BnUmWfZyPUiG4fp/85srDoz9h0FdbUN0txCY0iV
	 jSOh2llI2jehOqPEHOT0fEiyA7qItpleo30lcuXsBeIwA4uYYeOH3GtC7fNy58RCOrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="2dsSQQ0/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE2D606A31F;
	Mon, 28 Dec 2026 06:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2dsSQQ0/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C201F000D9;
	Mon, 28 Dec 2026 06:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798438360;
	bh=sS4al5KSfYIbcLGs26M6znZPo33TPVcPilohth2q5zs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=2dsSQQ0/I6Xc/8v17fml+6a1sZ+4JkrmIGJ9NnBgIS9tXstvjUoPy4WUe8tJrfaMq
	 Y5GGoN3r3p2c5MEKgKLYZHvcj/JLHnO3HLo+bUzVJempaRWn6hTqW5lG3mObgjjKFJ
	 4h14ijcpE9EQLffhOmQLbUHRQi4AGELCSs5v2Zbw=
Date: Sun, 27 Dec 2026 22:12:40 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: mm-commits@vger.kernel.org, tytso@mit.edu, stable@vger.kernel.org,
 mark@fasheh.com, jlbec@evilplan.org, jack@suse.cz, huk23@m.fudan.edu.cn,
 heming.zhao@suse.com
Subject: Re: + jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch
 added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261227221240.785ba960e344c1f02b19cf80@linux-foundation.org>
In-Reply-To: <40994dc2-a774-4818-a390-c4ce62ab160d@linux.alibaba.com>
References: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
	<20261228025539.259371F000DA@smtp.kernel.org>
	<40994dc2-a774-4818-a390-c4ce62ab160d@linux.alibaba.com>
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

On Mon, 28 Dec 2026 11:05:25 +0800 Joseph Qi <joseph.qi@linux.alibaba.com> wrote:

> Hi,
> 
> This is updated with v2:
> https://lore.kernel.org/linux-ext4/20261219072958.1277992-1-joseph.qi@linux.alibaba.com/
> 
> And I see you've already picked into -mm tree. So we can drop this version.

I'm all confused.  What I merged is the same as v2, except it has Jan's
r-b and Kun's tested-by?

So what did v2 actually alter?


