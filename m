Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160364;
	b=1TTMaUD4kzQdmvu5WgfxUeLAeBgs1RgyjiyV39AO9u9nIbBGRZP1qUkxzHcT6RXiGOY0
	 is2o4bDJOKL0md8MPs+s7uHJbJkwHuisbTW7WWwA4Etz0OOKP5ME8kcnfS30VIuihkOF/
	 05KgOMNgvzrzF0lxzvsDJmMZf5tWSDwxtpSCxLkq6mTD26TaYKZAmOHYax74kuh6ytl+U
	 JDkLjG/paEB9229wngquHRRi6zBUExULf25LKn5MPknUh4qxWg/aoVXq5ERaCx6j1mWCI
	 1PIFA/UWwcOvrVBj6Vixzmwuu/sEZ7IkeqAjxn+vDYpyXsHtrohBDuk/5xLHn8mjC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160364;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EWI+9Vqfh2SiXeejGQ2AwcJZZU+N1r9PiAmcf3tOQRA=;
	b=EVZ2iOK2mygFa1HnSX3W/H5eFhmNCjAfH5xsJArwJoxdDwqF9fC12eAUTVeOj+6Ey6Zt
	 XlPpI9VomUrHUgFOOGPQdOhATuX9P6zEdFfrf2rUUMp+yTT3jKCetuZqIpPGObmSBOoPs
	 Ya7Q9SdCvr41EiuBUXtBfXjSrVDE7EOYSzYQKPkeEgFYf6e3C/ehv0NRbolQIkWwG7Rru
	 8SvYOqMkrRmev3qbnsDquOsxpxrk2wmK8ZWp/pUc9Q2vcg3BDn3/VvV3L1aQecIzS57Bs
	 3H9w08y5RbUvd8IHo6kUKWoaO/JZlhTlaLwJX36y4rgxQJE8TFEkj9BKrFgFGt3s1oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="DTPXRPT/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9BA606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 00:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DTPXRPT/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E15A31F000D9;
	Fri, 25 Dec 2026 00:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798160364;
	bh=EWI+9Vqfh2SiXeejGQ2AwcJZZU+N1r9PiAmcf3tOQRA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DTPXRPT/IKe0TfX5kMlacqJojwY+gEWzViWSMuTW9wQlh1iiozS1nnrKVd7TVJCUg
	 TUilxSQsKRV6XydBWdhIssA46ruID8advNOFi0SDF0HKXt67NA1cBwkYpojFlW5/FO
	 w6bkqTepOvl+aCoRgz8/Sl8qrAjfEfi6Tvy9zs9A=
Date: Thu, 24 Dec 2026 16:59:23 -0800
To: mm-commits@vger.kernel.org,stefan.wiehler@nokia.com,leitao@debian.org,
	david@kernel.org,catalin.marinas@arm.com,2024302183046@whu.edu.cn,
	tongweilin@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261222161059.2390225-4-catalin.marinas@arm.com>
References: <20261222161059.2390225-4-catalin.marinas@arm.com>
Subject: + mm-kmemleak-hold-scan_mutex-while-freeing-the-kmemleak-objects.patch added to mm-new branch
Message-Id: <20261225005923.E15A31F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: kmemleak: hold scan_mutex while freeing the kmemleak objects
has been added to the -mm mm-new branch.  Its filename is
     mm-kmemleak-hold-scan_mutex-while-freeing-the-kmemleak-objects.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-kmemleak-hold-scan_mutex-while-freeing-the-kmemleak-objects.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Weilin Tong <tongweilin@linux.alibaba.com>
Subject: mm: kmemleak: hold scan_mutex while freeing the kmemleak objects
Date: Tue, 22 Dec 2026 16:10:54 +0000

If kmemleak is disabled before kmemleak_init() initialises object_cache,
put_object() frees the objects directly rather than via call_rcu() and
mem_pool_free() reuses object->object_list. A /sys/kernel/debug/kmemleak
reader walking object_list while kmemleak_do_cleanup() frees the objects
can end up following mem_pool_free_list.

Keep scan_mutex, also taken by the readers, held until the objects have
been freed.

[catalin.marinas@arm.com: rewrote the commit log and the comment]
Link: https://patch.msgid.link/20261222161059.2390225-4-catalin.marinas@arm.com
Link: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com
Fixes: c5665868183f ("mm: kmemleak: use the memory pool for early allocations")
Signed-off-by: Weilin Tong <tongweilin@linux.alibaba.com>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d77f60bf-0c5d-45b7-9d6d-ed6028762c74
Cc: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Breno Leitao <leitao@debian.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Stefan Wiehler <stefan.wiehler@nokia.com>

 mm/kmemleak.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/kmemleak.c~mm-kmemleak-hold-scan_mutex-while-freeing-the-kmemleak-objects
+++ a/mm/kmemleak.c
@@ -2614,12 +2614,13 @@ static void kmemleak_do_cleanup(struct w
 	 * function.
 	 */
 	WRITE_ONCE(kmemleak_free_enabled, 0);
-	mutex_unlock(&scan_mutex);
 
+	/* scan_mutex prevents the report readers from walking the freed objects */
 	if (!kmemleak_found_leaks)
 		__kmemleak_do_cleanup();
 	else
 		pr_info("Kmemleak disabled without freeing internal data. Reclaim the memory with \"echo clear > /sys/kernel/debug/kmemleak\".\n");
+	mutex_unlock(&scan_mutex);
 }
 
 static DECLARE_WORK(cleanup_work, kmemleak_do_cleanup);
_

Patches currently in -mm which might be from tongweilin@linux.alibaba.com are

mm-kmemleak-hold-scan_mutex-while-freeing-the-kmemleak-objects.patch

