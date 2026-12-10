Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946217;
	b=LnAZUgxvCPkFf2BKpTOyUhTUftdygIZ531/DB96ECTk4QKWJl4ETqd5Ik/M9eoWIg/d5
	 w7MK+NWxrcR3n1PZZXue/KMOqOBF9F9IrOi+s9vWCUmhLCLWMSWUKnDXyEKx4xOfS7UZ0
	 IpU3yxDpX/N2IS1HpG7gtaWyVA14c4sggWYwCbqLhWs7QkAntLwTc6bEN+9/oRJAyBd+L
	 5gNtxxar4p9y7tGgRO92AoLv8NbSrlCGAvRsDvDbARbC+scoVXSsWTlbfQqp7NOspBIqV
	 dLhgZDDL7/GqLO5qQNLVSLC0SmUyr6VIYiCdp34RLz6JD2VKV4421Fr2V6scwg1JcMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946217;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=JLk12ubnAKHQMpurv35I+Jtpz6B0i2/TBEwhaD2LQ/k=;
	b=hbx6VfIYjQHhhr3uZYEW/IkJ+9K6dlPNcY1Oraqeo/l5w4wxhj0OkcwhPhThbI2U380V
	 2mkEXZtlIUHzahsnXATzK3Ud8rPPOKDojax5tOJIXDe1PZLQtg+Xqgf5F5TUN7QVop3zn
	 gIBc3ZbwPBwZe3Xl4N7kRk+nEc4OqRwqOKiXrr8kJ/UTtLacUWrMC7ctxZaq9PMwTdNrv
	 bFycJ3fC8tTIWR4fzzdnlpEPs+HEf4DbS6DfYd5//q/FYUJHB5a0miOwdpO3FPg82UHRa
	 7SO0fHbSKs5JDMcnqJKJxJWu6NwKOLGMQWUXKwWkdv91Ud8WkMK1dJb5qXMMKZQQIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GtXpakf8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B79B606A31D;
	Thu, 10 Dec 2026 23:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GtXpakf8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035581F0092B;
	Thu, 10 Dec 2026 23:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946217;
	bh=JLk12ubnAKHQMpurv35I+Jtpz6B0i2/TBEwhaD2LQ/k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=GtXpakf86KmU/AUOmH3YMmKPw9OCKjDYMrF9YifFWHoBv1kxrqVrWYag42/oEWufh
	 /3dQG04bvKtNL/suKpXWClZ7/WEHvOJ7YJFgRGIVfQ/UrGOq1SeEcLVXemf/mBvuru
	 Rbepo/RNOnyRQs08HvzsRod/XrSjBdbKkqp7nO68=
Date: Thu, 10 Dec 2026 15:43:36 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,shyckless@gmail.com,
	mporter@kernel.crashing.org,kaixuan.li@ntu.edu.sg,alex.bou9@gmail.com,
	stevewong@hust.edu.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261119-rio-v1-1-3cf63c5198ff@gmail.com>
References: <20261119-rio-v1-1-3cf63c5198ff@gmail.com>
Subject: [merged mm-nonmm-stable] rapidio-use-file_ns_capable-when-checking-config-space-read-access.patch removed from -mm tree
Message-Id: <20261210234337.035581F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: rapidio: use file_ns_capable() when checking config space read access
has been removed from the -mm tree.  Its filename was
     rapidio-use-file_ns_capable-when-checking-config-space-read-access.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Suyuan Wang <stevewong@hust.edu.cn>
Subject: rapidio: use file_ns_capable() when checking config space read access
Date: Thu, 19 Nov 2026 04:08:00 +0000

rio_read_config() limits reads to the first 256 bytes unless
capable(CAP_SYS_ADMIN) succeeds.  That checks the credentials of the task
doing the read, not those of the task that opened the file.

The config attribute is mode 0644, so any user can open it.  If such a
descriptor is later read by a task that has CAP_SYS_ADMIN, the read covers
the full maintenance space.  The allowed range follows whoever happens to
read the descriptor instead of the credentials it was opened with.

Use file_ns_capable() with init_user_ns so the check is made against the
credentials saved in the file at open() time.  A descriptor opened without
CAP_SYS_ADMIN then stays limited to 256 bytes whoever reads it, and a
privileged opener can still hand the descriptor to another task.

This matches pci_read_config() in PCI sysfs, and the PCI procfs change in
commit f82f53e75eff ("PCI/proc: Use file_ns_capable() when checking config
space read access").

Found with a static analysis tool and checked by hand.

Link: https://patch.msgid.link/20261119-rio-v1-1-3cf63c5198ff@gmail.com
Fixes: 394b701ce4fb ("[PATCH] RapidIO support: core base")
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Cc: Alexandre Bounine <alex.bou9@gmail.com>
Cc: Matt Porter <mporter@kernel.crashing.org>
Cc: <shyckless@gmail.com>
Cc: <stable@vger.kernel.org>

 drivers/rapidio/rio-sysfs.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/rapidio/rio-sysfs.c~rapidio-use-file_ns_capable-when-checking-config-space-read-access
+++ a/drivers/rapidio/rio-sysfs.c
@@ -123,7 +123,7 @@ rio_read_config(struct file *filp, struc
 	u8 *data = (u8 *) buf;
 
 	/* Several chips lock up trying to read undefined config space */
-	if (capable(CAP_SYS_ADMIN))
+	if (file_ns_capable(filp, &init_user_ns, CAP_SYS_ADMIN))
 		size = RIO_MAINT_SPACE_SZ;
 
 	if (off >= size)
_

Patches currently in -mm which might be from stevewong@hust.edu.cn are


