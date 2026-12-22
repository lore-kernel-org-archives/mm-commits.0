Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960524;
	b=bzkEeKE2KWU9ayQ5WgeMmrfX1RZlZUhxK95VEMl7rCeMkeXCwDccGINDLBZh7v9P2BKp
	 b5mht6ovxyT8PxIUtRUY5oho9L1jnR4uYrNbkrXL4ncB2wNuZMeU0uRWUbt/+a/Ox6ZMr
	 sE+4OcwCImiHdS/oHWsATUsDfF4UM5/qQ3avHZhAPA0hkUunlcah9G9JnNuRUvhsljlG3
	 /vkXV82Y8l54zKezuOhBBTgwGGjqivQEKPq/rgG8TphnWkKAAA4hoAHMs09+iF9QW/gdU
	 sBUYP0mFgIdJzCVBIXJogFFL74GIdcI5NuDa0YWX797M7+AY9omPhAIfxYZgBG0Xi9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/C/oLYcsJSTaLFrymAHc64ti8RyU4rrzpQeoKXL354E=;
	b=oKFtpWE+QsGZ26bW4Gk+5XA89Ay1xSiNC8UALO1b7lOkY75Yb+CDd9ZMzx7AOfF7rh+d
	 akBNF0fPjLV5MCYqp3PN62Qa7TJDBCEGTEEtCUZE6//d3NiqFqWE9MALNp/bn37EGHJbR
	 AS2V0kct9TihuFKvvzi+QDeiu5l6W0FZB9BV9EtQhH4Om14ULjp/JCaEUSxNdACr7im3V
	 KRGhTZCjG00gIMCB8Lzi93Y3b6zyoIOnZBaR11ievgH+grHdp/eHhp58ttWF0VPGnsxSO
	 Gas3jq/nucsilBlp/YYzHT9CkxIPDdU4CXcW8AAfJZdQKtCf/4aa2K0QZuvs0h+v0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=colorfullife.com;
	spf=pass smtp.mailfrom=colorfullife.com;
	dkim=pass header.d=colorfullife-com.20260707.gappssmtp.com header.i=@colorfullife-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KzseWE76;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18415606A338
	for <mm-commits@vger.kernel.org>; Tue, 22 Dec 2026 17:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18415606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=colorfullife.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=colorfullife.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=colorfullife-com.20260707.gappssmtp.com header.i=@colorfullife-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KzseWE76
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so685326f8f.1
        for <mm-commits@vger.kernel.org>; Tue, 22 Dec 2026 09:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=colorfullife-com.20260707.gappssmtp.com; s=20260707; t=1797960522; x=1798565322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/C/oLYcsJSTaLFrymAHc64ti8RyU4rrzpQeoKXL354E=;
        b=KzseWE76fl9CR7eubAs6JkNB5Lxabe52NBdL1rY8emuKvtuu1KYQ+rWoU8Y2clKrZ5
         Mc9y0fHEwcvemXKUf9N55+2pGpYWu+0+KQtNaPM9my3RVZIrUxlD95Z8i23vevKfb46e
         iZ0wdnx9tl0hBDs7USG9WNJ3UnGBpXuGV4Fg94IWOL5DAFfFBnFcPjgPiv+NGoE3EqTg
         QOm1YVM37Da4j+5xKbm4yohvpU0I06Ydvi78ZmgjLEyO+djnrora2w+yXg3ajLQvSR2Z
         adjM/lycWccyoZIhmAf2uMTsYgBM7anqS42RbzW/e9eRa3//u5/y9dn6n8mWTr0TELh3
         c/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960522; x=1798565322;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C/oLYcsJSTaLFrymAHc64ti8RyU4rrzpQeoKXL354E=;
        b=2UyFZ1DuAK4UcBH9FT34/9tNZVMT6o00Ayjv6gMFIpitafkyQO+AcPEyMpJfDSl/6V
         rgaL/5Wa+3pY3egQfHWU6Bcte8WpkGRao6zSz1aoH4DESMJmBb6M+ZHWEEISmBAt0llf
         tqQ3wIluhBxwYLl+rTcOggWFWAEuzXkgHee2RdZWfNdW5DIm+9A9V97OsNk4a63y+yfB
         U6kjgLXFu9LlS5+LhhOFNeqBLeaxI0ozJfzpUnjCiReJEEfocaRnDwHurEFKwVTZty3Z
         8HutTp6HVpmjYPidJkRElGeSDQzQCG/F963azSEiqJV0cxzBycxVXuALADapFTFQGi0a
         mx4g==
