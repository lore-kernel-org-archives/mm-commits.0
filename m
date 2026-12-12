Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065567;
	b=o8M0GiqWGQ417zvcFBYph5X9kO2HsmgrO9TP9wjIYBU2MLloCVSQRhfl0DvOvrmXhHCc
	 VE0B0YwhM7Y6n2jZcqaba4RFqZEOemEWjxC/1s9i8NO0rqg3BevcjIb0PM0RUQDA/n58/
	 dvIMTWOR1Dd0loDzOo0M1EzbxSGoDAXKHsQ3OU6pQyUnX+LDRbZ9EvfesVGe3n1FcD6Dp
	 Hw+c12qdgA8PocfZJpx6LjlbdmirXhkUsjKgv0elVEk2l0Ahwu4DZu/3v/WiBC4MXmsI3
	 yS3/1jToRqIUJRT2/oya1nzQS3PBQSDs2aJjmy2ODUu3X/fcxeYRp/4NOO/6yV7oZPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065567;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=KXx+ZG3NJAWV8yiB6JqWCXhpmysYrteDWE5iSRco3LI=;
	b=xWJZ/LxENv2w4ElZZdMznPG7lv+rLbc+qC8IFw3uOMZk9vYShlQmAteM/GI62PGMA+Vc
	 3U38xUeR7acVaWc1e1gtgjbeCruZwa2x8aNsYwk+4FHfRvg2E5g0jNtjobsg51eL8+uT5
	 JTf3/mbsSk69EFl2EHctISoRS2KE+MZLVek6AlxiQ2AH2TPIEa2Hr6SMuZ/OcXJifhbNH
	 DDzgAw2ZihXWfwBoF6NTDBCMDuA7Wxa8Sw3HJ4JHrAFJm4sa1mfF07O4WWVrETXHs6mI0
	 aJ/sLwMZCKi2J/g+RRK/2pOy0xsUPLTNieeRAaCkxDAOI+188MER6OiMk7fxSw4pPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="OQDo/CaC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CDA606A327
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OQDo/CaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51FFB1F00936;
	Sat, 12 Dec 2026 08:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065567;
	bh=KXx+ZG3NJAWV8yiB6JqWCXhpmysYrteDWE5iSRco3LI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OQDo/CaCwDDfaXYWJTHMlYitZ+ByGkvWnthkpiFFeoqgXnb+yrNUymDLn9dTgwpgg
	 ICsJGtMjP6/XHOtVkt1G9NZsn2O/Vz5h507AEDZ+jGK3u0Lm8Ov7fKCKGrdFVg2nVX
	 1FQUpM52ndNW8qe4tG2G1CbBuOEqhGAPa4fUSJaI=
Date: Sat, 12 Dec 2026 00:52:46 -0800
To: mm-commits@vger.kernel.org,richardycc@google.com,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201090703.1040645-8-senozhatsky@chromium.org>
References: <20261201090703.1040645-8-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-rename-mark_idle-to-mark_slots_idle.patch removed from -mm tree
Message-Id: <20261212085247.51FFB1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: rename mark_idle() to mark_slots_idle()
has been removed from the -mm tree.  Its filename was
     zram-rename-mark_idle-to-mark_slots_idle.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: rename mark_idle() to mark_slots_idle()
Date: Tue, 01 Dec 2026 18:06:40 +0900

Rename mark_idle() to mark_slots_idle() so that its naming follows current
zram conventions: mark_slot_accessed(), set_slot_flag(), etc.

While at it, fix up the comments (there is no init lock anymore, and the
cutoff check has always been strict) and make trivial coding style tweaks.

Link: https://patch.msgid.link/20261201090703.1040645-8-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 drivers/block/zram/zram_drv.c |   14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-rename-mark_idle-to-mark_slots_idle
+++ a/drivers/block/zram/zram_drv.c
@@ -444,10 +444,10 @@ static ssize_t mem_used_max_store(struct
 }
 
 /*
- * Mark all pages which are older than or equal to cutoff as IDLE.
- * Callers should hold the zram init lock in read mode
+ * Mark all slots which are older than cutoff as IDLE.
+ * Callers should hold the zram dev lock in read mode
  */
-static void mark_idle(struct zram *zram, time64_t cutoff)
+static void mark_slots_idle(struct zram *zram, time64_t cutoff)
 {
 	int is_idle = 1;
 	unsigned long nr_pages = zram->disksize >> PAGE_SHIFT;
@@ -470,8 +470,7 @@ static void mark_idle(struct zram *zram,
 		}
 
 #ifdef CONFIG_ZRAM_TRACK_ENTRY_ACTIME
-		is_idle = !cutoff ||
-			cutoff > zram->table[index].attr.ac_time;
+		is_idle = !cutoff || cutoff > zram->table[index].attr.ac_time;
 #endif
 		if (is_idle)
 			set_slot_flag(zram, index, ZRAM_IDLE);
@@ -512,10 +511,9 @@ static ssize_t idle_store(struct device
 		return -EINVAL;
 
 	/*
-	 * A cutoff of 0 marks everything as idle, this is the
-	 * "all" behavior.
+	 * A cutoff of 0 marks everything as idle, this is the "all" behavior.
 	 */
-	mark_idle(zram, cutoff);
+	mark_slots_idle(zram, cutoff);
 	return len;
 }
 
_

Patches currently in -mm which might be from senozhatsky@chromium.org are


