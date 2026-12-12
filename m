Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065506;
	b=jEf27rQFoH9f4d+S2Wza2LweBpl28ACGXQxoSRE2QRUyozaaBc/Si41BxGiVv/2KrfS2
	 cMAwjSvBNIlnl0qKYiubaUdAwenkLJlDNnLtEvCQKddOhif+Ak8tHVTAXkmyC2XGYyit3
	 SB279ZrgVAF4u8uCD0YnoL2oUUi5M0qda2j3N3fLuyr68ao6P2KX5ZrAf8TKPKzMFTpa7
	 Z2muQ1H+jYX/OWVFpkSPZhExkEy3mn+mYfK4d92rDcoLYj3XTpmJCA5Z/fqW2MO7ztVdX
	 daKAqGdz3OMHAHoKFsTeEWtrcQFRfx+C1r+NpMk+hOqggnjnD6NXi/lExdQX39wv6kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065506;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=iR27GSkFCqzaPpVBPEOoaymtij7CjbTWUzYy19OwhTM=;
	b=aKKUwwyVPXaWcTD8u3STYqchRHe6OPZdTigURzM3aWQPxCvys7x3WNWIb7IS0Ocoa6wd
	 qZ2hp3JEaz/nnrbeKDiuOgp0SQxu+Y2ztqss/OKzPHUwbJGu8xvASgkuUg36KNNYYHmYg
	 bnmjot229Qc1qRLIHGChmkVLldfuTafRK8jijpmuwVX6jgqCGjz36oYsun3k54IKwc0Qn
	 CSMilwKXc0G4I6PAArfc5zgBGrCHAmFJcWRM8XwwlkFM4BxBmyBLyfqhigOtcni0v2xax
	 FdmhmbiyDdZ6PoVRoUWx0d+qB2aDiZSB27XbDa1Z8qb6bTwEaRUmKCFKBXZicpWSvIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lcGN9HqQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD696606A33F
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lcGN9HqQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8795B1F01570;
	Sat, 12 Dec 2026 08:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065506;
	bh=iR27GSkFCqzaPpVBPEOoaymtij7CjbTWUzYy19OwhTM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=lcGN9HqQ0hKBu6Nrhob7IjBNpuGGVmmbaku5cweu7AuvkF+B17pUkpSZ+L7sK/Qy7
	 bztWrUkof0934l5NFgRljgQvIh/0WnwRM/H+8PUE8UYR/m25Sjeh+eVzjIE9i1mSnR
	 zxtl9aKs3U3Eoj4bG1BOEcZb3KPbtzKIfZPoUJTI=
Date: Sat, 12 Dec 2026 00:51:46 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,enze.li@linux.dev,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129190152.89889-4-sj@kernel.org>
References: <20261129190152.89889-4-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_show.patch removed from -mm tree
Message-Id: <20261212085146.8795B1F01570@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_show.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
Date: Sun, 29 Nov 2026 11:01:50 -0800

Update kdamond state file read handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.

Link: https://patch.msgid.link/20261129190152.89889-4-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Enze Li <enze.li@linux.dev>

 mm/damon/sysfs.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_show
+++ a/mm/damon/sysfs.c
@@ -2309,6 +2309,8 @@ static ssize_t state_show(struct kobject
 			struct damon_sysfs_kdamond, kobj);
 	struct damon_ctx *ctx;
 	bool running = false;
+	enum damon_sysfs_cmd cmd;
+	int i;
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
@@ -2319,9 +2321,15 @@ static ssize_t state_show(struct kobject
 
 	mutex_unlock(&damon_sysfs_lock);
 
-	return sysfs_emit(buf, "%s\n", running ?
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_ON] :
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_OFF]);
+	cmd = running ? DAMON_SYSFS_CMD_ON : DAMON_SYSFS_CMD_OFF;
+	for (i = 0; i < ARRAY_SIZE(damon_sysfs_cmd_names); i++) {
+		const struct damon_sysfs_cmd_name *cmd_name;
+
+		cmd_name = &damon_sysfs_cmd_names[i];
+		if (cmd_name->cmd == cmd)
+			return sysfs_emit(buf, "%s\n", cmd_name->name);
+	}
+	return -EINVAL;
 }
 
 static int damon_sysfs_set_attrs(struct damon_ctx *ctx,
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