X-Forwarded-Encrypted: i=1; AL+hErF1cwXhNx/xcBZf3eHeBJDYj64Aydz8d45Tv3vQ+i+WWg5/s6E53Exlfwg8T9OWFvcRF4EWOKpyBnoc@vger.kernel.org
X-Gm-Message-State: AB4q+uFktuL9NDi0+9YsgEDrihDIYcE6ZQtro+uZPZgCvbPkrLPsZBZM
	JeQhGhnqdhxvmHFvKEZNnBVvcPUHCIemI2Rlj1ySU5eySwNB4ZfFw9MtirWHhTBwLw==
X-Gm-Gg: AZFdTZenQDNU0erHTb6I2a5tZvLx8a412Tt8iM4E2Xw5gI0F72xZPxEcNsiS/dDT84o
	VDJW6HuKIrIrKloZRUFcfOxl1GKD7KwTZ+Peml84g5YTp1AQCUMnt242l6Cl7gDYnGyasz29U4C
	xVVpHlGsgtGWKIXDSGb14m2d+8vUX8b83H4NdfhUAnWBkOQSUMMJ1Qplfz7bfJ+ega/5xSAZlOt
	6u8a/mw4lsEkdPP7upzDWPPNvOhy8UZjSJTDGW+3cRII6CszAzLWH8fzBLZlRgYJPLDO71kmlst
	0wnVH2gAQ1QTD1SUX5AMhqKuAA1Rg95YaCBIcpY3BsE9YIkSzCkrpqPkIXGfoquuTCriIB160cZ
	qfdduEZfx/CZy8vPVaCR1UBuSm8bhiO93lGaMfHCrAdgQx0Jy7rc6xbm30BsMVIjCZwNw146KSO
	w0WDAbIiWWqDQCtEX8J6L9QBuYzxVpMFHh9yDTsc69icWBz9srwS8qMHAFXdhkbfP0HG1vPDe9S
	orQemUEcYC7M8L4+k0p08rZGQJLwbFdp8YbgDp1o9PDr+fzZ7exZdSXP+VxurP7ovaHGJs6EU3w
	Kj2fwi3FmVPSv+ZwmQ7X4Y83fzvnLFPDC2ZYWHM1T740GxbD5XECIahEBbKFjRXHr3AobaOWb1l
	ksP9afNYtKhb9P7PfnCglXm0IyGm3mt8OhUYlHRswe3InRp2XPXdANDPHCUwdRxJdAGW2UR657f
	zH+wT4hUEQ
X-Received: by 2002:a05:6000:2384:b0:4ef:fae8:75bd with SMTP id ffacd0b85a97d-4effbcc95e7mr5205941f8f.34.1797960522339;
        Tue, 22 Dec 2026 09:28:42 -0800 (PST)
