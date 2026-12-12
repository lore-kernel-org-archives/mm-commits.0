Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065564;
	b=r6noEJtXb+ON/ggl64s0fWnzsYpqfQjMJQm5MrzVynjavq908hDbaOY38eDXYiir9UNT
	 hQg26gojz+bDBRnGCWawoDKMnTwsW0kwaut1NRHyDehp+t9a7HQv6aDR8YgDlYggTZ88e
	 G9qtf2Wl6yxDESHznXrj7LqQc1sIcMI/UJ5+lh5Cf6s9+pUdv3xMkfDjMsuXHNq91deHr
	 47B8zIb+uWDgc/af1PLb3tD0DluMSek/oc+0xW1qfN0xyxYby4x37POFP9ERZHMstaJIQ
	 KqyHXMwszqUvhVqaXEQ1H3AD2/niefVdB7Kn8x+VWcJIFFrjT1f31Milf/7EvW1Qbww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065564;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=yS2cvFQ2pivSlNpwioQExH+tFv2HGfFlTjgjs8yOFUw=;
	b=uO74LZdI0BamfryIfZ6KL0bFQkNLjipUUL8PTwidBD2KV+9p67tW19qOPQZ2JgHcqakX
	 Ww8uYm57mmo5RdN8A1VTh46JhIcf+eYD0tTZcJ4Js7nCTwJqQnGiyHQyFZRptsWmWev6q
	 a4Z+5a8JCa6+D0DF39n/G6GyycY646GlDC/uAXB1fLUNCPi/K3ckIjrOZh8Aj1iJqO+hX
	 fi3fi7+2Iu0Mkx2YczIpaNwhEzgvRnLf4Na9s6pG4brm802vcb72PfZfH2axRIHbSPbHT
	 4zFIOeI213gXNHOvIQY7eKmTACHQDK6v0CO7YGHp3EYQ/t1SQjTqr9x1e1i19vZBcbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zfXKY7d+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BC1606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zfXKY7d+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D311F00936;
	Sat, 12 Dec 2026 08:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065563;
	bh=yS2cvFQ2pivSlNpwioQExH+tFv2HGfFlTjgjs8yOFUw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zfXKY7d+r5drLGV9DaQY97Erj7nFd8JVso+VY05jcLbymRgU5hRNgLaOnotYwSXLE
	 GIUe+7PLbvjDtChm1Olzt9gOc/qNTF6GK0iYu6nuK4YphSgutOhqVIaJrYCqrOgOho
	 0xrPlHYRFjppGp/1vzNm+mk1D2AYjNVr1yIIaJLk=
Date: Sat, 12 Dec 2026 00:52:43 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-5-senozhatsky@chromium.org>
References: <20261201090703.1040645-5-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-remove-out-label-in-recompress_store.patch removed from -mm tree
Message-Id: <20261212085243.74D311F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: remove out label in recompress_store()
has been removed from the -mm tree.  Its filename was
     zram-remove-out-label-in-recompress_store.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: remove out label in recompress_store()
Date: Tue, 01 Dec 2026 18:06:37 +0900

The only two jumps to the out label in recompress_store() are the
alloc_page() and init_pp_ctl() failure paths.  Return directly on those
two paths instead and simplify the function return path.

Link: https://patch.msgid.link/20261201090703.1040645-5-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zram_drv.c |   18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-remove-out-label-in-recompress_store
+++ a/drivers/block/zram/zram_drv.c
@@ -2609,11 +2609,11 @@ static ssize_t recompress_store(struct d
 	char *args, *param, *val, *algo = NULL;
 	u64 num_recomp_pages = ULLONG_MAX;
 	char *kbuf __free(kfree) = NULL;
-	struct zram_pp_ctl *ctl = NULL;
+	struct zram_pp_ctl *ctl;
 	s32 prio = ZRAM_SECONDARY_COMP;
 	u32 mode = 0, threshold = 0;
 	struct zram_pp_slot *pps;
-	struct page *page = NULL;
+	struct page *page;
 	bool prio_param = false;
 	ssize_t ret;
 
@@ -2704,15 +2704,13 @@ static ssize_t recompress_store(struct d
 		return -EINVAL;
 
 	page = alloc_page(GFP_KERNEL);
-	if (!page) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!page)
+		return -ENOMEM;
 
 	ctl = init_pp_ctl();
 	if (!ctl) {
-		ret = -ENOMEM;
-		goto out;
+		__free_page(page);
+		return -ENOMEM;
 	}
 
 	scan_slots_for_recompress(zram, mode, prio, ctl);
@@ -2742,9 +2740,7 @@ next:
 		cond_resched();
 	}
 
-out:
-	if (page)
-		__free_page(page);
+	__free_page(page);
 	release_pp_ctl(zram, ctl);
 	return ret;
 }
_

Patches currently in -mm which might be from senozhatsky@chromium.org are


