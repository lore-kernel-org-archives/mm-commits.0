Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065505;
	b=uRK5XUQkta1K4UugtZmysN171VdbA4HbDhV336qBqghgnlzRf8CGVNSOY8NUEunja+vh
	 rO47BTqlNFkrpQZCyIATVUy8AmFdLnY1vptCW4Ok0j/l1qdrvTMf0xBIk2GRvCQWp0Oyo
	 UnjqjS22WyIaG5hBJwANQ6oGG4rFf5iI2VSWLidCKKwN6b5sTbigHThCsi3t1wTlovgXO
	 dod0QD7BxaId3H1MLNMtc2MXiO2TyLKWuJHqFFcbOZYl8smSudl8vfViQ8eBi5AUbozuW
	 USzHJfXJeZlW0/aqwPzpx75Nqx9xRhcRr0+7wK/P8GCAkM5a0wY6XXGsrwupVhixTyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065505;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gaudprh6DYIDLWJIJ58OZThi/A7XDKQHb/9ELTfFmVo=;
	b=k3ZByJ93taVJycz3tInfkM+MAx6cU6SznVCAfAR0Vsc4gxjhjJOAySF8H9tlMrJbT34K
	 VlxWOh+TtBhgVQt8zYzjO9FvTHPrEzVuWjAQEaQ/AqE879TQ582RfQ7xIpOApSc8o/aJm
	 b4p0b697CY0qTfvriqkgC/5jkhYUF0JGT2/10f5FsH1NA1yH8fyXcV5emrkdVL0rzCn6Y
	 u/HnZ4FUu3K7eUG/5UA88r68YugAr8neNE5mepHAJrhq1Ch41YrUQlQwr5JN9S0YPyOeT
	 U+Z+yXSy1Ry0IMjEyOChTZRFKCCu4lnazj6z2aIl7CxBM0rSjCVkuCvpkaDUg2hLxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=isReAPv9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D007606A32D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=isReAPv9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9721F01562;
	Sat, 12 Dec 2026 08:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065505;
	bh=gaudprh6DYIDLWJIJ58OZThi/A7XDKQHb/9ELTfFmVo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=isReAPv9d2UDGd9OZHAWVGMiaA9FCGM6X0BGN5Cr9zcAarWT6OmTe3LmQnIIEQ0E+
	 V+AecT6m5f3J/3BfBA7z8hWsaX2OcK9QXYihKj/9ak1f0iAIpjhO1WBm4ZFGOK4mhp
	 BathOvEPVFVovhOZVU99tqM3dIH/OTUOaLImsBGM=
Date: Sat, 12 Dec 2026 00:51:44 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,enze.li@linux.dev,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129190152.89889-3-sj@kernel.org>
References: <20261129190152.89889-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_store.patch removed from -mm tree
Message-Id: <20261212085145.3C9721F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_store.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
Date: Sun, 29 Nov 2026 11:01:49 -0800

Update kdamond state file write handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.

Link: https://patch.msgid.link/20261129190152.89889-3-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Enze Li <enze.li@linux.dev>

 mm/damon/sysfs.c |   11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_store
+++ a/mm/damon/sysfs.c
@@ -2848,14 +2848,17 @@ static ssize_t state_store(struct kobjec
 {
 	struct damon_sysfs_kdamond *kdamond = container_of(kobj,
 			struct damon_sysfs_kdamond, kobj);
-	enum damon_sysfs_cmd cmd;
 	ssize_t ret = -EINVAL;
+	int i;
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
-	for (cmd = 0; cmd < NR_DAMON_SYSFS_CMDS; cmd++) {
-		if (sysfs_streq(buf, damon_sysfs_cmd_strs[cmd])) {
-			ret = damon_sysfs_handle_cmd(cmd, kdamond);
+	for (i = 0; i < ARRAY_SIZE(damon_sysfs_cmd_names); i++) {
+		const struct damon_sysfs_cmd_name *cmd_name;
+
+		cmd_name = &damon_sysfs_cmd_names[i];
+		if (sysfs_streq(buf, cmd_name->name)) {
+			ret = damon_sysfs_handle_cmd(cmd_name->cmd, kdamond);
 			break;
 		}
 	}
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

