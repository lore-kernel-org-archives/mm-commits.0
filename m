Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795065;
	b=199Mh8WoKyPGm2g3+Dtr6Pg7IptYvMarbS5Xbh/w9/TxtG/EM2lTGKU1QEDN4TrJEfOl
	 5u/cHzFs6bU93aRgdrYAuuxkY0uzYERPRjoSXhbnjGznlLrKPFUSSTxjFKkqG5JvcuM6F
	 DDdjL46a8WJowEgnpnhQytkPqHVC/siEoL/c7Vf2tC2QKXPjmbeJuKgj3oWk4FsJDyZA7
	 vqq1fJ4Hnp8BKuYlsFPNhpUcSuoj+C6qFKuJdQ9NKV8yOzf5t3CGzzMkjwS8aMUJD3WRE
	 Zaz2PabDKsHn5u7DNqd8EhnGB+bFo3+Kbq8riWzz8d32EhTvFmSt/IfL2dSbpi0meqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795065;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QP56oD3uD3rKf6AaWO6ep2FSiVkK1ZtuvG45PMFWkQ8=;
	b=fmrGI7FZyKmpVGoO7GiWW03rqJFbxVKRAKEhsgCVlwc0LiWo6yniNZy+t4v1YVzFS2LT
	 0nCmG7g31lb5SlTs/rtBBa27sQPxUArT9skjqDq4Q+CBlV9Dssj34BFgp7kaNLJLN6Z5B
	 q3nhk0K1iL43vnNncLT66lVa3Pn4UiDnmJAVBcLKYbKyzBiXOyEjhx3YailapemKBT1m8
	 D7iknDxqXBiOmvaU3eMkX/ZoCJ/3bW+hH1Y0ySGiA/AewxlOTEEo+LAkTxIeGoeFaPqUv
	 2Q2VlW6MTHJ+ljt2DvcCQdi+tSXY1SRUkM/eWE4bQtKqGHbBEa839RzwpELuOAkLk8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VBxPFSsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A34606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VBxPFSsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30D31F0092B;
	Wed,  9 Dec 2026 05:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795065;
	bh=QP56oD3uD3rKf6AaWO6ep2FSiVkK1ZtuvG45PMFWkQ8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=VBxPFSsE5J3rIbXmaJ8DI/kp5PRIXPVyLqcLAwZU+3gVXr/PoQH7SwXyaKtyRLmXl
	 XAyCYVaw8NNhIZ/KlyVw39m2Z35GwgZ4/1cUgN3OpgQW7MG5V1Hsv/z9Wgzff7oVKz
	 sxdkmzIzeFFlb9md61PHDKeu8m4jAGOHbz2HHJDg=
Date: Tue, 08 Dec 2026 21:44:25 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,akpm@linux-foundation.org,
	zhangchujun@cmss.chinamobile.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104073328.1737-1-zhangchujun@cmss.chinamobile.com>
References: <20261104073328.1737-1-zhangchujun@cmss.chinamobile.com>
Subject: [merged mm-stable] mm-page_owner-use-%u-to-print-the-stack-depot-handle.patch removed from -mm tree
Message-Id: <20261209054425.A30D31F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: page_owner: use %u to print the stack depot handle
has been removed from the -mm tree.  Its filename was
     mm-page_owner-use-%u-to-print-the-stack-depot-handle.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: zhangchujun <zhangchujun@cmss.chinamobile.com>
Subject: mm: page_owner: use %u to print the stack depot handle
Date: Wed,  4 Nov 2026 15:33:28 +0800

stack_record->handle.handle is a depot_stack_handle_t, i.e. an
unsigned 32-bit type. Printing it with %d may display a negative
handle when the extra bits stored in the upper part of the
handle are set, which confuses the users of the page_owner_stacks
debugfs interface.

Use %u instead.

Link: https://patch.msgid.link/20261104073328.1737-1-zhangchujun@cmss.chinamobile.com
Signed-off-by: zhangchujun <zhangchujun@cmss.chinamobile.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

 mm/page_owner.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/page_owner.c~mm-page_owner-use-%u-to-print-the-stack-depot-handle
+++ a/mm/page_owner.c
@@ -1089,7 +1089,7 @@ static int stack_print(struct seq_file *
 			seq_printf(m, " %pS\n", (void *)entries[i]);
 	}
 	if (ctx->flags & STACK_PRINT_FLAG_HANDLE)
-		seq_printf(m, "handle: %d\n", stack_record->handle.handle);
+		seq_printf(m, "handle: %u\n", stack_record->handle.handle);
 	if (ctx->flags & STACK_PRINT_FLAG_PAGES)
 		seq_printf(m, "nr_base_pages: %d\n", nr_base_pages);
 	seq_putc(m, '\n');
_

Patches currently in -mm which might be from zhangchujun@cmss.chinamobile.com are

selftests-memfd-close-fd-in-sysctl-helpers.patch

