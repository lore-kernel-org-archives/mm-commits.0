Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065576;
	b=bCovneehYT9qZip6QuGtBHUAx2WHKhY9Z3qt9u0laBr128pXjqjVDN1hu8xqTFmAtIs2
	 +bKrf+/ZqLHXDZqgvysMsXoLSl3RLTpv/B7RkKve//M5FiyenqjSYD3RH5UyCqAb5P6Lv
	 JNQ3leJn6/jiEhoUSPKluyJOM9Qyfc/q/XdSHRNYZh7fKoHcHLO39FiP2ke4Tjdh4Ob3d
	 9a21crLuVRbVEnqkSo0fjuaXUWu0QgQ8w89GmAmwTN+3j53anfkAw4NId2zZd+EHybT/z
	 1rB0Efqf49/PXpTTFkmCEzqWx+xOsE5gqwwCtK2Yy91QcHa0oO5ODELxSutOU/SFvWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065576;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=AMXnix88+jo5DSNECOIscIdYdCJiFLLF01HC2H2ImZg=;
	b=3vV67sGkHBgafQh/PwSpt2a739Db0kjIg22J1NOoWWPt15ApA2JP9HbRwS9c/6jd2KiZ
	 pCfQ219WXI4ofl7MDvU1wnLlDHtB6h5gbcemN2IGM4HpVTqWbfBVr/U5qYvcCN4DUL1ef
	 LNBSLQB6tjGVoklNU3z3L4JFgYQBWlCDCeSLTHqtR6e0RAtcUZlLWMMOzZcfM9LVNu9Hk
	 uhV2RTF4IHPgDY0jje3MnGC33erY+YZsl1jpaDRhgTF4ZH6dsjd0VNs+dUY6ymJ8aj72Y
	 NXagVCCBch3nTCzw4l0QPAZWXsUjTlFnd7vkrDB9BifZBr9Ju4V1alEGIROg9tzVvEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lwR8OwRS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9EE606A327
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lwR8OwRS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D871F00936;
	Sat, 12 Dec 2026 08:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065576;
	bh=AMXnix88+jo5DSNECOIscIdYdCJiFLLF01HC2H2ImZg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=lwR8OwRSTd41iBaSlo9W7/5PINZTKac5uFB1Rxi4k+lxwPWFnTlyx01wcUxoPTQ2F
	 ScEtE0ctRutNM0/nqPfILIrzQr8TMHyLfM4AnjnEXSMcrxnxIhPGXeb/ZhU2o7bD/2
	 09DAUk9CW4pR9JosfXEHv4FwME0RjyWUmNlnbayQ=
Date: Sat, 12 Dec 2026 00:52:55 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,rppt@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202113847.1412019-1-rppt@kernel.org>
References: <20261202113847.1412019-1-rppt@kernel.org>
Subject: [merged mm-stable] mm-secretmem-disable-memfd_secret-if-secretmem_init-fails.patch removed from -mm tree
Message-Id: <20261212085256.46D871F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/secretmem: disable memfd_secret() if secretmem_init() fails
has been removed from the -mm tree.  Its filename was
     mm-secretmem-disable-memfd_secret-if-secretmem_init-fails.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: mm/secretmem: disable memfd_secret() if secretmem_init() fails
Date: Wed, 02 Dec 2026 13:38:46 +0200

If kern_mount() fails in secretmem_init(), secretmem_mnt holds an error
pointer, but secretmem_enable remains set.  A later memfd_secret() call
then dereferences secretmem_mnt in secretmem_file_create() and oopses.

At fs_initcall time kern_mount() of a pseudo filesystem realistically
fails only when a memory allocation fails, so this is unlikely to happen
in practice.

Clear secretmem_enable when kern_mount() fails, so that memfd_secret()
returns -ENOSYS as if secretmem was disabled.

Link: https://patch.msgid.link/20261202113847.1412019-1-rppt@kernel.org
Fixes: 4eb5bbde3ccb ("mm: fix dereferencing possible ERR_PTR")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-ad411cd2-f343-445a-b61d-9fb3eb712762
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

 mm/secretmem.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/mm/secretmem.c~mm-secretmem-disable-memfd_secret-if-secretmem_init-fails
+++ a/mm/secretmem.c
@@ -362,8 +362,10 @@ static int __init secretmem_init(void)
 		return 0;
 
 	secretmem_mnt = kern_mount(&secretmem_fs);
-	if (IS_ERR(secretmem_mnt))
+	if (IS_ERR(secretmem_mnt)) {
+		secretmem_enable = false;
 		return PTR_ERR(secretmem_mnt);
+	}
 
 	return 0;
 }
_

Patches currently in -mm which might be from rppt@kernel.org are


