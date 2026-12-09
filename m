Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795131;
	b=GwQNENRFUumCO6AOobefBTOgLigvc8wc361VRrHip3ETX2qrCEL2bM4ZgMotZGl9cSZw
	 mU2S6/fyMwanBTv49nLKMmUMKpb6AB5bLyw7B3Cgwi6psl9ZzSDaq6U4FGveQCwTEa10q
	 dA92VXRGzVsY+CEPMLIynR8QLODATeBA4TLk/EWzaewrEs8ZiTM79jzVaHQRJDhRoNw/R
	 g9kpXevqT0k8j4YRdq8WzO0gxMKplDy0EPRsQDau1IgIQQ6aXFNxiHg7kv4tluinH+pun
	 HiK87x16O2gwNJf/BktQxt+UmSlGzD2puzev+x0qsGmhyE/ihZ3/bEcM/2Q88WnIyTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795131;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=eDIgQ2HhKqWVz3pJMBQ9hwtgxcVRLmHPZDwhDtHJyqE=;
	b=Gc7If/eG7e4+u4fp8Ti8ZZZtXHXdP8QPfVQ3R4f6MK6g+nDEGWpsOm6jwe7dnD2EIY6b
	 fzbT/Ux46eAa/r/s4Jr1gR6SvSKd9nt+XGmlWK4zp7JI1DjqomcNVmCidoxyhD3NehKEn
	 5Tp3xhW4sMOmMHYtJKJ34NYWCsge1INEDwg0M+Og23SY2zdBkj4XVnbwxZNP4URymeqLe
	 sBSeEwrUS7vnSwxcFjGuiGm5b6HSNFrFVvl82g5nmrvXHZbKzfTOhq1Ehq2/itcu1t+eh
	 cUBB3Rl9cBu1xaHO5XQuLryRMGJf9WsigCyTLdYlto5z+ECC++GbVBdSYIpsV8NsiNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0QcuQjpm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C13606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0QcuQjpm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1C01F0092B;
	Wed,  9 Dec 2026 05:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795131;
	bh=eDIgQ2HhKqWVz3pJMBQ9hwtgxcVRLmHPZDwhDtHJyqE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0QcuQjpmjCWkywDhA47EihwlzG4n0D7vRXLiWKZ+p9oQK2NDYGJp6gUDJ+ciEPLyr
	 zr5FKgkONadhd5+j4iJu/ExOvvzKx8SrDAc0q6juY/1dueJntB5ITVhJlvo3Sqzno4
	 ALpmbV/gcrl0+ew890gN9U+X+sZrelK6RRfuOmX4=
Date: Tue, 08 Dec 2026 21:45:30 -0800
To: mm-commits@vger.kernel.org,zhangbo56@xiaomi.com,richardycc@google.com,
	minchan@kernel.org,hdanton@sina.com,bgeffon@google.com,baohua@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261025021839.1542805-5-senozhatsky@chromium.org>
References: <20261025021839.1542805-5-senozhatsky@chromium.org>
Subject: [merged mm-stable] zram-move-mark_slot_accessed-under-existing-slot-lock-sections.patch removed from -mm tree
Message-Id: <20261209054531.5E1C01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zram: move mark_slot_accessed() under existing slot lock sections
has been removed from the -mm tree.  Its filename was
     zram-move-mark_slot_accessed-under-existing-slot-lock-sections.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zram: move mark_slot_accessed() under existing slot lock sections
Date: Sun, 25 Oct 2026 11:18:20 +0900

zram_bio_read() and zram_bio_write() take slot lock just to
mark_slot_accessed(), right after zram_read_page() and
zram_write_page() have already taken and released it.  Move
mark_slot_accessed() into those existing slot lock read/write
sections.

Link: https://patch.msgid.link/20261025021839.1542805-5-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hillf Danton <hdanton@sina.com>

 drivers/block/zram/zram_drv.c |   12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

--- a/drivers/block/zram/zram_drv.c~zram-move-mark_slot_accessed-under-existing-slot-lock-sections
+++ a/drivers/block/zram/zram_drv.c
@@ -2188,6 +2188,7 @@ static int zram_read_page(struct zram *z
 	int ret;
 
 	slot_lock(zram, index);
+	mark_slot_accessed(zram, index);
 	if (!test_slot_flag(zram, index, ZRAM_WB)) {
 		/* Slot should be locked through out the function call */
 		ret = read_from_zspool(zram, page, index);
@@ -2244,6 +2245,7 @@ static int write_same_filled_page(struct
 	slot_free(zram, index);
 	set_slot_flag(zram, index, ZRAM_SAME);
 	set_slot_handle(zram, index, fill);
+	mark_slot_accessed(zram, index);
 	slot_unlock(zram, index);
 
 	atomic64_inc(&zram->stats.same_pages);
@@ -2283,6 +2285,7 @@ static int write_incompressible_page(str
 	set_slot_flag(zram, index, ZRAM_HUGE);
 	set_slot_handle(zram, index, handle);
 	set_slot_size(zram, index, PAGE_SIZE);
+	mark_slot_accessed(zram, index);
 	slot_unlock(zram, index);
 
 	atomic64_add(PAGE_SIZE, &zram->stats.compr_data_size);
@@ -2348,6 +2351,7 @@ static int zram_write_page(struct zram *
 	slot_free(zram, index);
 	set_slot_handle(zram, index, handle);
 	set_slot_size(zram, index, comp_len);
+	mark_slot_accessed(zram, index);
 	slot_unlock(zram, index);
 
 	/* Update stats */
@@ -2756,10 +2760,6 @@ static void zram_bio_read(struct zram *z
 		}
 		flush_dcache_page(bv.bv_page);
 
-		slot_lock(zram, index);
-		mark_slot_accessed(zram, index);
-		slot_unlock(zram, index);
-
 		bio_advance_iter_single(bio, &iter, bv.bv_len);
 	} while (iter.bi_size);
 
@@ -2786,10 +2786,6 @@ static void zram_bio_write(struct zram *
 			break;
 		}
 
-		slot_lock(zram, index);
-		mark_slot_accessed(zram, index);
-		slot_unlock(zram, index);
-
 		bio_advance_iter_single(bio, &iter, bv.bv_len);
 	} while (iter.bi_size);
 
_

Patches currently in -mm which might be from senozhatsky@chromium.org are

zsmalloc-free-a-zspages-pages-in-one-batch.patch
zram-keep-the-hot-statistics-per-cpu.patch
zram-do-not-modify-cont-sysfs-store-buffers.patch
zram-avoid-rollback-uaf-in-zcomp_cpu_up_prepare.patch
zram-publish-streams-under-lock-in-zcomp_cpu_up_prepare.patch
zram-allocate-comp-only-if-it-is-supported.patch
zram-validate-level-before-allocation-in-zstd_setup_params.patch
zram-defer-wb_ctl-allocation-in-writeback_store.patch
zram-remove-out-label-in-recompress_store.patch
zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch
zram-respect-80-cols-limit-in-zram_meta_alloc.patch
zram-rename-mark_idle-to-mark_slots_idle.patch
zsmalloc-fix-spdx-license-identifier.patch
zram-use-spdx-license-identifier.patch
maintainers-add-mm-and-block-lists-to-zram-entry.patch

