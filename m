Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793398;
	b=y82Y52fbQlWDNAt8nV6BC1nTGQJT+GLUUNraK8nA0w3BrlF6SYlk9bY2VlZCrfPNkw1V
	 et7Iu0GgOO/Cj4u/GulB4lS/jX2AdwxfwYK9ihrjvZaimO5e1bO4ekUdpJrOdKPpjDtKH
	 j50/eeGwoVTSkJ51TaM63Pp4kOGemAxIrgAd3W4eoJ7vD1XZYmmfpmUuT6JOUHC3jq3Px
	 YAcrR7XJLonZD7p8ZGq4ji9mU9socRBwOyqf1aCp409T/uB+R+7mgJaY1COCmsLsse00Y
	 TZBcwWOtjjDBMeMSULxske+ziElU5h4As+jo/WrpXBh9mnC7RbYMVWMVGxHWRWqaa/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793398;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=boNL/zTA+PW65mRaWpl3m6PBV3mSs+8D7KXshWu1VoE=;
	b=wnGqliv520Zszprs01uNo/Uqh6r+6PefoIwHuQtAHACF5NjvI0uUpNCnkJTrD4sSdQ8K
	 SvmHaZ5lVUoQ3Qfzcp6l3uMJCpvy+qOusxgNyUcIXeDuUaedf+SPPMtb0A5w5TiUz9/gt
	 /Ht6yuPXyDecsC5jg9e5+cXysTAozLH8AyYZ6DIS6VgHEXv1NEI/icj6rBQznXuevImJT
	 tH1d4l7ES2mREwY5M4V9kk7iCW/gTHz6kowUjXBuzt/KVTrMstJuAyVATJv1obhexrj0D
	 Pixkldlqf78HcVMddueOSVif2hTBXYSmVflBj5keP8Lf+NIFuuOo6v/CCTJT+EF6PLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=os7U5zFI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E8B606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=os7U5zFI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F941F0092B;
	Wed,  9 Dec 2026 05:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793397;
	bh=boNL/zTA+PW65mRaWpl3m6PBV3mSs+8D7KXshWu1VoE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=os7U5zFIpPzL9PH8vbczcw5D0Ne+f0w5RlCwpeDJzWVnz76/Be0avAbgXhor61Q/T
	 v0k5BujH1GdNrmXKczqhCqNy6xKIfrU1OUy4lYa+Y13Z40hcmZymFwUP0+epCiYcvS
	 cWRd36LgPRQFr0noYMkfav44peQPT2rpViWjMydw=
Date: Tue, 08 Dec 2026 21:16:37 -0800
To: mm-commits@vger.kernel.org,zhengxingda@iscas.ac.cn,kuba@kernel.org,
	uwu@icenowy.me,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261206091128.1650809-1-zhengxingda@iscas.ac.cn>
References: <20261206091128.1650809-1-zhengxingda@iscas.ac.cn>
Subject: [merged mm-hotfixes-stable] mailmap-map-all-icenowy-zhengs-mail-addresses.patch removed from -mm tree
Message-Id: <20261209051637.98F941F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mailmap: map all Icenowy Zheng's mail addresses
has been removed from the -mm tree.  Its filename was
     mailmap-map-all-icenowy-zhengs-mail-addresses.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Icenowy Zheng <uwu@icenowy.me>
Subject: mailmap: map all Icenowy Zheng's mail addresses
Date: Sun,  6 Dec 2026 17:11:28 +0800

Map all mail addresses Icenowy Zheng had used to the personal mailbox
prefixed "uwu".

All these mailboxes, except the one of Sipeed (which was only used
during a summer vacation internship), can accept mails now.

Link: https://patch.msgid.link/20261206091128.1650809-1-zhengxingda@iscas.ac.cn
Signed-off-by: Icenowy Zheng <uwu@icenowy.me>
Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jakub Kicinski <kuba@kernel.org>

 .mailmap |    4 ++++
 1 file changed, 4 insertions(+)

--- a/.mailmap~mailmap-map-all-icenowy-zhengs-mail-addresses
+++ a/.mailmap
@@ -400,6 +400,10 @@ Herbert Xu <herbert@gondor.apana.org.au>
 Huacai Chen <chenhuacai@kernel.org> <chenhc@lemote.com>
 Huacai Chen <chenhuacai@kernel.org> <chenhuacai@loongson.cn>
 Ian Ray <ian.ray@gehealthcare.com> <ian.ray@ge.com>
+Icenowy Zheng <uwu@icenowy.me> <zhengxingda@iscas.ac.cn>
+Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.io>
+Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.xyz>
+Icenowy Zheng <uwu@icenowy.me> <icenowy@sipeed.com>
 Ignat Korchagin <ignat@linux.win> <ignat@cloudflare.com>
 Igor Korotin <igor.korotin@linux.dev> <igor.korotin.linux@gmail.com>
 Ike Panhc <ikepanhc@gmail.com> <ike.pan@canonical.com>
_

Patches currently in -mm which might be from uwu@icenowy.me are


