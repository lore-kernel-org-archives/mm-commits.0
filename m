Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160366;
	b=Ifg75TSNv+hq7bxy1SFBrvPV+rD3NE8AKlrUrmEGPURJOOfetRBaUcaCMlyjOfFv8rm6
	 +cu/Oom3kVbCIF9dDhYmf8ukuzZq+5VQmcQ+HlSEQAY5oT3zMonjkgOV8mqcDqyk5gHga
	 4YIEe/6mKH3HvWRnUhh1hnzmCMmuQ+u++MRe3x4UR0A6uyGRTjt1BMaoTtv0vht6SUGQo
	 UFQ1jkxUaTQfSHwPCoJxC2miPe8H1zEEL7kY+DHyF3QeaquK4hTuG6KK9+B2aVEMhFDiJ
	 WJ9e+n1QC9f8sBkVn3YAYqRtDdZHzRVgI4dO74XMfUyXgPRur5hcokvzzhy5C4i9gyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160366;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ttq+uBdYVnvyc8wm8TDDTeUWZDAF6RfPj3tn50ZZPlU=;
	b=t4AIIzqXosNiI8/631RPyy8vcSD5/1wYIGB1ZhsQyRFNPs2l7zp3svt3+aPx8TywOmJz
	 JI0eXnpE5emi6fC1RlLkMgB5buePxX/MX+cLhBHdI42WUKGKVaTa3V3fVCI1GMEXuBhP9
	 KkEucSWOR2DEWRcmJFJWb2VQTPDdCPhbQWFIIxehN3VMD03BlJOcrblsqYaT01+HCE0W8
	 LgMP9lAkNoMMeJZ39as16x6kXeZ9GkFle7Opq9p6tlf0UOTkCQQ41IRN2yFY5uRlbaLrF
	 vC/mhr258u4IvBTd3jCg406cgqU33BuCyFpwMVaA/22uG1+SmwgLkxhTtky8XoqOXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TUlhCsVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D56606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 00:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TUlhCsVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1CA1F000D9;
	Fri, 25 Dec 2026 00:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798160366;
	bh=ttq+uBdYVnvyc8wm8TDDTeUWZDAF6RfPj3tn50ZZPlU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TUlhCsVweA5uNdUlLfKOqF+2iJ7Ej+ltvOM79sRw/ftL2UZCjRbpudLt9h+kqbWDQ
	 /cNqMxlf9Ehy7yp7w+ehpGfxh43OoNy1owjKz/CjawAEpF8QPyYUqwjEh3T3KKT2uV
	 vGRuLVA0WHIZN2J7hUflwKJYcpd9Ut44mAzcmxVU=
Date: Thu, 24 Dec 2026 16:59:25 -0800
To: mm-commits@vger.kernel.org,tongweilin@linux.alibaba.com,
	stefan.wiehler@nokia.com,leitao@debian.org,david@kernel.org,
	2024302183046@whu.edu.cn,catalin.marinas@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261222161059.2390225-5-catalin.marinas@arm.com>
References: <20261222161059.2390225-5-catalin.marinas@arm.com>
Subject: + mm-kmemleak-stop-the-scan-thread-with-scan_mutex-held.patch added to mm-new branch
Message-Id: <20261225005926.2C1CA1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: kmemleak: stop the scan thread with scan_mutex held
has been added to the -mm mm-new branch.  Its filename is
     mm-kmemleak-stop-the-scan-thread-with-scan_mutex-held.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-kmemleak-stop-the-scan-thread-with-scan_mutex-held.patch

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
From: Catalin Marinas <catalin.marinas@arm.com>
Subject: mm: kmemleak: stop the scan thread with scan_mutex held
Date: Tue, 22 Dec 2026 16:10:55 +0000

kmemleak_do_cleanup() stops the scan thread before taking scan_mutex. A
concurrent "scan=off" or "scan=N" write can stop the same thread,
calling kthread_stop() twice on it. The second call can use the
task_struct after its last reference has been dropped. A "scan=on" or
"scan=N" write that passed its kmemleak_enabled check before the disable
can also start a new thread after the old one has been stopped, which
then keeps scanning with free tracking stopped. So can
kmemleak_late_init(), as it checks kmemleak_error before taking
scan_mutex.

Take scan_mutex before stopping the scan thread and do not start a new
one once kmemleak_enabled is cleared. This relies on the scan thread
waiting for scan_mutex interruptibly, see commit "mm: kmemleak: do not
block the scan thread on scan_mutex", otherwise it would deadlock.

Link: https://patch.msgid.link/20261222161059.2390225-5-catalin.marinas@arm.com
Fixes: 5f369f374ba4 ("mm: kmemleak: do not acquire scan_mutex in kmemleak_do_cleanup()")
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c33597ea-2b64-4f63-88e2-d70a5fa0dd28
Cc: Weilin Tong <tongweilin@linux.alibaba.com>
Cc: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Breno Leitao <leitao@debian.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Stefan Wiehler <stefan.wiehler@nokia.com>

 mm/kmemleak.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/mm/kmemleak.c~mm-kmemleak-stop-the-scan-thread-with-scan_mutex-held
+++ a/mm/kmemleak.c
@@ -2289,7 +2289,7 @@ static int kmemleak_scan_thread(void *ar
  */
 static void start_scan_thread(void)
 {
-	if (scan_thread)
+	if (scan_thread || !READ_ONCE(kmemleak_enabled))
 		return;
 	scan_thread = kthread_run(kmemleak_scan_thread, NULL, "kmemleak");
 	if (IS_ERR(scan_thread)) {
@@ -2299,7 +2299,8 @@ static void start_scan_thread(void)
 }
 
 /*
- * Stop the automatic memory scanning thread.
+ * Stop the automatic memory scanning thread. This function must be called
+ * with the scan_mutex held.
  */
 static void stop_scan_thread(void)
 {
@@ -2604,9 +2605,9 @@ static void __kmemleak_do_cleanup(void)
  */
 static void kmemleak_do_cleanup(struct work_struct *work)
 {
+	mutex_lock(&scan_mutex);
 	stop_scan_thread();
 
-	mutex_lock(&scan_mutex);
 	/*
 	 * Once it is made sure that kmemleak_scan has stopped, it is safe to no
 	 * longer track object freeing. Ordering of the scan thread stopping and
_

Patches currently in -mm which might be from catalin.marinas@arm.com are

mm-kmemleak-ignore-the-kasan-tags-when-splitting-an-object.patch
mm-kmemleak-do-not-block-the-scan-thread-on-scan_mutex.patch
mm-kmemleak-stop-the-scan-thread-with-scan_mutex-held.patch
mm-kmemleak-track-partial-frees-until-the-scanning-has-stopped.patch

