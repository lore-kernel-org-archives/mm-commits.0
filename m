Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836924;
	b=zURSsBsATP8bhFLR+IFBhcr1y3mW7LOkJnGXPDs03rO97FLvwlCzyqKal6EvMrCD3QtU
	 ad+m1K7qmiHWX5QYWZDHWgO46N14z4NKhtb4zKjaL3V0czWRNua5bRYhhKEh5HbGLrQLD
	 MSc5/fgcXOemxDAVUftdKw9aw2wNWw75Kpih2HlnsOhIgK1KbCvhuJYnARQosK8meU9Hz
	 1rUDTTfw8PZcx+XfT9vWkaQzV2TAANNiUovSJg5hRw3eW9KziKMIWKehTQ5hznyhiuhu/
	 DjayuNyohqwKyAyesbkdIoqd88gZJMGBPqEEoXpeAQjX8qqz2bxhla+WMRbB12ZVY6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836924;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gc83CJyImzCnFJEY3cAHOcetJ213cCeDT+WzYbTMKEo=;
	b=k/o8ZutWFTrWWOIdCh65FLQqnm0DFx17XX40jysU4f5/iViZVt6QxmDDixpomdo6cLF5
	 jn8cJ/xIC7kG3bEnYILwLzSHDhKQmYF3B7KuEBlt4SiaZiBs+bsQY85o5Xptv5gsJYeZh
	 bqGyE13ZNaHov+7830BwdQ3reU/T7ZknBvm4chO+6ggUZIMzmjB/hAELWw+IjmEhKrO2s
	 mUR5dQkKEEKjdV58+Sw1EUzY+AiGt3VkJdjXgnXijvG5DunG+mipUk9N5BJE41mi/KgNj
	 pQWN35FX27YVH4oY43TDxZMjs9KJO5HK3uEkkKFqERSq5FzzvjmTmUSfivQ1x4HNEuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PwYqgvB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2326F606A339
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PwYqgvB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 918DE1F00A13;
	Wed,  9 Dec 2026 17:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836923;
	bh=gc83CJyImzCnFJEY3cAHOcetJ213cCeDT+WzYbTMKEo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=PwYqgvB+MsGPflOFEMqmn12tXZkrIK98k7I2i5MEQCQuVOhGXEIRiuiCEOMs+ablA
	 b1drvMWLDxM5pAkEt94dDfkfBQFC7Sa3YFtMHXOrofiOxmd30cftN3uB7XDkXU2VY6
	 o126f05KnjgQ7PCQtLqmNCnmi1py73hZoH3vSZK8=
Date: Wed, 09 Dec 2026 09:22:02 -0800
To: mm-commits@vger.kernel.org,hirofumi@mail.parknet.co.jp,
	matheus.aalmeida@inf.ufrgs.br,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261026163941.495833-3-matheus.aalmeida@inf.ufrgs.br>
References: <20261026163941.495833-3-matheus.aalmeida@inf.ufrgs.br>
Subject: [merged mm-nonmm-stable] fat-improve-fat_sync_bhs-write-submission.patch removed from -mm tree
Message-Id: <20261209172203.918DE1F00A13@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fat: improve fat_sync_bhs() write submission
has been removed from the -mm tree.  Its filename was
     fat-improve-fat_sync_bhs-write-submission.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>
Subject: fat: improve fat_sync_bhs() write submission
Date: Mon, 26 Oct 2026 13:39:41 -0300

fat_sync_bhs() does many individual write_dirty_buffer() calls without
plugging, making batching in the block layer more difficult.  It also does
not pass the REQ_SYNC hint for these synchronous writes.

Use a plug around the writes so the block layer can more easily batch
them.  Pass the REQ_SYNC hint to write_dirty_buffer().

Benchmarking was done under QEMU/KVM with a virtio-blk device using
cache=directsync.  Each result is the arithmetic mean of 10 samples.

start = now_ns();
for (unsigned i = 0; i < count; i++) {
    fallocate(fds[i], FALLOC_FL_KEEP_SIZE, 0, bytes);
}
elapsed = now_ns() - start;

Sync-mounted FAT32 using count=16 files:
File size    Cluster size    Before    After    Improvement
256MiB       512B            13.11s    11.87s   1.10x
256MiB       4096B           1.657s    1.469s   1.13x

Link: https://patch.msgid.link/20261026163941.495833-3-matheus.aalmeida@inf.ufrgs.br
Signed-off-by: Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

 fs/fat/misc.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/fs/fat/misc.c~fat-improve-fat_sync_bhs-write-submission
+++ a/fs/fat/misc.c
@@ -9,6 +9,7 @@
 
 #include "fat.h"
 #include <linux/iversion.h>
+#include <linux/blk_plug.h>
 
 /*
  * fat_fs_error reports a file system problem that might indicate fa data
@@ -353,9 +354,14 @@ EXPORT_SYMBOL_GPL(fat_update_time);
 int fat_sync_bhs(struct buffer_head **bhs, int nr_bhs)
 {
 	int i, err = 0;
+	struct blk_plug plug;
+
+	blk_start_plug(&plug);
 
 	for (i = 0; i < nr_bhs; i++)
-		write_dirty_buffer(bhs[i], 0);
+		write_dirty_buffer(bhs[i], REQ_SYNC);
+
+	blk_finish_plug(&plug);
 
 	for (i = 0; i < nr_bhs; i++) {
 		wait_on_buffer(bhs[i]);
_

Patches currently in -mm which might be from matheus.aalmeida@inf.ufrgs.br are


