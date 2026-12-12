Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065528;
	b=R+iCJMousa2m4ntrCNt5J436ZtjoRdCV2sIx90rdyWz99bdMhtY8GBUQDGzORliVvO4r
	 l63v90qz9ZBjKrwMCxw4WbpoEbECeXYBsGkFqnSA/Ng5WUjwzqD7VDRx+F7sguNl1E/Qk
	 p9riX66hHFVnPLCmlTnWZybeVeR00hkuzca8JM+pKqwxZvTgSzgNl/IIvyxQwQoWCmkyp
	 4DH8IvfmYV/t/ZowtBPGr8BXVIDZ2DE2fi9KwO9JWCtB8btnNDYcktNMl9LZBo9wr7s8g
	 +ZvA/IUmElr/uahWSOu2QvUEYdR23C+23fNnxrH+OGiiWBQKAVbAzp3ScXFJZ6WBMfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065528;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ubn0nojMEwsGA4vPmg6GEJYxpREhu4BBHLZp6wvXjfE=;
	b=OYiC7FIJ1OtNShdvjvoIKYoJcK8ibtNidJFQeAdjgMClVZvdfk8pIGx2oammVwZefa7h
	 kOW2R3ukpwZ8Z/V7VCczPnz5ZjopyQVgr7BGf78Fsy39NGV9pCWCs44vAklZlsiGxzeps
	 sIme8vhAcjz0bS/cPoA5dFuaeI92xchdq1ZqPPP/1JrbNcX57KzsWEQWFAOmJRx1tgrUv
	 ey1FaS8chBIu3zm4Laos4QfLyqXbhZ3Awhsy7Tz0BFqrTPDpxSJKWRL+MC815p361x+2t
	 K/ya6L/0S/r1e+ZVnix5Dc39t10vu49qpDmb+viQiUnlIIxeQ6ghW24XPuS5hlCy6ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FKkGSMg4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC670606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FKkGSMg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EAE1F00936;
	Sat, 12 Dec 2026 08:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065528;
	bh=Ubn0nojMEwsGA4vPmg6GEJYxpREhu4BBHLZp6wvXjfE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=FKkGSMg4nWgpkLcauoT8xxXxjpxfMAHCAD22JLG1kLcEhmnRDFbEpjJe67smfZt/X
	 30PnpDP4MO/q5Gd0EtIkJGKypvObUaTg818Y6sxz/QulV0veLYsf0PMZyZxpZYz/Wt
	 Y+V7VRQf+S5LtTIgutgRK3vmeVa+VWHDyY375Vgc=
Date: Sat, 12 Dec 2026 00:52:08 -0800
To: mm-commits@vger.kernel.org,minchan@kernel.org,alx@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261126014518.1318583-1-senozhatsky@chromium.org>
References: <20261126014518.1318583-1-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-do-not-modify-cont-sysfs-store-buffers.patch removed from -mm tree
Message-Id: <20261212085208.75EAE1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: do not modify cont sysfs store buffers
has been removed from the -mm tree.  Its filename was
     zram-do-not-modify-cont-sysfs-store-buffers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: do not modify cont sysfs store buffers
Date: Thu, 26 Nov 2026 10:45:07 +0900

zram sysfs handlers that accept key=value arguments (e.g. 
algorithm_params_store(), etc.) pass their const char *buf parameter
through skip_spaces(), discarding const, and then mutate it in-place via
next_arg().  This is not dangerous per se because kernfs_fop_write_iter()
passes a temp copy of user string to zram, however it is still probably
worth fixing, just for the sake of correctness.

Allocate a temp non-const buffer for args tokenisation.

Link: https://patch.msgid.link/20261126014518.1318583-1-senozhatsky@chromium.org
Link: https://lore.kernel.org/all/awcpkJD6K1xtx_Pe@devuan/
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Alejandro Colomar <alx@kernel.org>
Reviewed-by: Alejandro Colomar <alx@kernel.org>
Cc: Minchan Kim <minchan@kernel.org>

 drivers/block/zram/zram_drv.c |   28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-do-not-modify-cont-sysfs-store-buffers
+++ a/drivers/block/zram/zram_drv.c
@@ -1294,10 +1294,15 @@ static ssize_t writeback_store(struct de
 	unsigned long lo = 0, hi;
 	struct zram_pp_ctl *pp_ctl = NULL;
 	struct zram_wb_ctl *wb_ctl = NULL;
+	char *kbuf __free(kfree) = NULL;
 	char *args, *param, *val;
 	ssize_t ret = len;
 	int err, mode = 0;
 
+	kbuf = kstrndup(buf, len, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
 	guard(rwsem_write)(&zram->dev_lock);
 	if (!init_done(zram))
 		return -EINVAL;
@@ -1318,7 +1323,7 @@ static ssize_t writeback_store(struct de
 		goto out;
 	}
 
-	args = skip_spaces(buf);
+	args = skip_spaces(kbuf);
 	while (*args) {
 		args = next_arg(args, &param, &val);
 
@@ -1794,12 +1799,17 @@ static ssize_t algorithm_params_store(st
 	char *args, *param, *val, *algo = NULL, *dict_path = NULL;
 	struct deflate_params deflate_params;
 	struct zram *zram = dev_to_zram(dev);
+	char *kbuf __free(kfree) = NULL;
 	bool prio_param = false;
 	int ret;
 
 	deflate_params.winbits = ZCOMP_PARAM_NOT_SET;
 
-	args = skip_spaces(buf);
+	kbuf = kstrndup(buf, len, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	args = skip_spaces(kbuf);
 	while (*args) {
 		args = next_arg(args, &param, &val);
 
@@ -1914,12 +1924,17 @@ static ssize_t recomp_algorithm_store(st
 				      size_t len)
 {
 	struct zram *zram = dev_to_zram(dev);
+	char *kbuf __free(kfree) = NULL;
 	int prio = ZRAM_SECONDARY_COMP;
 	char *args, *param, *val;
 	char *alg = NULL;
 	int ret;
 
-	args = skip_spaces(buf);
+	kbuf = kstrndup(buf, len, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	args = skip_spaces(kbuf);
 	while (*args) {
 		args = next_arg(args, &param, &val);
 
@@ -2593,6 +2608,7 @@ static ssize_t recompress_store(struct d
 	struct zram *zram = dev_to_zram(dev);
 	char *args, *param, *val, *algo = NULL;
 	u64 num_recomp_pages = ULLONG_MAX;
+	char *kbuf __free(kfree) = NULL;
 	struct zram_pp_ctl *ctl = NULL;
 	s32 prio = ZRAM_SECONDARY_COMP;
 	u32 mode = 0, threshold = 0;
@@ -2601,7 +2617,11 @@ static ssize_t recompress_store(struct d
 	bool prio_param = false;
 	ssize_t ret;
 
-	args = skip_spaces(buf);
+	kbuf = kstrndup(buf, len, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	args = skip_spaces(kbuf);
 	while (*args) {
 		args = next_arg(args, &param, &val);
 
_

Patches currently in -mm which might be from senozhatsky@chromium.org are


