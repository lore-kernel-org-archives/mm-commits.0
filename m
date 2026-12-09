Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836987;
	b=f3PA9fHVLdJ2kd58MGgHrLBOHCDERKlyOg8BtcYhbIRcknpJ5ojBAyfQvdMP+AkE6rig
	 lc0MHgWG1KcP/GpIazEP+/aIecSJ3sOmZvG1r80yXGuANPXyyMsZaA4g0+Nq3mTaOptee
	 DLCLMVGQGFHCFbtz41fXeloVA7O4jKyVbDO5DLBRm9cKtGvU+dpvuVkElC4HI2R+e/RoV
	 mWQmRpJUvM0/111tIGmEmRsYfyX8MfW6u1DpmQO5ZmGUz49hbTS99GgiflRUB43GixqW3
	 f2Lufp20oRFDWaCGCTW/kZsX6q5f4LGtbM/sxMuYuL5ahhtnBaFFZnxRiryTSkrIGzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836987;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Eyqwa1fk7Sd+SJCmz1l7629xLQJiiL+bRTb11Tp+T+8=;
	b=Ib3JlGhnpSS94CoVL43uCzmBdxZRGPtpvVJhzzMLWbtmfuMd/YEiAkwzb1jgR8zwaSlL
	 L1kJlghX6UO9SkBPJ7IRNTIz8RFNYskPCa4dQa3+MTTYwegBmmInhKbG/IUShi6BaLi5z
	 6dJ6NJAZZSnkHZX6B8rv0mqurH5YEIQedrb9IhROne+fJjgG6M6hnfe05TAZ6Zkm8/5Vu
	 zfcXWK2as/Z7270rKWA53nkxg0imvm5CmG0N2l05KiM5zYzpG7GGt0dP5I88mF4STWSEa
	 xg0UAzujcvWviewzzyihsvtenE3TpcYFoVpUs18Q4R82b7noX6t5j88CN/+eJUNzMqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wANJGkuX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6952606A336
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wANJGkuX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A911F0092B;
	Wed,  9 Dec 2026 17:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836987;
	bh=Eyqwa1fk7Sd+SJCmz1l7629xLQJiiL+bRTb11Tp+T+8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wANJGkuXjCIZPeTSogqq0mCYoDRiTRhi07jjIxkwa9Tzpj3+O6EvcJoY6cMM00nzU
	 1pmkfxYchwY/VLkle8y4OpuXkjz4/lDAkTkHjV0Qy6XrJSCbPG9E/o/dT+AwL2mZHP
	 DYB0rHJZXlD6obfkSP3D7aVz0G6C/261WfUAFP3w=
Date: Wed, 09 Dec 2026 09:23:07 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,linux@rasmusvillemoes.dk,
	arjan@linux.intel.com,teczm@foxmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <tencent_58D610F93574D60C9AE734253AF69A528506@qq.com>
References: <tencent_58D610F93574D60C9AE734253AF69A528506@qq.com>
Subject: [merged mm-nonmm-stable] async-use-ktime_us_delta-for-debug-timings.patch removed from -mm tree
Message-Id: <20261209172307.90A911F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: async: use ktime_us_delta() for debug timings
has been removed from the -mm tree.  Its filename was
     async-use-ktime_us_delta-for-debug-timings.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: zhoumin <teczm@foxmail.com>
Subject: async: use ktime_us_delta() for debug timings
Date: Tue, 27 Oct 2026 20:01:12 +0800

Replace microseconds_since() with ktime_us_delta() for accurate
microsecond timings.

Link: https://patch.msgid.link/tencent_58D610F93574D60C9AE734253AF69A528506@qq.com
Fixes: 22a9d645677f ("async: Asynchronous function calls to speed up kernel boot")
Signed-off-by: zhoumin <teczm@foxmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Arjan van de Ven <arjan@linux.intel.com>
Cc: Tejun Heo <tj@kernel.org>
Cc: Rasmus Villemoes <linux@rasmusvillemoes.dk>

 kernel/async.c |   10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

--- a/kernel/async.c~async-use-ktime_us_delta-for-debug-timings
+++ a/kernel/async.c
@@ -80,12 +80,6 @@ static DECLARE_WAIT_QUEUE_HEAD(async_don
 
 static atomic_t entry_count;
 
-static long long microseconds_since(ktime_t start)
-{
-	ktime_t now = ktime_get();
-	return ktime_to_ns(ktime_sub(now, start)) >> 10;
-}
-
 static async_cookie_t lowest_in_progress(struct async_domain *domain)
 {
 	struct async_entry *first = NULL;
@@ -130,7 +124,7 @@ static void async_run_entry_fn(struct wo
 
 	pr_debug("initcall %lli_%pS returned after %lld usecs\n",
 		 (long long)entry->cookie, entry->func,
-		 microseconds_since(calltime));
+		 ktime_us_delta(ktime_get(), calltime));
 
 	/* 2) remove self from the pending queues */
 	spin_lock_irqsave(&async_lock, flags);
@@ -317,7 +311,7 @@ void async_synchronize_cookie_domain(asy
 	wait_event(async_done, lowest_in_progress(domain) >= cookie);
 
 	pr_debug("async_continuing @ %i after %lli usec\n", task_pid_nr(current),
-		 microseconds_since(starttime));
+		 ktime_us_delta(ktime_get(), starttime));
 }
 EXPORT_SYMBOL_GPL(async_synchronize_cookie_domain);
 
_

Patches currently in -mm which might be from teczm@foxmail.com are