Received: from ?IPV6:2003:d9:9745:dd00:32e7:efda:cf2f:cb3? (p200300d99745dd0032e7efdacf2f0cb3.dip0.t-ipconnect.de. [2003:d9:9745:dd00:32e7:efda:cf2f:cb3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm24546451f8f.50.2026.12.22.09.28.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:28:40 -0800 (PST)
Message-ID: <29a61fbf-9dde-4f2f-a9db-f0cf2352a31c@colorfullife.com>
Date: Tue, 22 Dec 2026 19:26:12 +0100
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
Subject: Re: + ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch
 added to mm-nonmm-unstable branch
To: Andrew Morton <akpm@linux-foundation.org>, mm-commits@vger.kernel.org,
 x-professor@outlook.com, stable@vger.kernel.org, legion@kernel.org,
 inanna@recursion.wtf, ebiederm@xmission.com, dave@stgolabs.net
References: <20261218204400.5FD1E1F00AE8@smtp.kernel.org>
Content-Language: en-US
From: Manfred Spraul <manfred@colorfullife.com>
In-Reply-To: <20261218204400.5FD1E1F00AE8@smtp.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 9:43 PM, Andrew Morton wrote:
> The patch titled
>       Subject: ipc/sem: scan a raised semaphore's waiters once per semop()
> has been added to the -mm mm-nonmm-unstable branch.  Its filename is
>       ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch
>
> This patch will shortly appear at
>       https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch
>
> This patch will later appear in the mm-nonmm-unstable branch at
>      git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
>
> Before you just go and hit "reply", please:
>     a) Consider who else should be cc'ed
>     b) Prefer to cc a suitable mailing list as well
>     c) Ideally: find the original patch on the mailing list and do a
>        reply-to-all to that, adding suitable additional cc's
>
> *** Remember to use Documentation/process/submit-checklist.rst when testing your code ***
>
> The -mm tree is included into linux-next via various
> branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
> and is updated there most days
>
> ------------------------------------------------------
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: ipc/sem: scan a raised semaphore's waiters once per semop()
> Date: Thu, 17 Dec 2026 14:40:00 -0800
>
> A user can make one semop() call hold a semaphore set's lock, with
> preemption disabled, for many seconds.  With 2000 tasks sleeping on one
> semaphore, a semop() of 100000 operations on that semaphore (a 600kB
> array) spent 12.2 seconds in update_queue() on a 64-CPU x86_64 KVM guest.
> A task doing semop() on another semaphore of the same set was held up for
> the same 12.2 seconds.  With this patch that semop() takes 1.3ms.  In a
> slower emulated guest, 300000 operations ran for 59 seconds and the
> kernel reported
>
> 	watchdog: BUG: soft lockup - CPU#2 stuck for 26s! [semtest:67]
>
> The user has to be root in a user namespace which owns an IPC namespace.
> Where unprivileged user namespaces are allowed, any local user gets that
> with "unshare -Ur -i", and rootless container tools set things up the same
> way.  Ubuntu's default AppArmor policy lets only selected programs create
> user namespaces, so there it takes one of those programs.
>
> After a semop() which changed the set, do_smart_update() calls
> update_queue() for each operation which raised a semaphore, and
> update_queue() walks all the tasks which sleep on that semaphore.  If many
> operations name the same semaphore, only the first walk can wake anything:
> the tasks on a semaphore's own queue wait to decrement that semaphore and
> nothing else, so nothing raises it in between.  With N such operations and
> W sleepers that is N * W calls to perform_atomic_semop() under sem_lock().
>
> N is limited by SEMOPM in kernel.sem, 500 by default.  But since
> commit 50ec499b9a43 ("sysctl: allow change system v ipc sysctls inside
> ipc namespace") the owner of an IPC namespace can raise SEMOPM as far as
> INT_MAX.
>
> Mark a semaphore when do_smart_update() has scanned its queue, skip it for
> the rest of that semop() and clear the marks afterwards.  The mark fits a
> hole in struct sem, which stays at 64 bytes on x86_64.  Like semval, it is
> only touched under the semaphore's lock or the array lock.
>
> The cost is the second loop, which clears the marks: a large semop() on
> distinct semaphores, which never rescanned anything, is 5 to 12% slower,
> about 1ns per operation.  Small semop() calls are unaffected.
>
> perform_atomic_semop() and do_smart_wakeup_zero() still look at each
> operation with the lock held, so the hold time remains linear in SEMOPM.
>
> Fixes: 50ec499b9a43 ("sysctl: allow change system v ipc sysctls inside ipc namespace")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Inanna Malick <inanna@recursion.wtf>
> Reviewed-by: Inanna Malick <inanna@recursion.wtf>
> Tested-by: Inanna Malick <inanna@recursion.wtf>
> Cc: Alexey Gladkov <legion@kernel.org>
> Cc: Davidlohr Bueso <dave@stgolabs.net>
> Cc: Eric W. Biederman <ebiederm@xmission.com>
> Cc: Manfred Spraul <manfred@colorfullife.com>

Reviewed-by: Manfred Spraul <manfred@colorfullife.com>

> Cc: Yingjie Wang <x-professor@outlook.com>
> Cc: <stable@vger.kernel.org>
> ---
> Tested on a 64-CPU x86_64 KVM guest, CPUs pinned, host governor
> "performance".  Before and after, one .config.  Median (range):
>
>                                       before                after
>    semop() of nsops ops alternately +1 and -1 on one semaphore
>    with W sleepers, ms per semop():
>      W=1000 nsops=10000         198 (183-203)        0.19 (0.19-0.23)
>      W=2000 nsops=100000      12199 (11719-12462)    1.3 (1.1-1.4)
>    semop() of nsops raises then lowers on distinct semaphores of a
>    set of nsems, no sleepers, us per semop():
>      nsems=32000 nsops=64      0.76 (0.74-0.79)     0.80 (0.79-0.84)
>      nsems=32000 nsops=600     5.49 (5.41-5.54)     6.09 (5.90-6.13)
>      nsems=32000 nsops=32000    279 (278-280)        312 (310-313)
>      nsems=64 nsops=64         0.74 (0.74-0.75)     0.78 (0.78-0.80)
>    stress-ng --sem-sysv 64, ops/s:
>                               39371 (39305-39775)  39313 (39103-39702)
>
> A task doing semop() on another semaphore of the set waited as long as
> the large semop() took.  Cycle counts follow the times.

The change is good, and obviously improves the efficiency for this case.

The actual issue is that sem uses a spinlock, instead of a 
semaphore/mutex. I'm a bit afraid that a worst case 
(decrease/wait-for-zero/increase mixture) operation will remain slow.

Spinlocks were used, because usually the operation is short. And at that 
time, there was no opportunistic spinning lock.

What would be the effort to switch to a mutex?

The current syscall entry is something like:

- rcu_read_lock()

- idr_find()

- spin_lock().

- if (deleted) -> spin_unlock and fail the call.

New might be: (slow path. Obviously, a fast path with mutex_trylock 
before the getref could be possible)

- rcu_read_lock()

- idr_find()

- getref

- rcu_read_unlock()

- mutex_lock()

- if (deleted) {mutex_unlock(); putref(); fail the call}.

the putref would have to handle the put to zero, i.e. every caller must 
suddenly think about cleanup.

I'm not sure if this will result in a huge amount of added code.

And at least for the per-semaphore locks, we would need either a fast 
path with mutex_trylock(), or a mixed implementation, with the global 
ipc_perm.lock as a semaphore and sems[].lock as a spinlock. Otherwise we 
would lose the scalability due to trashing the refcount,

And perhaps the size of the mutex (if it isn't free due to cache line 
alignment).

> Wakeups, on a KASAN, lockdep and slab_debug kernel, checked against a
> model of the SysV rules (who wakes, who stays asleep, final values,
> GETNCNT and GETZCNT, EIDRM at IPC_RMID): 13 fixed cases (up to 3000
> operations on one semaphore with 24 sleepers, raises first or last, 600
> distinct semaphores with duplicates, wait-for-zero sleepers, a semop()
> failing at its last operation with EAGAIN, ERANGE and EFBIG, SEM_UNDO
> exits, SETVAL, SETALL, a large semop() which sleeps) and 1200 random ones,
> all correct.  60 seconds of 256 tasks mixing large semop() with SETVAL,
> SETALL, IPC_RMID, undo exits and timed sleepers: no warning.
>
>   ipc/sem.c |   12 +++++++++++-
>   1 file changed, 11 insertions(+), 1 deletion(-)
>
> --- a/ipc/sem.c~ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop
> +++ a/ipc/sem.c
> @@ -103,6 +103,7 @@ struct sem {
>   	 */
>   	struct pid *sempid;
>   	spinlock_t	lock;	/* spinlock for fine-grained semtimedop */
> +	bool		scanned; /* do_smart_update() did update_queue() */
>   	struct list_head pending_alter; /* pending single-sop operations */
>   					/* that alter the semaphore */
>   	struct list_head pending_const; /* pending single-sop operations */
> @@ -1073,13 +1074,22 @@ static void do_smart_update(struct sem_a
>   			 *   semaphore ops won't be able to run: If the
>   			 *   previous value was too small, then the new
>   			 *   value will be too small, too.
> +			 *
> +			 * Scan each of them once, however many operations
> +			 * name it: a rescan cannot wake anyone, and it
> +			 * walks all the sleepers with the array locked.
>   			 */
>   			for (i = 0; i < nsops; i++) {
> -				if (sops[i].sem_op > 0) {
> +				struct sem *sem = &sma->sems[sops[i].sem_num];
> +
> +				if (sops[i].sem_op > 0 && !sem->scanned) {
> +					sem->scanned = true;
>   					otime |= update_queue(sma,
>   							      sops[i].sem_num, wake_q);
>   				}
>   			}
> +			for (i = 0; i < nsops; i++)
> +				sma->sems[sops[i].sem_num].scanned = false;
>   		}
>   	}
>   	if (otime)
> _
>
> Patches currently in -mm which might be from akpm@linux-foundation.org are
>
> userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
> userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
> userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
> userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
> selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
> lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
> mm-kasan-dont-ignore-allocation-failures-when-adding-the-zero-shadow.patch
> mm-huge_memory-dont-try-order-1-splits-of-anonymous-folios-from-debugfs.patch
> mm-huge_memory-dont-try-unsupported-splits-of-swap-cache-folios-from-debugfs.patch
> mm-ksm-keep-a-full-migrated-ksm-folios-rmap_items-on-its-stable-node.patch
> mm-ksm-keep-a-migrated-ksm-folios-rmap_items-when-the-chain-allocation-fails.patch
> lib-test_hmm-dont-call-memremap_pages-under-mmap_lock.patch
> lib-test_hmm-take-migration_lock-when-evicting-device-pages-on-close.patch
> lib-test_hmm-fix-null-dereference-when-a-thp-migration-runs-out-of-device-pages.patch
> selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix.patch
> afs-do-not-put-error-pointer-after-address-lookup-failure.patch
> ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch
> loongarch-avoid-elf32-relocation-overflow-in-debug-builds.patch
> drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch


