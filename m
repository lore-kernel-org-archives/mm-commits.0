Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946248;
	b=xRr9bN50taBPlB6X3yzmD4AHmvK/ORjQ4UvcHpILKLSelHbjjvzptLa9enmvLw7OBOXf
	 RHnRzjlt63o+G3TKd3ypfv8kOAq196Evjl9/pBWRakyGrmAvvItoiXzBgtbkJp7KP5QnI
	 u1CyGFZTw+uz/Per0Y55nKEN3PvxrzxMslBPN6x32qpyoQhoi19EAGpvuGx3iFIYEy/fY
	 1EHz5m+AhKyudBUDLDwxDV+XM9mAcXGyi3LxuqMaLILkNUxqt3tCp2LZjmDScqRFDKZSt
	 bfFd87pWsmLuz15k0pxkjlo+eNd9yq53HzgYRIuNRwtRo4veHm0WLouaejlu9Lcy37A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946248;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QQg079KcNTeaJR0ve0gEumy5T6MttQ5RIPUTcEYOu5A=;
	b=MJ10P5DNtu2SXD7Pzh7l0txgIIWygH7nXYR6A89bxktYn83YSe69MBAL76S53KzQhkxN
	 x9tY5DUxy/UmLO6h2Csw98J9+gWR3CwvHKmyCaMSinSOlXJK/OWVF4b0MKHLAtrnTPH8v
	 W+4/zHnj/QXDP0JwjvISDRjoagX6RX5Pl1ijeGtjsvn2O+yWwi0FL9/0RIR2fAw9vze6q
	 LCCc1+sA+icT9pU35cD0ba1UJmysKQzWI5G6NwmOlARfuEtaD6KNi3ZznjDohOWL+apXm
	 ymWGiuUb3OG9x/WQSyiokPAs8zImrYuiaF5F4q8jT/gialblsJGPNTN9lwlSCcQqbmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uqyxj6jP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3D4606A330
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uqyxj6jP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7DBF1F00936;
	Thu, 10 Dec 2026 23:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946248;
	bh=QQg079KcNTeaJR0ve0gEumy5T6MttQ5RIPUTcEYOu5A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uqyxj6jPqocT3aFBg8dPz2n7jutsWbJfn9pfKqmYbxCnaWE8T+dLaKUQKJvDqtFpN
	 Dyozp3hQGpLthFdpMi2E+MenCyu7KBXTkBbOZFSXSYXA8VlGSXDsdOt8W+Y1dtX3mt
	 cVTn5IZ92QX7ibw0QAAXwZym64wHWArVqGItptyM=
Date: Thu, 10 Dec 2026 15:44:07 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,minchan@kernel.org,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127031658.2049871-1-senozhatsky@chromium.org>
References: <20261127031658.2049871-1-senozhatsky@chromium.org>
Subject: [merged mm-nonmm-stable] maintainers-add-mm-and-block-lists-to-zram-entry.patch removed from -mm tree
Message-Id: <20261210234407.D7DBF1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: add mm and block lists to zram entry
has been removed from the -mm tree.  Its filename was
     maintainers-add-mm-and-block-lists-to-zram-entry.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: MAINTAINERS: add mm and block lists to zram entry
Date: Fri, 27 Nov 2026 12:16:38 +0900

Route zram patches via linux-mm and linux-block lists, rather than through
the generic linux-kernel.

While at it, fix a DRVIER typo.

Link: https://patch.msgid.link/20261127031658.2049871-1-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: SJ Park <sj@kernel.org>
Cc: Minchan Kim <minchan@kernel.org>

 MAINTAINERS |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/MAINTAINERS~maintainers-add-mm-and-block-lists-to-zram-entry
+++ a/MAINTAINERS
@@ -30936,10 +30936,11 @@ Q:	https://patchwork.linuxtv.org/project
 F:	Documentation/driver-api/media/drivers/zoran.rst
 F:	drivers/media/pci/zoran/
 
-ZRAM COMPRESSED RAM BLOCK DEVICE DRVIER
+ZRAM COMPRESSED RAM BLOCK DEVICE DRIVER
 M:	Minchan Kim <minchan@kernel.org>
 M:	Sergey Senozhatsky <senozhatsky@chromium.org>
-L:	linux-kernel@vger.kernel.org
+L:	linux-mm@kvack.org
+L:	linux-block@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-block-zram
 F:	Documentation/ABI/testing/sysfs-class-zram
_

Patches currently in -mm which might be from senozhatsky@chromium.org are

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

