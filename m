Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404446;
	b=LweTXMCXZSJdRfiM+phPTtLIsTCs5fnDJESfF+QGP0cXjH/WNRkosyY7hBGKUeG+ol48
	 X3/5peUxEls4QZ5WanZTkaCCMjIKsPh/ZvyTyaCDDfIbRqTWbiRwxtNz9XDYtxFuZA7gQ
	 lBlLYMHy/isMbKDRqkoNTshA539qA8M/HVqGRnIVR+4+ochqU682I2ttHxswvI5M0WExp
	 DemJNFdq/+Cbc3aaW7X+1E8v5Fp+rYI8hqzeN958LmxyKHRupLDX3sNzI6AK1zrCyHc4v
	 1bUvK2Vc2jXVAdTirZ62zikbMTThqcnbcpUA+IiYLDP8uhpid+GAnj+QeuCDObtZUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404446;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=fTIJ9YF8Aj3A20Hu5mG39Et83lwhYWzeTPI2SkObrfQ=;
	b=pvzdRvzfD0Y72DKRNzVbKm8eC/iESFWhHxm2/g/Uqtwa5OO6VPK3NBkJZ8zgUV0+Smoe
	 qIvWFQ1+Wb7SascV7i2PDARDhiKwyL8rln9EJJUCaMxe1QGN65Sk+AgObVkkYkxCdvR5+
	 H6b14UhhcWczra7D+Tiz09KjnNziChL93ThMt6dhtufFEKioSfq/3amWnP0DvdftMJjkn
	 K8W8Z6GUSAgssvBm5pRyBj1CLYt7lBzbXF/JpPLywD0Z42nkeNR/cs5MWk9D63wPSQsZ0
	 g2WCqzgQyCBAO265P51F1oMhbNR9vjAvADZi2+3kdZ1eF9pECVzdKxV91FAWR4Dsu3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsBjnYoe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0CC606A330;
	Fri,  4 Dec 2026 17:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsBjnYoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05451F0093B;
	Fri,  4 Dec 2026 17:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404445;
	bh=fTIJ9YF8Aj3A20Hu5mG39Et83lwhYWzeTPI2SkObrfQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=NsBjnYoekVJELpAHnrAZGj1kZOVPKVrTnOMwMptGJNI0UYcM2qTCslQNTQ5/Af6fB
	 YgVA1OGy3PFG3yHrCDWkHMFRAQfA0GpNJiBXfU6WOKiUxIL0e+LXPSTKbym8cI/4N8
	 UqgQLBmj2p69nrIOTw3YqMaw5edDcCd5RClBHwCuoLzYcvF/h/MZWBs2zi7Aij/997
	 Hs3jyZXTcCNfSQxbyPyVpsMpzoRGZZqkJ+ZBJAnxkIPQrxNHOMlE1wj/WpKHhxKlgK
	 W+k+0BhpJTcPjA04zlih9bXaBPirpQg3mpvMbFx+3lRFbKzy1zpzEMrcKxZBJFeyZx
	 dsUDEnEfnHKMQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A363808236;
	Fri,  4 Dec 2026 17:14:05 +0000 (UTC)
Subject: Re: [GIT PULL] Non-MM hotfixes for 74-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261203140529.b8e4969ca2250a3dbce3f49f@linux-foundation.org>
References: <20261203140529.b8e4969ca2250a3dbce3f49f@linux-foundation.org>
X-PR-Tracked-List-Id: <mm-commits.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261203140529.b8e4969ca2250a3dbce3f49f@linux-foundation.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-nonmm-hotfixes-stable-2026-12-03-14-02
X-PR-Tracked-Commit-Id: d9472b052944503f2d43787ffdf52fc822b98c5e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0d72e70dfd66108a44c9b6a8bb7f04b3e9b07ae1
Message-Id: <179640444424.1284963.7957488673780209529.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 17:14:04 +0000
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-mm@kvack.org, mm-commits@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 3 Dec 2026 14:05:29 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-nonmm-hotfixes-stable-2026-12-03-14-02

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0d72e70dfd66108a44c9b6a8bb7f04b3e9b07ae1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
