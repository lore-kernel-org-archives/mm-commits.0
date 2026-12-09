Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836978;
	b=xSwNMQqS5XbNRNDxJaAZ7NRBkTT2XxZOyTeqC00N9pxm0yNVaQR4jOzJljiTIR8jFgqG
	 sJJNr5ZQQ6rlBwCjnyAr0E1Qrr2e6/tOM3+NMd+xoFZ1V+Z+9zOxN3DIEp7BqVj+Tzh3Y
	 VRMyHqlz0IevqIRLmbWk7Pkm6Pc7omFLZnupV8MDMk1ARFB+svFiY/+OiYx7zuW8UlPl+
	 BT7GDaHd89Rvsqt764OrCEVgKXkKPs14oD3Vx/6JVc+F5RnrrWyslJ2OjGdd11JwVoZm9
	 Oe2FekLZs+Ebq+yRXUM10zuIO/7yzEYzYyFAILq93oKFwmLu732m/pvxQcHlqzsO1ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836978;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MbSKoO/qY6DWVz8ZGv5F3yhO6CzIOL+/tGv33IrD/Kw=;
	b=XiO6ChugLb0QSRqDq/7epj8iDvJobLAFVEqAFLXg8VlMM7rouNwJU+vHWzGuirbF42oC
	 F3jAnbfZxG1raCU664QA8Q4rprd9/3hC5v72Wu0trtUKnEjrYUxikbW+noTgaHZZpXNWj
	 x5zL01CK5dXqKz0icRDqz2ljb/uJtbZ0HS8q23cxvbmaQ4qU0spVgpxRzT0lxOc44IMo8
	 bTE2dpWHFSF4jb/ekgAwrJ8MFFcyORsLBAZ2s/wK4Na6e4WHcOiur5J3HEgIRoM/GgxlN
	 tTAdtKrRCnaD213uiYAjJpIeO6wOkMMuPWIoVlhwPJe+wtIX/AlwwSMJzvfxvugi8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gJtQe4Ku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DE2606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gJtQe4Ku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 814B51F00936;
	Wed,  9 Dec 2026 17:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836978;
	bh=MbSKoO/qY6DWVz8ZGv5F3yhO6CzIOL+/tGv33IrD/Kw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gJtQe4KurCQwvZKymck2142USdjmP7x3b++t6qNshuptos/fbk9vrlu6UNLO5Us1B
	 bPrpRBKcDQ9r9eUp2OwOxfD0RtL10LR9ZeWwwOhMx+R705uYSCJtPCurs8M84AgON7
	 Lsu1e5xBKRr6T+labHC70Q5eGy/4Kvo1/4Mxgubw=
Date: Wed, 09 Dec 2026 09:22:58 -0800
To: mm-commits@vger.kernel.org,balbirs@nvidia.com,brads@mainlining.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261101005743.3022780-3-brads@mainlining.org>
References: <20261101005743.3022780-3-brads@mainlining.org>
Subject: [merged mm-nonmm-stable] taskstats-reuse-na-in-cgroupstats_user_cmd.patch removed from -mm tree
Message-Id: <20261209172258.814B51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: taskstats: reuse na in cgroupstats_user_cmd()
has been removed from the -mm tree.  Its filename was
     taskstats-reuse-na-in-cgroupstats_user_cmd.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Bradley Morgan <brads@mainlining.org>
Subject: taskstats: reuse na in cgroupstats_user_cmd()
Date: Sun, 01 Nov 2026 00:57:42 +0000

cgroupstats_user_cmd() already pulled CGROUPSTATS_CMD_ATTR_FD into na to
check that the user sent it, then indexes info->attrs[] a second time to
read the value out of the very same attribute.  Read it from na.

No functional change.

Link: https://patch.msgid.link/20261101005743.3022780-3-brads@mainlining.org
Signed-off-by: Bradley Morgan <brads@mainlining.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>

 kernel/taskstats.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/taskstats.c~taskstats-reuse-na-in-cgroupstats_user_cmd
+++ a/kernel/taskstats.c
@@ -417,7 +417,7 @@ static int cgroupstats_user_cmd(struct s
 	if (!na)
 		return -EINVAL;
 
-	fd = nla_get_u32(info->attrs[CGROUPSTATS_CMD_ATTR_FD]);
+	fd = nla_get_u32(na);
 	CLASS(fd, f)(fd);
 	if (fd_empty(f))
 		return -EBADF;
_

Patches currently in -mm which might be from brads@mainlining.org are


