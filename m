Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942409;
	b=iko1RmzCa7efq7AOsO1FLOJc4bNSTelHvYHAd1mLGvJmjHTjAiV+QbuYRjiqxzii7DGw
	 lD0SHZzDvh9d1s0mqVJCSEptFx0Dpgba1zhubcm0jDhz9wf9HZFHFFh0y6u5Q6TvwbzHO
	 rfyT4KagA11FzPyBz2EpMfAX+TmpjmW+OLQ20Fl/pTCkXY73gecTrKNrlHEIiTljV3aQQ
	 lTyccNlIoXW2CgTWf56g2EC6bJTqftjitwIVXzMhWvJ2cwUoDxsjuqDJZwr0ltKqp6BLt
	 zN3CuZAbsmIATGjQgAFdx2ZffcjJ4nr1mznf3iejYb4H/OmPBzOe+ldR/pC1/eRk/cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942409;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+CJqgLDUQc0uBPQDh8aPl9E/Em1UjVeyd99hV9Cp9jU=;
	b=Rgwe4gILA3oOetJNlFP3BQyP/Cny77zacW3m6qIm4kyKpu5yXXK6eSGFwG7BkIDGPNde
	 Lm3inuiu3ilf/qyvCzPcb41OhLvaOVCUs6RyPPWxASkQXQLUbTe1k8Qlf6kQhchrjBm9u
	 m6y68UjcjXTGdo2PK4NV/xgP22Aw9Jsr1RJ3dWYQOH3CJYBchFiSrSfjGJ2X1aEsdgfv/
	 hgHb6GXkvmPp2vyFesvPzb/uP1cAV/f8zp34q0ZmFVPCIizkUFC0V1Bztgths/TqlXb6I
	 dDS+nNhQtRy5wWxbgywMd8Pqi5FKjWs0Cd7YtMGSG9UZWRppgQNXaN1AHHarCnRgR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bdNL7ia8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0566F606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bdNL7ia8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0DC81F0092B;
	Thu, 10 Dec 2026 22:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942408;
	bh=+CJqgLDUQc0uBPQDh8aPl9E/Em1UjVeyd99hV9Cp9jU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bdNL7ia8vTYkZM44Db7Fsg2+D1ToY7Zm4Xu9KdTmBcy1i5SxbwW4exmjS0ZMiiTgt
	 uta1U3k6Kiqsm9q3bH0grblg1zaIbe1dna25sGkWglER/mWJSgBd5adjsqTHH+/hkt
	 U5f15vvdhMfHA11X8nJUQ1UKZE9KdyAtZZ7wYHAc=
Date: Thu, 10 Dec 2026 14:40:08 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,bfaccini@nvidia.com,
	ekffu200098@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114132625.1710476-1-ekffu200098@gmail.com>
References: <20261114132625.1710476-1-ekffu200098@gmail.com>
Subject: [merged mm-stable] arch_numa-fix-broken-numa-emulation-with-dummy_numa_init.patch removed from -mm tree
Message-Id: <20261210224008.C0DC81F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: arch_numa: fix broken NUMA emulation with dummy_numa_init()
has been removed from the -mm tree.  Its filename was
     arch_numa-fix-broken-numa-emulation-with-dummy_numa_init.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Subject: arch_numa: fix broken NUMA emulation with dummy_numa_init()
Date: Sat, 14 Nov 2026 22:26:24 +0900

If arch_numa_init() falls back to dummy_numa_init(), numa_off is set to
true before numa_emulation() runs.  Then numa_emulation() calls
fix_pxm_node_maps(), which fails when CONFIG_ACPI_NUMA is enabled and
numa_off is true, so numa=fake is ignored in that case.

So set numa_off in arch_numa_init() after numa_emulation() runs
instead.

Link: https://patch.msgid.link/20261114132625.1710476-1-ekffu200098@gmail.com
Fixes: 63db8170bf34 ("mm/fake-numa: allow later numa node hotplug")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Bruno Faccini <bfaccini@nvidia.com>

 mm/arch_numa.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/arch_numa.c~arch_numa-fix-broken-numa-emulation-with-dummy_numa_init
+++ a/mm/arch_numa.c
@@ -289,7 +289,6 @@ static int __init dummy_numa_init(void)
 		return ret;
 	}
 
-	numa_off = true;
 	return 0;
 }
 
@@ -329,6 +328,7 @@ void __init arch_numa_init(void)
 	}
 
 	numa_init(dummy_numa_init);
+	numa_off = true;
 }
 
 #ifdef CONFIG_NUMA_EMU
_

Patches currently in -mm which might be from ekffu200098@gmail.com are

fault-inject-use-a-shared-initialization-helper-for-the-random-state.patch
fault-inject-fix-wrong-unit-of-verbose_ratelimit_interval_ms.patch
fault-injection-fix-typo-in-failcmdsh.patch

