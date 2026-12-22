Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973216;
	b=O0yeuef5osXjbMTYYnpN8I8v3CLzSpLosxKEXwp53I9TIVuQf8+jYDuqeM7R+bajmaUo
	 ipjZOmwOMKQJcuEy+YVWD/jbO4vbdjnmmfsZzLslKvNeRJfhNf5SZQG1HaJlQKKOxjI+D
	 wAjc06fScWWAoER5joqsnnTgyKtoxGZ4g8pSPql2PKlY20USKsQYRFx9Z2al+aNK9D1FK
	 QaAXgWcJJOQ85D0v2kt3MXITWIfQF2tM1MbdRYrqJDR47/0TqY7RkSwpMTOxVnXeKwAcg
	 fucfN7VkgjVYAKeAYecAvRjZqkqxGEn8l1lq5UhVqUMzN7a4zTh7x13WxEjW/Ra2trg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973216;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=eesnVsNPhGZUkFfX21CPt+zlJ/GLbRjy7IotK0K5vRg=;
	b=OGAnwgtTEFytl9rni3c48Kubdm8VT8Q+r0R35ZEMbEvXLDrhJODPQdV1UTo8a6zZR/c7
	 shw0LqdYkziWPRBwQk6TkfUNKWV3sIgFJ1vK3074iGWpJ/DutOZy+8hC42dKjt3r3Oyv3
	 +fWIM/sME2GKhz5nPmy/1HpCu9FKz6EBYB2Ms3kSDZaKpMYC58uh+ppPIUq7CXJSajOMa
	 BRCcLiwmhnk7urGqap5X8bPIj0uB6EJeO107VojYu5FZU1F/oIJsi/L7csweZK1rNIc+n
	 oC/ztGG8lmsf9ZWNRKxVQieiW45DcR6G0OP/LFPJabcbXT3W2hA+6OSCrWCnZjr1aeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Al5cR3sg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC4A606A68F;
	Tue, 22 Dec 2026 21:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Al5cR3sg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9FEB1F00AE9;
	Tue, 22 Dec 2026 21:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973216;
	bh=eesnVsNPhGZUkFfX21CPt+zlJ/GLbRjy7IotK0K5vRg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Al5cR3sgblKwKmarkMoTgm7evBTPvkR72TemlZ7MfY6GoSZ04Ea3DhlQ4JHovPV6j
	 S+60Bt4JDJg2Y6gqR98+0MusgujneWwrueJyjkq8yKTVR6upCwMUUv/5E6/sZc8INU
	 hTxULSca+uW8zVo8TyAD42BDOXMb1HzhKqGtWsQ3HDRkx1kJ+EZ9sAq1CDdEqluK0R
	 byvERSpX5ENbVGT72ay4QzA0K0enDpMSHG0tQqLkTG2qBMwboYk7Y1HyJTiaYLKN0Q
	 Kx6rSXMFBg+bW+WPI6GMAf7y5MIqjhs2Pj0pB+OePrBZy7d1ui8nVk7g6q4NRAKJbB
	 AIJVLVsjwIMiQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ADD433808236;
	Tue, 22 Dec 2026 21:00:16 +0000 (UTC)
Subject: Re: [GIT PULL] non-MM updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221000001.af53a0c70bd8c25dc0da3f4a@linux-foundation.org>
References: <20261221000001.af53a0c70bd8c25dc0da3f4a@linux-foundation.org>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261221000001.af53a0c70bd8c25dc0da3f4a@linux-foundation.org>
X-PR-Tracked-Remote: https://lore.kernel.org/axle5mNgU8mC1Tn4@sirena.org.uk/ Thanks.
X-PR-Tracked-Commit-Id: a96e503e1ea8fb1f6cfce089fe1d4ea76dad4470
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 453cf5ed1430f5943f319719d9e0136dddd0f75a
Message-Id: <179797321566.1264424.14678946597506148178.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:15 +0000
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, mm-commits@vger.kernel.org, linux-mm@kvack.org
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 00:00:01 -0800:

> https://lore.kernel.org/axle5mNgU8mC1Tn4@sirena.org.uk/ Thanks.

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/453cf5ed1430f5943f319719d9e0136dddd0f75a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
