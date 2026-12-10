Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946301;
	b=zqqoEpartnEvgfto4CWB/GF3Edzsi3FwZDUU4awvS6KnuV264quZo8N1Dahgs+3ZAziC
	 B2wrLYLDmoe7yvJiGmn1OTgPVeIZs9hzwm0u1vEWkYHEDvav1J/jIaFkzBdq9+zBqWJjz
	 tThssj/OY2xY4EunSJumFifqpy7GVzSX5kUN1a4aDlqIPgOteWZhBwUS2VF/7FkEgBESt
	 weR/xHhLoaR+RafEXM4cHco6RqtFGj6MSxI8uVLIYpSMFzHoSSbM6UUiKK5bg1hsOX7Ld
	 l1X0fbUwtGTsworKeF62JhPOSEoIkKtLsmpKEFKh80EtZBScGgt11bFBQmNr48vAVdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946301;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bXT26O79yJUkoVjS6cXL0WU4m566MKZpVnibP1OI5Is=;
	b=yUa9RpqEnTHsY6xrX6O8usky/GVdT/4l9tATr01jrhGprDinlhLLLdmtRP+oJ23Tp3al
	 5dsLFn5Ud2YUBY2Rcn3ShaqDzAMOzl0AfLtcr7QXMVSOXHMdTukxmf8yxyQsD43EWI5jr
	 TU7gQOTkrUUKreRFy2JS/HrkShmThmZydjv+3qKuIcG03L3qz1BNrVmkBpwkix3QuqKj5
	 Y07fZkfeulDqSm3X2BFk/197yE7knUWTF/cenmWg+J0oiQ9UdEGwtkQD5dsTbHxv7/lPI
	 rwx7Y1maqvESas++gF2FXlFvU7lfJTLFOSVLYf9HPQMa5zdWC6bUMouQn0Qd+i+20hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=C58lhhAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD24606A32E;
	Thu, 10 Dec 2026 23:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=C58lhhAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90401F00936;
	Thu, 10 Dec 2026 23:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946301;
	bh=bXT26O79yJUkoVjS6cXL0WU4m566MKZpVnibP1OI5Is=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=C58lhhAUbm2aUqSoRamxxZvioFriV2MXaLfkM44T8jV62W9bXLE/0VjMBNZZzsox1
	 SEwNtFpWBL0SWHKc2Kwh513G1AC3JVl4heIAZM6Uw3zUTNe/pI1ycpzrMDCvHxP068
	 OM5oaBPVnrtwpuaT5KlfhI/OI135Z0uyn1d3c+bY=
Date: Thu, 10 Dec 2026 15:45:00 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	mporter@kernel.crashing.org,gregkh@linuxfoundation.org,error27@gmail.com,
	alex.bou9@gmail.com,james010kim@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207090027.619224-1-james010kim@gmail.com>
References: <20261207090027.619224-1-james010kim@gmail.com>
Subject: [merged mm-nonmm-stable] rapidio-mport_cdev-fix-use-after-free-on-repeated-rio_free_dma.patch removed from -mm tree
Message-Id: <20261210234500.E90401F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: rapidio: mport_cdev: fix use-after-free on repeated RIO_FREE_DMA
has been removed from the -mm tree.  Its filename was
     rapidio-mport_cdev-fix-use-after-free-on-repeated-rio_free_dma.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: James Kim <james010kim@gmail.com>
Subject: rapidio: mport_cdev: fix use-after-free on repeated RIO_FREE_DMA
Date: Mon,  7 Dec 2026 18:00:27 +0900

rio_mport_free_dma() drops the owner's reference on a DMA mapping but,
unlike rio_mport_obw_free() and rio_mport_inbound_free(), leaves map->filp
set.

The initial reference taken by kref_init() belongs to the file that
created the mapping, and map->filp is the only record that this reference
is still held.  When something else also holds a reference (a vma set up
by mmap(), or a DMA transfer that is still in flight), the mapping
survives the first RIO_FREE_DMA, stays on md->mappings and still matches
the caller's filp.  A second RIO_FREE_DMA on the same handle then drops a
reference the caller does not own:

  RIO_ALLOC_DMA    kref_init()                      ref = 1
  mmap()           mport_mm_open() -> kref_get()    ref = 2
  RIO_FREE_DMA     kref_put()                       ref = 1
  RIO_FREE_DMA     kref_put()                       ref = 0
                     mport_release_mapping()
                       dma_free_coherent()
                       kfree(map)
  munmap()         mport_mm_close()
                     map->md                        <-- use-after-free

The coherent buffer is released while it is still mapped into the process,
and mport_mm_close() later reads map->md and drops map->ref on the freed
object.  With a DMA transfer holding the extra reference, the same happens
in dma_req_free().

Fix this by clearing map->filp before dropping the owner's reference, as
the outbound and inbound free paths already do.  A repeated RIO_FREE_DMA
then no longer matches and returns -EFAULT, and mport_cdev_release() skips
mappings whose owner reference is already gone.

The bug is reachable from userspace via the RapidIO mport character
device interface.

This was reported as a pre-existing issue by the Sashiko AI review of
the dma_req_free() fix [1].

Link: https://patch.msgid.link/20261207090027.619224-1-james010kim@gmail.com
Link: https://lore.kernel.org/20260723235220.588424-1-james010kim@gmail.com [1]
Fixes: e8de370188d0 ("rapidio: add mport char device driver")
Signed-off-by: James Kim <james010kim@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>
Cc: Alexandre Bounine <alex.bou9@gmail.com>
Cc: Dan Carpenter <error27@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: <stable@vger.kernel.org>

 drivers/rapidio/devices/rio_mport_cdev.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/rapidio/devices/rio_mport_cdev.c~rapidio-mport_cdev-fix-use-after-free-on-repeated-rio_free_dma
+++ a/drivers/rapidio/devices/rio_mport_cdev.c
@@ -1139,6 +1139,7 @@ static int rio_mport_free_dma(struct fil
 	list_for_each_entry_safe(map, _map, &md->mappings, node) {
 		if (map->dir == MAP_DMA && map->phys_addr == handle &&
 		    map->filp == filp) {
+			map->filp = NULL;
 			kref_put(&map->ref, mport_release_mapping);
 			ret = 0;
 			break;
_

Patches currently in -mm which might be from james010kim@gmail.com are


