Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946205;
	b=IXUs1oP0x3T8J4UxfRLC6WHT66t73Ua9j0N4wtuSfffD2Fwy0FHb7H8f1OoE1j2n+fao
	 rZ2l4qBpchh7zIUL8w6Zo7Ae3eSI6lHognkW5Fc9D6dpjevVXeOwJSyWvpNDGEBE0b494
	 aYwJv0iFFtA+heFaQPtwOdUQee4I15SH/cxm96mwh1MFPPbfUJ45lrZhUfbn/Ywq69prW
	 ukpgJosuhijQPx5i2fYDYHuuivWzZPg9XpU7gV21nbDjjc6MEMpIjQzDPMu4s9H1McvRw
	 XcacD45Qvxvwjkzv3PsVbcpKQUTJmFpVPrglefULf4wl0inknIwad28s/cSWB/FMtQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946205;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=h9raYfeHb4inGjsP8tFGuwPd+Kjc9jm/c8b+FFBx/8k=;
	b=t6dpNG9rKlbHj1Lr1cOVuGg0MhSlUTwxutiU7YL/f5x7qRS6mYjbGs+ACg5e93CRbL99
	 qvybefKbsR7R0y6Q8MoNKCSYL9bzqcajuovJZXG1tSUvmz1pDtigPTO84d0CVquYe2zJ1
	 xiWx0tE9m8ZHzfZ2ZZW64vRa/7r4jGEyfoWq+V9BGvhzgZl45e3xIZjlsbeVsHEbyb2F2
	 jxA0GsTRLIdRRD0KE64NRIDWK1bC8/Ddnp0HUb7juzyNzXxfPYtkUEG8MayT8HUYRMGNh
	 yTn5A4PR/fdJLkCx0bbtbSqhMMv3RKdxIcqtByCFUhyxR7H1OCZ/TmlVuV2hIsJ5OTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yHT2j8b+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA6B606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yHT2j8b+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D851F00936;
	Thu, 10 Dec 2026 23:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946205;
	bh=h9raYfeHb4inGjsP8tFGuwPd+Kjc9jm/c8b+FFBx/8k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yHT2j8b+l8iJz9JCseGJ0OcPWP2Q0rEulhmTArsttoL0P6/30b5hlW72vFT526lTL
	 DZpkB3ykCw86KVx0pu0RpLDKVxyld6eePKE70AYdk2sIlGXzErYErt9mHuCu6RHkUl
	 e3qAUunyoK9jEuuC5FYyYUYkrJp5kJ3V5u0cgByg=
Date: Thu, 10 Dec 2026 15:43:24 -0800
To: mm-commits@vger.kernel.org,vasily.averin@linux.dev,shakeel.butt@linux.dev,
	mkoutny@suse.com,mhocko@suse.com,manfred@colorfullife.com,legion@kernel.org,
	hannes@cmpxchg.org,ebiederm@xmission.com,dave@stgolabs.net,alx@kernel.org,
	x-professor@outlook.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <6d795eecfd0beb666251e6bc03ef9fd135386362.1793250194.git.x-professor@outlook.com>
References: <6d795eecfd0beb666251e6bc03ef9fd135386362.1793250194.git.x-professor@outlook.com>
Subject: [merged mm-nonmm-stable] ipc-sem-remove-obsolete-semopm-fragmentation-warning.patch removed from -mm tree
Message-Id: <20261210234325.24D851F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc/sem: remove obsolete SEMOPM fragmentation warning
has been removed from the -mm tree.  Its filename was
     ipc-sem-remove-obsolete-semopm-fragmentation-warning.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Yingjie Wang <x-professor@outlook.com>
Subject: ipc/sem: remove obsolete SEMOPM fragmentation warning
Date: Thu, 29 Oct 2026 05:03:28 +0000

The UAPI comment advises keeping SEMOPM at or below 1000 because a larger
operation array may fail due to physical memory fragmentation.

Commit e4243b8062c1 ("ipc/sem: play nicer with large nsops allocations")
changed the operation array to kvmalloc() specifically to support larger
configured limits, with vmalloc fallback when a physically contiguous
allocation is unavailable.

Replace the obsolete warning with a description of the compiled-in
default and the runtime sysctl.

Link: https://patch.msgid.link/6d795eecfd0beb666251e6bc03ef9fd135386362.1793250194.git.x-professor@outlook.com
Signed-off-by: Yingjie Wang <x-professor@outlook.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Manfred Spraul <manfred@colorfullife.com>
Cc: Alexey Gladkov <legion@kernel.org>
Cc: Eric W. Biederman <ebiederm@xmission.com>
Cc: Vasily Averin <vasily.averin@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Alejandro Colomar <alx@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>

 include/uapi/linux/sem.h |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/include/uapi/linux/sem.h~ipc-sem-remove-obsolete-semopm-fragmentation-warning
+++ a/include/uapi/linux/sem.h
@@ -71,16 +71,15 @@ struct  seminfo {
  * The values has been chosen to be larger than necessary for any
  * known configuration.
  *
- * SEMOPM should not be increased beyond 1000, otherwise there is the
- * risk that semop()/semtimedop() fails due to kernel memory fragmentation when
- * allocating the sop array.
+ * SEMOPM is the default maximum number of operations per semop() call. The
+ * runtime limit can be changed through /proc/sys/kernel/sem.
  */
 
 
 #define SEMMNI  32000           /* <= IPCMNI  max # of semaphore identifiers */
 #define SEMMSL  32000           /* <= INT_MAX max num of semaphores per id */
 #define SEMMNS  (SEMMNI*SEMMSL) /* <= INT_MAX max # of semaphores in system */
-#define SEMOPM  500	        /* <= 1 000 max num of ops per semop call */
+#define SEMOPM  500	        /* <= INT_MAX max num of ops per semop call */
 #define SEMVMX  32767           /* <= 32767 semaphore maximum value */
 #define SEMAEM  SEMVMX          /* adjust on exit max value */
 
_

Patches currently in -mm which might be from x-professor@outlook.com are


