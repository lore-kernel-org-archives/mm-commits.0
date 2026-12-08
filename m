Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760931;
	b=QBzueUONCk9E6I22tZSJ4S9inzgR/0SBzJokMucdLdUYN9bNQOJMf+rSMBWr7fFSlKEC
	 +OljhwiefdiA0sCqrn+i18hDR3ZYeWhmWrbaWZ/E6XWDVJYQ2420r/nHeeSPYGC9NvRTI
	 RtPOaerrCUJHB1qkKBqlP2vexyamTyQxwh88n8qDXX35KT3Um9r/+eozTzgrLp/cYOcXe
	 xfeTrGRpFkS7TulHv7wMx31oOrkBHzOnIWJgZU6HUfV8cGuSDLMkPgBcKRQslyOGEYicG
	 gaNdpDAx8izLKWGrgkANJivcQtbr3gk8cK65fwECutvp2Ap55PsGfxxGRFy1EAP7y8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760931;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=j4B73Vev1uQq1Lrm5MjBj9PBgD/Gcr02MbNQZ9gM4aQ=;
	b=rcZmB9ESOvzoVJtoGB8LLHFo6OFQolrAo1BHwbcf+XWVcmmDwLfarCY3GHzuG2HSZ7L+
	 ImHuj9RTqw6NEXMhn0X6ja8MLautstEG4PRZv1WueuETz2OByNY3kRubJZ6a3Gekx0xI8
	 GlE2ibUUDLTCPmDsOQz1QuP/qN5e6NWlt0VtrZA6vlnC18OKVowzm+hU8YSlbdq3VQZ+q
	 xcQTrddJcfaveI4UwjxAAOScN8VovZF4SZ22DDfCY4atSz17sPkjsZX4SLjqO1GH10EhD
	 JK1hDuL/ENNeVonVOSoP7ejzwtue4wU9Zkplv2P3gqzE+f6nO+aXswws5qXUib6FF0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2gupCyEH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56680606A31D;
	Tue,  8 Dec 2026 20:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2gupCyEH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE091F0092B;
	Tue,  8 Dec 2026 20:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796760931;
	bh=j4B73Vev1uQq1Lrm5MjBj9PBgD/Gcr02MbNQZ9gM4aQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2gupCyEH+xVB295LBN/EmlpQApaUATlcxCXVIKevAykmCVM8jPd4eojIs4Q8B3R2f
	 kF4eXiliidzZYRHsrusLuqydqjbf7sKbf/flQhhBqg/pun4vnxMqCXaIIuUXhHI7dJ
	 vzMM5Kg8E9YTw4NOsmAGFnj4cSkHrhBqNwXKtP/E=
Date: Tue, 08 Dec 2026 12:15:30 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	mporter@kernel.crashing.org,gregkh@linuxfoundation.org,error27@gmail.com,
	alex.bou9@gmail.com,james010kim@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207090027.619224-1-james010kim@gmail.com>
References: <20261207090027.619224-1-james010kim@gmail.com>
Subject: + rapidio-mport_cdev-fix-use-after-free-on-repeated-rio_free_dma.patch added to mm-nonmm-unstable branch
Message-Id: <20261208201531.0AE091F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: rapidio: mport_cdev: fix use-after-free on repeated RIO_FREE_DMA
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     rapidio-mport_cdev-fix-use-after-free-on-repeated-rio_free_dma.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/rapidio-mport_cdev-fix-use-after-free-on-repeated-rio_free_dma.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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

rapidio-mport_cdev-fix-use-after-free-on-repeated-rio_free_dma.patch

