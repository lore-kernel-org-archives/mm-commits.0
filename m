Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207928;
	b=KnEBtbsxSIQVH+Zs6q/PYpWeRmd2M/5KgmNOx+gilrCRaV+/bv2p+ww6ezb7GqF2AZtk
	 4WpmZ38fMzsab46Va8O7rTvcCQpIBB5v9ebvvltnja+1dN4EubX0hnmSxXG2XbIUBB/QU
	 S2Wv+Mr9YpS0OcvpBZqvFWQpHLi4UmLeq6xPuJL+yB9gSBWAgF1n5i/HMuzvL1HX4wIgj
	 QEI01NVF6i0qf1TSbsosvPcsdq00OxPKslpnprFEf1HvUSQsHkCeosnv+QBn1VN/ZZIk6
	 pUGORwkAe17CXLQ5mVYhNrCZNWPkExby79V1Zw8kE/ro4Fesfh446bB7KuACRQe7kqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207928;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EgZnoTd38WkVZq2DsZL5MEsfRy2liEYA2bLr3jILZdc=;
	b=q5qxnvj5q+YQzQcw/7NyZpzM+/ZWBtCxSTEvXlwRLel8SyMHqknIu1uWzYC3LhY8Z838
	 wAIDUUYwSYoKl/J30tVwzc420tmRjLMksDn6bS0mjOUXUjHS7TIsIn356mvzF17NQN5h3
	 sqY91cnFqQVL9ArS/Z2QJfgsvBnXJOrL5OV31B/V501k9DS6M6iuvhnbkEWjq/72NBooK
	 YSuu9jjW1wBcqF0U4QKJzINC4K+pgMkT+lRe1wJ4d/NQGG4tsj+H0p+UsCfAtcU2H2Ux9
	 Aba/zDNsAQAztKMD1WM9T7jNyAn0mtr5nZzTov3dN7fmU9/r+5xGFCVIpq7mabLN1LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LEnYrwJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556D0606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 00:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LEnYrwJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D260E1F00936;
	Mon, 14 Dec 2026 00:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797207928;
	bh=EgZnoTd38WkVZq2DsZL5MEsfRy2liEYA2bLr3jILZdc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=LEnYrwJZWQL2qE1l35xe4NlX8fSSUNvl7E6Mytsc/bPP8cnDHo3DUcvCH2WeOX2eb
	 G4SdBNTNYqla1crBZJ8bP92wXD/jLiOmjpeSGHoJhZBfbWWwxFLfJ8lO7uAhISz2zk
	 879g+79QLXS83XNxFgJhaSqqKhllLolECv4kZ8AA=
Date: Sun, 13 Dec 2026 16:25:27 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,dennis@kernel.org,cl@gentwo.org,
	ndokutovich@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212201547.38-1-ndokutovich@gmail.com>
References: <20261212201547.38-1-ndokutovich@gmail.com>
Subject: + percpu-add-kernel-doc-summary-for-pcpu_block_refresh_hint.patch added to mm-unstable branch
Message-Id: <20261214002527.D260E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: percpu: add kernel-doc summary for pcpu_block_refresh_hint()
has been added to the -mm mm-unstable branch.  Its filename is
     percpu-add-kernel-doc-summary-for-pcpu_block_refresh_hint.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/percpu-add-kernel-doc-summary-for-pcpu_block_refresh_hint.patch

This patch will later appear in the mm-unstable branch at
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
From: Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: percpu: add kernel-doc summary for pcpu_block_refresh_hint()
Date: Sat, 12 Dec 2026 23:15:47 +0300

kernel-doc -Wall reports a missing initial short description for
pcpu_block_refresh_hint() (mm/percpu.c:765): the comment starts with the
bare function name and has no "function - description" summary.  Add one
so the generated MM API documentation has a summary for the function.

Link: https://patch.msgid.link/20261212201547.38-1-ndokutovich@gmail.com
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Dennis Zhou <dennis@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>

 mm/percpu.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/percpu.c~percpu-add-kernel-doc-summary-for-pcpu_block_refresh_hint
+++ a/mm/percpu.c
@@ -750,7 +750,7 @@ static void pcpu_chunk_refresh_hint(stru
 }
 
 /**
- * pcpu_block_refresh_hint
+ * pcpu_block_refresh_hint - refresh a block's free-space hints
  * @chunk: chunk of interest
  * @index: index of the metadata block
  *
_

Patches currently in -mm which might be from ndokutovich@gmail.com are

percpu-add-kernel-doc-summary-for-pcpu_block_refresh_hint.patch

