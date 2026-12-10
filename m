Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884608;
	b=riDfiTk8OEuB2LsZz/8Q23Jj+JWRDvtDD0//PGVQqJFWRvPmmLTarCCz7iKu3XSQBTSz
	 RVDy+PL+jSMP8k3xNXbJP6XAyltYsbTkhcR5mMwUqfUcPLHJmUlp4uYJ6WIT6lD7IKEE8
	 Eu5YWL5/jBej0v06QAZZjHHa9Z+G0X9STK+f5kAHdf7vUfaTXYDPchmjkoRG3Vk76kJzq
	 sFWXmv8SVhMKsCArxrmet6pwgFx2OmwptH2Re293Q0KbUuB2niNfD5Y+tOk595awKbF3Z
	 57v5kA/Gma9Wq+oAzLiT8bv9VoEm+JcNqBZxbK2D8ttG/LG2a4fBSGePliEWySqccBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884608;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Jzl23JHN9ME/4pqcd3Nh4ZxY1j0IIxDvOmiGobl8fZA=;
	b=PdRg7RNjGYCu0J+WbKzqgsJtu07V6gpxWHJYFbqAgG/9mKqbq7cXLrBudpYxmkZK+N3v
	 j+PsaJtUBKBCIayUaCG/GMyWhLGhx4VQ8JaYmMYYw4KE4KuixJuZWlC1/YPvYzDjP7pm5
	 tXd4wGv+YE3l5mpQJkNX+TIRSv3CUnyHkfVS36tUnF3xlOcaFmePQ0XtdtGydfe3WBeLN
	 1KU2HVLSCHGjf6NPDftuQsvBkOlrBTvuiPJ1B0aYieoONRmHqFHzPrxDrVM41F5GCOPxU
	 eBKpkmN2lWJjadg7F5oMDCsETcE37AW9DNwJXHvF+JiO/l55KPnoYAult4RchcgDI6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Z16QCZsV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEDB606A31A;
	Thu, 10 Dec 2026 06:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Z16QCZsV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30F3B1F0092B;
	Thu, 10 Dec 2026 06:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796884608;
	bh=Jzl23JHN9ME/4pqcd3Nh4ZxY1j0IIxDvOmiGobl8fZA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Z16QCZsVtsasV+eoRMc2qI6kBiEEDebz/yoPqUh7g9nr3voPLhJAX6WlwZLWUp6a+
	 p8QAyseUbklFbwyQ5UuhQR516kaYKAx38CNc16Nh1klHn5JBL5+XguYt79dIYZcl3u
	 o7cGuuiFAE4CMhNkhm9lxdA6EzzfxENsdLR5V7/8=
Date: Wed, 09 Dec 2026 22:36:47 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	nico.schmidt@pegaprox.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209171146.3492957-1-nico.schmidt@pegaprox.com>
References: <20261209171146.3492957-1-nico.schmidt@pegaprox.com>
Subject: + ocfs2-cluster-clear-a-removed-regions-bit-in-the-failed-region-bitmap.patch added to mm-nonmm-unstable branch
Message-Id: <20261210063648.30F3B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2/cluster: clear a removed region's bit in the failed region bitmap
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-cluster-clear-a-removed-regions-bit-in-the-failed-region-bitmap.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-cluster-clear-a-removed-regions-bit-in-the-failed-region-bitmap.patch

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
From: Nico Schmidt <nico.schmidt@pegaprox.com>
Subject: ocfs2/cluster: clear a removed region's bit in the failed region bitmap
Date: Wed, 09 Dec 2026 18:11:59 +0100

In global heartbeat mode o2hb_write_timeout() fences the node once the
failed regions reach half of the quorum regions.  A region that times out
gets its bit set in o2hb_failed_region_bitmap, and the bit is cleared
again only when that region arms its write timeout after a successful
heartbeat.

o2hb_heartbeat_group_drop_item() clears the bit of a removed region in the
region, live and quorum bitmaps, but not in the failed bitmap.  So when
the admin removes a region whose device has failed, its failed bit stays
behind: the node counts one failed region more than it runs, and the next
timeout of any remaining region can fence the node although a majority of
its regions is alive.  With four regions, one failed and then removed, the
node runs three regions with failed = 1; one more timeout gives failed = 2
against quorum = 3, and it fences.  The stale bit also applies to the next
region that gets the same region number, until that region arms its write
timeout.

Reproduced on v7.4-rc5 with two QEMU nodes, four global heartbeat regions
and a mounted volume: after the device of one region failed (SCSI device
state "offline") and that region timed out and was removed the way o2cb
does it, /sys/kernel/debug/o2hb/failed_regions still listed its number
with three quorum regions left, and the timeout of a second region fenced
the node.  With this change failed_regions was empty after the removal and
the second timeout left failed = 1 of 3, without a fence.

Clear the bit together with the others when the region is dropped, as
commit ffee223a9af4 ("ocfs2/cluster: Remove dropped region from o2hb
quorum region bitmap") did for the quorum bitmap.  The analysis, the
reproduction and this patch were prepared with the help of an AI coding
assistant (Claude Code).

Link: https://patch.msgid.link/20261209171146.3492957-1-nico.schmidt@pegaprox.com
Fixes: b1c5ebfbe398 ("ocfs2/cluster: Maintain bitmap of failed regions")
Signed-off-by: Nico Schmidt <nico.schmidt@pegaprox.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/cluster/heartbeat.c |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/ocfs2/cluster/heartbeat.c~ocfs2-cluster-clear-a-removed-regions-bit-in-the-failed-region-bitmap
+++ a/fs/ocfs2/cluster/heartbeat.c
@@ -2262,6 +2262,7 @@ static void o2hb_heartbeat_group_drop_it
 		if (test_bit(reg->hr_region_num, o2hb_quorum_region_bitmap))
 			quorum_region = 1;
 		clear_bit(reg->hr_region_num, o2hb_quorum_region_bitmap);
+		clear_bit(reg->hr_region_num, o2hb_failed_region_bitmap);
 		spin_unlock(&o2hb_live_lock);
 		printk(KERN_NOTICE "o2hb: Heartbeat %s on region %s (%pg)\n",
 		       ((atomic_read(&reg->hr_steady_iterations) == 0) ?
_

Patches currently in -mm which might be from nico.schmidt@pegaprox.com are

ocfs2-cluster-clear-a-removed-regions-bit-in-the-failed-region-bitmap.patch

