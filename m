Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946188;
	b=t1U9hQltBPTNKx4LnUbree718En0ZkqHUNsqC7YKrwGVt6PDOrqUfHnOURkImIFdEQ+J
	 jOUQHNYKJPVi81gO7sqlUwhLBrDR8Q1zd7OWcD6i7wWyRwGNfPh0WlXRC9O/XiPynCWMd
	 o4NYBKscvsqcQQLZ5ZVhY1pi4q544WcSiYoIWxs1+8Fs7irHfRv8NPW92Mg6Ycbhkmg/r
	 eUmMdTVVNPra/CBoNdr0xsu9cGp0t8+Ys1692MOwLZbpxaPNz/8lH8Cgv7nuxdfSKRPXT
	 21CHsmc7Q+M0wDXImipIoeeJ04e52W0kyV5+H37WdoxY9/fQ6zeDWKfQ/uFoZ4/R3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946188;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FJX24g+K+kmUKDs9iEc/1iK3Ll9DgppUF9my3ttASAE=;
	b=osYWAQ06Oi6XyX+SNyoabieRexvhpc3ByatEa+Bmk0Nm0vMhFy4f/IunwvGd6dM2knLs
	 QyckiPuGmvlIRdzRcecFehGsp6xo/A7/kdGMBEhi1Z0kYQtsdh2PoTYkCcS+kOUbjgY6B
	 BcTm+7SHv7/t859Lu91yhXprz21/4HzNrYAYsxgVzGI0Jq6HguUfjSG+tCQ/xP8GGwEf5
	 dumJL4VXAWe59GWaZnthbPo3llPj5/ISjSTulC44ijnIl83R5vBKOjuG7sw2zKTogXH0G
	 tlXQzl+mF/XP9dUVtZZAGeVg0SmuzmIxrbPasD6bzuuBPWicpLA/6Aq2sU9JCgKVykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pORhE7iV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71088606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pORhE7iV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2CB1F0092B;
	Thu, 10 Dec 2026 23:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946188;
	bh=FJX24g+K+kmUKDs9iEc/1iK3Ll9DgppUF9my3ttASAE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=pORhE7iVFY3wCXIpo4PAt6q1JLcB1dxglcdqSWfbFF2RMA6DfeLwroPFm65R7c9xC
	 U7Dx1cmPQYWHRYNghnoS91CoiBPJk4BBZgabboHkjUPolfRYb0qGj0UP65KtLfKaF1
	 GgKPZjo9l7f93HxlFqWBQGTb5i+OdFraIP7ohXx0=
Date: Thu, 10 Dec 2026 15:43:07 -0800
To: mm-commits@vger.kernel.org,wfelipe@google.com,ryan.roberts@arm.com,
	mhiramat@kernel.org,leitao@debian.org,ekffu200098@gmail.com,
	brauner@kernel.org,blum@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114115230.30345-4-blum@kernel.org>
References: <20261114115230.30345-4-blum@kernel.org>
Subject: [merged mm-nonmm-stable] init-use-kmalloc-in-do_initcalls.patch removed from -mm tree
Message-Id: <20261210234308.3A2CB1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: init: use kmalloc() in do_initcalls()
has been removed from the -mm tree.  Its filename was
     init-use-kmalloc-in-do_initcalls.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Thorsten Blum <blum@kernel.org>
Subject: init: use kmalloc() in do_initcalls()
Date: Sat, 14 Nov 2026 12:52:30 +0100

Use kmalloc() since strscpy() already NUL-terminates command_line.

Link: https://patch.msgid.link/20261114115230.30345-4-blum@kernel.org
Signed-off-by: Thorsten Blum <blum@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Breno Leitao <leitao@debian.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Wilson Felipe Pereira <wfelipe@google.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>

 init/main.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/init/main.c~init-use-kmalloc-in-do_initcalls
+++ a/init/main.c
@@ -1500,7 +1500,7 @@ static void __init do_initcalls(void)
 	size_t len = saved_command_line_len + 1;
 	char *command_line;
 
-	command_line = kzalloc(len, GFP_KERNEL);
+	command_line = kmalloc(len, GFP_KERNEL);
 	if (!command_line)
 		panic("%s: Failed to allocate %zu bytes\n", __func__, len);
 
_

Patches currently in -mm which might be from blum@kernel.org are


