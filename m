Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183466;
	b=xraW9nJTjImTg3xxjZ09mVePt2NU/oXUtNs5PvRVMz9vf0wBg0tFWdZGDFyXq5WaJFYf
	 SA0ZTerUYHFIZuyCgnc3zNB09l0jvXca9oFexrIzHGYnYA4dBPTONGf1s6FQSzO3Ld4V1
	 YctKR+qdcTj6x9UhmHZJia8u57DvZs7nRphoXGjE+fP1AVdgG2qqCXNtzx3WmQeHre+Fi
	 kal+CFfhsYOpecWx3Z6qSsEAlAOO+zrMEo6Ek+gPcoYf6RCR3qevhWpNvDQx0rI3GqKe4
	 quIEfBse+FiGD84pgdZCk1brtCUKDL25Ukau1Oj8IUvxTpV6/mPexBfpzBenX18Jw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183466;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=sf7E62ltnkCNTEwbaQe9pfs7ZbNxQepxaC7EcJYHlgg=;
	b=ZCfEPhwb819LnDSK/KqF0MwnEvWHuExPBxHamDdFnysWFKqPZSHdgBmrxNfdufnl9q5G
	 hVmlpM2PA8pG+zyO92ALg/2S6CYxgUCF64RPxWl42RbDgbJQFV0uvef7OxkxzD0ArNNe0
	 jodEr/C2knfn/PQwhmTs0vSBNL8ZmkXvLwkg0sfHnSdytiga8Obss91qRRk1WyBYUj77d
	 T1OtQzPEzDNKHdTNlh1yduqsrjJjEQzaN7oxc7wZOmZnPc/1ry8jXslHMUtCPNot9uv/Q
	 iTKc8bf8Nbwd/4/Va24ftED+IlZ/nTUqzE3uLQelq8+0fJ5qQPBtPcO3gIRYWC5RZWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AjqtafMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601A7606A323
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AjqtafMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28DA61F000C1;
	Wed,  2 Dec 2026 03:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183466;
	bh=sf7E62ltnkCNTEwbaQe9pfs7ZbNxQepxaC7EcJYHlgg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AjqtafMR2TSzaxkF6Wr7pvCnq0gF2/PdiwKtVdcDt578jgAApPmaal0ZgmcaESpoI
	 Q5uYbUibsg90BytmYb+9DsBC8hDSKVrh0LK29SRq8knps2zukcf7A+xoHmcXw46D29
	 fvS+FF0z6T/O5nJls16zD2Jc34Mtvv9e3y1BG50o=
Date: Tue, 01 Dec 2026 19:51:05 -0800
To: mm-commits@vger.kernel.org,s.grosjean@peak-system.fr,mgr@kernel.org,
	kuba@kernel.org,jeff.johnson@oss.qualcomm.com,ehristev@kernel.org,
	cel@kernel.org,alice.kernel@fastmail.im,alex@sverdlin.org,
	lyude.paul@maintainer.cc,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201215148.535215-2-lyude.paul@maintainer.cc>
References: <20261201215148.535215-2-lyude.paul@maintainer.cc>
Subject: [merged mm-nonmm-hotfixes-stable] mailmap-add-aliases-for-my-many-identities-over-the-ages.patch removed from -mm tree
Message-Id: <20261202035106.28DA61F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: .mailmap: add aliases for my many identities over the ages
has been removed from the -mm tree.  Its filename was
     mailmap-add-aliases-for-my-many-identities-over-the-ages.patch

This patch was dropped because it was merged into the mm-nonmm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Lyude Paul <lyude.paul@maintainer.cc>
Subject: .mailmap: add aliases for my many identities over the ages
Date: Tue, 01 Dec 2026 16:51:40 -0500

Somehow in over a decade of working on the kernel, I never noticed there
was such thing as a .mailmap file!  Since this got pointed out to me after
updating my name in the MAINTAINERS file, let's update .mailmap with all
of the aliases/deadnames I've used over the ages.

Link: https://patch.msgid.link/20261201215148.535215-2-lyude.paul@maintainer.cc
Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Eugen Hristev <ehristev@kernel.org>
Cc: Stéphane Grosjean <s.grosjean@peak-system.fr>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Alice Mikityanska <alice.kernel@fastmail.im>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: Chuck Lever <cel@kernel.org>
Cc: Michael Grzeschik <mgr@kernel.org>
Cc: Alexander Sverdlin <alex@sverdlin.org>

 .mailmap |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/.mailmap~mailmap-add-aliases-for-my-many-identities-over-the-ages
+++ a/.mailmap
@@ -606,6 +606,12 @@ Luiz Capitulino <luiz.capitulino@linux.d
 Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
 Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
 Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude Paul <thatslyude@gmail.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <thatslyude@gmail.com>
 Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
 Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
 Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>
_

Patches currently in -mm which might be from lyude.paul@maintainer.cc are


