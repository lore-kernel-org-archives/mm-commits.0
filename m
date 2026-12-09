Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836976;
	b=I1/cX+nK4Z9E7gVDPqaNViJrA3HA3dPCpMO8FwKq5Y1AGHMypwQ/jlQU3Gq+h+v7G3o9
	 R5D89TIHM27nAkRCJeW0icQ1eoRdKe5uZDbyYTkgTE05WcSQAaxJqHFvjYWk9tf9wCSrN
	 cWFPCd2nGJNKeTZVCii8jdoR/UMwre9JAQKAmNsjc4pEr8RMang+xlMxcVdaB0KG9ZpcH
	 WWiNqE/g9fLk6xAVBA8pint8kYjcsCxLf8BQhPbJ72uXiHNjdpXwrDZ3dKiLwGiw+Asi4
	 C8G0oHFBXaRKwLhoHazfuXLudxAAzg1FYVIq/fO9KlH5d4k8LL/5wZKb5YJAUCXlkpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836976;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6kIFwk6PFCW56kzF2W3Mt/TqGSmihLH5oxOILlCiU3k=;
	b=0qwNIX2bov188+1qhqGB3pZ7JyKqvaPTMNTFQM9oEoBVwYK0Nt4MMHATClGIk2O/Ug0t
	 KlYArkZXfhOL2kSHkswlnmRzZ5BDS1YSE+zVVhuXpdQ2Dqu8VTreQmJA8LKnbySBVvzL5
	 G1EDArtK+xefxpljJ52cSPEBo6cIB6tgVFOMYRbCkzB2Pdjm2tbrmV1loD5Cj8caEUbYy
	 voXWrvHxv4kVB0biHrDbXN6TTTIoKU086kgZtcRrgC0xV/XzZzi+uamvGZ2wI7kwnE647
	 CHrAVJKu7DCJA7MlUiokFREEgSBG82PvkMWExXmxWOyYFNwN5OjXYZO/E1SNXTofVMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=k5slr8av;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743A7606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=k5slr8av
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8671F0092B;
	Wed,  9 Dec 2026 17:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836976;
	bh=6kIFwk6PFCW56kzF2W3Mt/TqGSmihLH5oxOILlCiU3k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=k5slr8avKGi11DzKzZIxDsZnvHR81BYm+JmzkGu5zvyPIgSI1RWfdV5y69emvhHSt
	 jHJKPGDmZrhMrKNoBc5/W6ydNjQjJES/vzV/3FLlOsoUp1BAAHEKOYd+MZgzO6tFjX
	 0EhM1dkzZn67ZLxZhRnRZPOPcxLl8IWBdREJo55Q=
Date: Wed, 09 Dec 2026 09:22:55 -0800
To: mm-commits@vger.kernel.org,balbirs@nvidia.com,brads@mainlining.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261101005743.3022780-1-brads@mainlining.org>
References: <20261101005743.3022780-1-brads@mainlining.org>
Subject: [merged mm-nonmm-stable] taskstats-use-nla_put_u32-in-mk_reply.patch removed from -mm tree
Message-Id: <20261209172255.EB8671F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: taskstats: use nla_put_u32() in mk_reply()
has been removed from the -mm tree.  Its filename was
     taskstats-use-nla_put_u32-in-mk_reply.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Bradley Morgan <brads@mainlining.org>
Subject: taskstats: use nla_put_u32() in mk_reply()
Date: Sun, 01 Nov 2026 00:57:40 +0000

Patch series "taskstats: four more tidy-ups in the genl path".

Four small cleanups from reading kernel/taskstats.c again.  No functional


This patch (of 4):

mk_reply() open codes a u32 attribute, nla_put() with sizeof(pid) and
&pid fed to it by hand.  nla_put_u32() is those same three arguments
already collapsed, and it is what the readers of this attribute use.
The helper returns 0 or a negative error, so the bare if() catches
exactly what the < 0 comparison caught.

No functional change.

Link: https://lore.kernel.org/20261101005616.3022705-1-brads@mainlining.org
Link: https://patch.msgid.link/20261101005743.3022780-1-brads@mainlining.org
Signed-off-by: Bradley Morgan <brads@mainlining.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>

 kernel/taskstats.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/taskstats.c~taskstats-use-nla_put_u32-in-mk_reply
+++ a/kernel/taskstats.c
@@ -386,7 +386,7 @@ static struct taskstats *mk_reply(struct
 	if (!na)
 		goto err;
 
-	if (nla_put(skb, type, sizeof(pid), &pid) < 0) {
+	if (nla_put_u32(skb, type, pid)) {
 		nla_nest_cancel(skb, na);
 		goto err;
 	}
_

Patches currently in -mm which might be from brads@mainlining.org are


