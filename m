Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404443;
	b=dED0tJCSyRNa/7NGRBvLHbnbGF7VF9L9diNIfZ0hAZlT8rOPxXsBrdT6mSo9Cw5c1/oV
	 hMgKQCysSMlu+KlycLSgnr4BT9Es3+37SLR/Tx9uuglhUsqjdK1anajR4hnMPnCB82OI0
	 6/dhZET17y7imMSftYC5F2CLAKN9OgaiHH9QgzC6kGicR3ra0H+BkjU3n84R5pkomi/Rv
	 G5NsYBhTfr3EBV/KB1eAiOcsc5bshnbXR1vcK2CR7J6urCx+Cp4+4BDeds2OljqDLu1RL
	 MXQ/+rwwTZeojUAGvglN1e7dYTDcXXGRn12ffU/z+PncqKhJrTN2JNAE6Tb7ewNtHaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404443;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=hlVn2GK+d6TezIDPAbshO2wfzAvWoLlSXNMq+FuQVDQ=;
	b=FGuT3sX6QXnFLIKs92JHIAJB3uAbTcl3Y2c6pnDkxhGwfejYuydIoJTVNSEwLlO7wLsm
	 +OGOEEbNH02f2uMzhapKp/5hDw6OAI/sMVQlKJG4BM/AdxkWw0W7CO6uXeTbhlKJye15J
	 iaROL1+wa+LRkJU0M098vRoY5/zyFiopWPXVvAs/FiKFnI527Ofk35IIL7lDE4GwmmFEm
	 oVBRd/rC6MZjxTQTNgVFv5zcne1+s/YXoM8CSC04y/jjq1bdeigB8nZd6W6nYsYBCxJyC
	 FC3eVU2U8zyP4dVZ9bOo6zicJVmoa7ufpWLMUNFtxqOvGpXgcwobDEqBPNQVW5yqyHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onTxWQt3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E16606A322;
	Fri,  4 Dec 2026 17:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onTxWQt3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0AB01F0093B;
	Fri,  4 Dec 2026 17:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404443;
	bh=hlVn2GK+d6TezIDPAbshO2wfzAvWoLlSXNMq+FuQVDQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=onTxWQt30MGLgJY8IMNfUiTgo5R+qjFWl31o/k+GyrTuB16PWj614UZCmp+j7C6DD
	 mtfJ69tHs48o5UtkrdlDmalZQxYJXwNnFjsh6lRElXCrEuOqNulPGHB5vAvgTxgo4X
	 YZYCVE6Jjjlj96E6mnjtRDgvebG/IJ/+JI9JmNx2RuBTWodX0LeQQ+CDJPO97/MIa6
	 z1CS5AFWiFZ6qspVX5wqBfHAaMhn0iAq8o6g1ts4PiOqjYRt2Kr9T/5Mo9EITmaB8R
	 HFZKmO8Cd4TPYO3LBMSbtnhV2UyVP3gv/PuVcBz6o3mg3nJ2PESSawXPUouR/NNKQ5
	 YBa+lfrHka7Dw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96CC03808236;
	Fri,  4 Dec 2026 17:14:03 +0000 (UTC)
Subject: Re: [GIT PULL] MM  hotfixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261203140116.163f7c5d1373ef130e16eeed@linux-foundation.org>
References: <20261203140116.163f7c5d1373ef130e16eeed@linux-foundation.org>
X-PR-Tracked-List-Id: <mm-commits.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261203140116.163f7c5d1373ef130e16eeed@linux-foundation.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-hotfixes-stable-2026-12-03-13-49
X-PR-Tracked-Commit-Id: 858187069c7923cadd022db0fdbc563a57720287
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 92d2746e2e6169138918209a813a4dbc14eaa473
Message-Id: <179640444205.1284963.17729143606065245678.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 17:14:02 +0000
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-mm@kvack.org, mm-commits@vger.kernel.org, linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 3 Dec 2026 14:01:16 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-hotfixes-stable-2026-12-03-13-49

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/92d2746e2e6169138918209a813a4dbc14eaa473

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
