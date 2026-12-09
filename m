Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836997;
	b=OBIXiinr58ke7Bugdf8bAL3CKzaZtQuwYLq2Skxi67ijG6X6i0XomT2FZNS9yNhUIxAb
	 GN0E9FUYwzOcr7J5z59lXb7GV2ToZGd8Roj4zg5VK1nJdCo3x18PrJT9ggMgEnV0gkY1A
	 fvJRTFlEaCitZODRY4GQ2gPOv1FpxKD8qz4Dgx5a5gVQjrrcHBPTVnouBJw6dM9mh5+ZO
	 37TiI9tUpQXFCaNoPsLnqR37kAp+0I8Hkukd97bjMD2uTCoHylTpknF4VBLHH/Ec90JUM
	 vN+4RgNH570NziRqXhJ3ETZ/5uk418X+GIwgopWa8I4vb28T8gAuDWGe4TncfibeEfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836997;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MnOmGI2EWEVcOLopKJl0DwramuZxxBupmdwO7JbL7zw=;
	b=TnUi0niDNZfYCe1NcfVbhXmLc3CnPA5vdvhUggk/jZdbziU5XR8wdr1Psnd5qWGPqAyU
	 mP3NpoV9ND/OjpR5aG7GdMzKU7ax41jTBzbSliPw7cc7k+zLRaTyH4AHZgXcVRUWmwG65
	 iuq2fgAboTg8h5muC76goj/I6eonwm5PJWZ0GvlN8nZmM4Vmz0ddZJWwaSuH3S6BNHTYD
	 RZ9lxSXYanEK9w4YTu43tY0NBArNZ1dB27lj4AOwHC/a5QcfR1UWnVk/e0lht2aZeZrAU
	 h8bCARI0zR8TSDYa98FiOCaXveiBroP2s/dhvsSoOuvO6nODNwEbXRt7NNvTZCG8RCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QjMHC2fd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F291E606A33B
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QjMHC2fd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A051F0092B;
	Wed,  9 Dec 2026 17:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836996;
	bh=MnOmGI2EWEVcOLopKJl0DwramuZxxBupmdwO7JbL7zw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=QjMHC2fdao7F6uqPDvswR8VU4Vhn7b0MpCVJ4zuJN88rKrQGbw3JgMDl8SEiC0vUr
	 Wv+UT+19nd0EDFFstqOMHrtA0wGwmvtK20EEo+813dgo+S6IqRZ6iIiRWIjtfMEJmN
	 OJrwU1v/op+X4yrkr3BZ051vpecD7qmWtIfBDht0=
Date: Wed, 09 Dec 2026 09:23:16 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,ryabinin.a.a@gmail.com,
	pmladek@suse.com,john.ogness@linutronix.de,glider@google.com,
	elver@google.com,dvyukov@google.com,andreyknvl@gmail.com,leitao@debian.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103-stackdepot-full-warn-v1-1-41f1fc651b64@debian.org>
References: <20261103-stackdepot-full-warn-v1-1-41f1fc651b64@debian.org>
Subject: [merged mm-nonmm-stable] stackdepot-dont-warn-when-the-depot-runs-out-of-pools.patch removed from -mm tree
Message-Id: <20261209172316.A2A051F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: stackdepot: don't WARN when the depot runs out of pools
has been removed from the -mm tree.  Its filename was
     stackdepot-dont-warn-when-the-depot-runs-out-of-pools.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Breno Leitao <leitao@debian.org>
Subject: stackdepot: don't WARN when the depot runs out of pools
Date: Tue, 03 Nov 2026 03:01:24 -0800

depot_init_pool() emits WARN_ONCE() when the depot runs out of pools.  It
runs with the raw pool_lock held and IRQs disabled, and
stack_depot_save_flags() wraps that section in printk_deferred_enter() so
that it does not print to the consoles with the lock held.

That deferral only applies to legacy consoles.  ON nbcon WARN() puts the
CPU in emergency mode, and in emergency mode printk() flushes all pending
records to the nbcon consoles from the calling context.  With a slow
serial console (pl011 is an nbcon console) and a backlog of messages, that
flush can outlast the hard lockup threshold, all of it with pool_lock held
and IRQs disabled, while every other CPU that needs to save a new stack
trace spins on pool_lock.

This was hit on an arm64 host running a KASAN and kmemleak enabled
linux-next kernel under stress-ng:

   Stack depot reached limit capacity
   WARNING: lib/stackdepot.c:302 at stack_depot_save_flags+0x6b0/0x6b8, CPU#56: stress-ng-dev/3466160
   smp: csd: Detected non-responsive CSD lock (#1) on CPU#66, waiting 5000000030 ns for CPU#19 do_nothing+0x0/0x18(0x0).
   smp: csd: Detected non-responsive CSD lock (#2) on CPU#4, waiting 5000000030 ns for CPU#61 ipi_mb+0x0/0x18(0x0).
   watchdog: CPU53: Watchdog detected hard LOCKUP on cpu 54
   Kernel panic - not syncing: Hard LOCKUP

The rest of the WARN splat never made it to the log: CPU 56 was still
flushing the console backlog from the "WARNING:" line when the hard lockup
detector fired.

Running out of depot space is an expected condition under heavy debug
load, not a kernel bug, so report it with pr_warn_once() instead.

At normal priority the nbcon consoles are printed by the printer threads,
and the legacy consoles honour printk_deferred.

This also keeps a full depot from crashing machines running with
panic_on_warn.

Link: https://patch.msgid.link/20261103-stackdepot-full-warn-v1-1-41f1fc651b64@debian.org
Fixes: cd11016e5f52 ("mm, kasan: stackdepot implementation. Enable stackdepot for SLAB")
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Petr Mladek <pmladek@suse.com>
Reviewed-by: John Ogness <john.ogness@linutronix.de>
Reviewed-by: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>
Cc: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Andrey Konovalov <andreyknvl@gmail.com>
Cc: Dmitry Vyukov <dvyukov@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>

 lib/stackdepot.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/lib/stackdepot.c~stackdepot-dont-warn-when-the-depot-runs-out-of-pools
+++ a/lib/stackdepot.c
@@ -299,7 +299,7 @@ static bool depot_init_pool(void **preal
 		/* Bail out if we reached the pool limit. */
 		WARN_ON_ONCE(pools_num > stack_max_pools); /* should never happen */
 		WARN_ON_ONCE(!new_pool); /* to avoid unnecessary pre-allocation */
-		WARN_ONCE(1, "Stack depot reached limit capacity");
+		pr_warn_once("Stack depot reached limit capacity\n");
 		return false;
 	}
 
_

Patches currently in -mm which might be from leitao@debian.org are

mm-kmemleak-drop-kmemleak_lock-in-scan_block-when-it-is-contended.patch
reboot-halt-when-power-off-fails.patch

