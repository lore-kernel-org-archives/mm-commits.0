Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794985;
	b=4e0EuBsPhelpoJSiZqr/DY736l5rL3XQk9bhGDX7jpScPJAz1amDzqQEUFzmlRiK4Q8a
	 Sw+2GVXanrKb5Q3N4nUi2wOxVM3FOzCuTPTLrUCApqslQggQg1PAW6abOh6Gf5vQ19WPs
	 YL/uWW7smHQshbRo4MSr7iid2Ypghp1rqmfKfOS8edhY4r2YDHT3hlgaS03saznVrS/Ew
	 uKkeIX0tHPeHYkUnY+/Dbh/YYaNCEmbyrKFKZHH6O0XgzQd8IIMUrzpwHBEClmpMC1DUe
	 U/tuus4uDyw8tTEgMnbcZ4A8ROCY3RMpILpg9rM8wCvGlOLVW7UtBJe8xEMFqDYo/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794985;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=epKm9UunMXXvyXEUPJ17T6FNdxAQkV1ZEy7fYlUOn3s=;
	b=YHrmRl6Xoni7EBov1gEyvWxO+DyTRakaGUaBOsLc8YrqzjRoxc31nAK3yKv3u1Pdvh5v
	 1XjBXdD6M5Ae0IgXq0X5a50kbd8PlnURhVjufENM2pDbeYGn0GlBjGsd44NCV8D9wzkSL
	 uv27tzY+fs2DK8OhtIsx+fG6wXLldIK4B/EbX/XtxN4xbvaBp1tWSHeEdJ4QVL9YEZTFx
	 +EbrN25RoIFxsoOGID5tpToJhqegV40ISfmaam2mfJC5jWWlZ0GHP0rHl/+cZl1d2nNDW
	 MslYBKYtdvmMwXgxwiDZKhIYTADeRZzLxcssBNlODuptHxQhM3EWZ0ZAZwDHlIONrtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=a40kHT69;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682E4606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=a40kHT69
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD421F0092B;
	Wed,  9 Dec 2026 05:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794985;
	bh=epKm9UunMXXvyXEUPJ17T6FNdxAQkV1ZEy7fYlUOn3s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=a40kHT69DO9DtaKPy3yFvFXncJR8krnYLsI6UJ10D+5L+dlm85gF3dJA7bZmFXqU0
	 HYqRBqKzlCNmCOIHmV9SJnHM8WqMxb7m64rPf8OfDaSLTvgv9qaq0Q8hZGkp1JVN2V
	 Qr2SNO76a2SdPWjEUUAU/V+NTPVc53wGKpnQiVNA=
Date: Tue, 08 Dec 2026 21:43:04 -0800
To: mm-commits@vger.kernel.org,med08elkadiri@gmail.com,hughd@google.com,
	danielzgtg.opensource@gmail.com,baolin.wang@linux.alibaba.com,
	krisman@suse.de,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261020035917.693478-1-krisman@suse.de>
References: <20261020035917.693478-1-krisman@suse.de>
Subject: [merged mm-stable] shmem-report-casefold-setting-in-mount-options.patch removed from -mm tree
Message-Id: <20261209054305.2FD421F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: shmem: report casefold setting in mount options
has been removed from the -mm tree.  Its filename was
     shmem-report-casefold-setting-in-mount-options.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Gabriel Krisman Bertazi <krisman@suse.de>
Subject: shmem: report casefold setting in mount options
Date: Mon, 19 Oct 2026 23:59:17 -0400

For shmem, casefolding is a mount option.  Report the current encoding and
casefolding flags in /proc/mounts, so userspace can easily check if
casefolding is supported withour relying on parsing dmesg or trying to set
+F.

Link: https://patch.msgid.link/20261020035917.693478-1-krisman@suse.de
Signed-off-by: Gabriel Krisman Bertazi <krisman@suse.de>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Daniel Tang <danielzgtg.opensource@gmail.com>
Closes: https://lore.kernel.org/linux-fsdevel/5193732.31r3eYUQgx@daniel-desktop3/#R
Tested-by: Mohammed EL Kadiri <med08elkadiri@gmail.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>

 mm/shmem.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/mm/shmem.c~shmem-report-casefold-setting-in-mount-options
+++ a/mm/shmem.c
@@ -5202,6 +5202,17 @@ static int shmem_show_options(struct seq
 		seq_printf(seq, ",grpquota_inode_hardlimit=%lld",
 			   sbinfo->qlimits.grpquota_ihardlimit);
 #endif
+#if IS_ENABLED(CONFIG_UNICODE)
+	if (root->d_sb->s_encoding) {
+		unsigned int version = root->d_sb->s_encoding->version;
+
+		seq_printf(seq, ",casefold=utf8-%u.%u.%u",
+			   unicode_major(version), unicode_minor(version),
+			   unicode_rev(version));
+		if (sb_has_strict_encoding(root->d_sb))
+			seq_puts(seq, ",strict_encoding");
+	}
+#endif
 	return 0;
 }
 
_

Patches currently in -mm which might be from krisman@suse.de are


