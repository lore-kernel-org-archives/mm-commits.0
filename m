Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946187;
	b=JDmwmd5Z6765PHFGE0C1FTF5ZGXrJsoMNTzP/a6K0h0WJ5O+zMhyuUJ5u5kxJvi8Bqgh
	 ro+DXO1gtlNHWai6WvtjsbhW43r0qF4QHo5xpyYxzlHtQNZI5JX4Gvo/wIYsK9x4I+5hF
	 t2jFUehpH9uDOeGCynqGOerdaFyv+TfmWDZ8jkYm3K3HPNHzkHTSj3T+/xaX8HUPxMhh6
	 ftr38Cspo00D0mmb1iOEkuOWJ7l1IimqwEkN95FIpTED3XISDRP00Y/DqGWP/soIT9HWg
	 puUZwCbOeMTh5Ww+H8DdckoTlyo8dJ903Z+5ZaKKLlIspEte875OS/81lozjVubH4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946187;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=j4jYBUCBQI5jcZLQ3QFhU1PVEM5f4H3tAoJLb8rSens=;
	b=BAMnJ59fPIdYD+Nn3U7QL4nyqUjiBkVQWZg5YSXD+GpokvfDKwsHTn3MelSRBZ7yxBDU
	 V8+oOy1bFqKY9rsR7qxhu7WUJipvZz1/eNe01+lm8+CBZSpkNBaxMgtEIyJJFzCZULW7Y
	 63aNku5SFYtVzMUs8arajHj8nvTRoxSwzPFMU0eOzYsAEhXrMVSHQeEanPuZKNdgaW6Fw
	 D04gM/aIZe77qLdrF9O+wPEYsntu+UKPFiCN8Ld0zQ933bxQtzpCNOrNvKYKxlmnIFIpj
	 NI2Q420ookoCa3arekyIIibJ2lNZpHEAn1a8DSNkX43bd5Yxc9s6+kiApZpMXK6maTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=s4vq9gwD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B6C606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=s4vq9gwD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E44E71F0092B;
	Thu, 10 Dec 2026 23:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946187;
	bh=j4jYBUCBQI5jcZLQ3QFhU1PVEM5f4H3tAoJLb8rSens=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=s4vq9gwDF4v7xbTMkTAjEz6wTsg73A4p0zLlDxWa496Vuwa+a1qaCVlTvkQQw3rUS
	 5/NjgRwFIA3Hyiu6+Y84sPwc3WL3cGuq7PuFz5xXxe0soSVmiz0JcnyRB/p4LLWh7c
	 anMTBEiOAShZi3/hTCA6ck3OnHNBLXhkaUVjU6Uc=
Date: Thu, 10 Dec 2026 15:43:06 -0800
To: mm-commits@vger.kernel.org,wfelipe@google.com,ryan.roberts@arm.com,
	rppt@kernel.org,mhiramat@kernel.org,leitao@debian.org,ekffu200098@gmail.com,
	brauner@kernel.org,blum@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114115230.30345-3-blum@kernel.org>
References: <20261114115230.30345-3-blum@kernel.org>
Subject: [merged mm-nonmm-stable] init-use-strscpy-in-do_initcalls.patch removed from -mm tree
Message-Id: <20261210234306.E44E71F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: init: use strscpy() in do_initcalls()
has been removed from the -mm tree.  Its filename was
     init-use-strscpy-in-do_initcalls.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Thorsten Blum <blum@kernel.org>
Subject: init: use strscpy() in do_initcalls()
Date: Sat, 14 Nov 2026 12:52:29 +0100

Replace the deprecated strcpy() [1] with strscpy() to bound the copy to
the allocated buffer size.

Link: https://patch.msgid.link/20261114115230.30345-3-blum@kernel.org
Link: https://www.kernel.org/doc/html/latest/process/deprecated.html#strcpy [1]
Signed-off-by: Thorsten Blum <blum@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Breno Leitao <leitao@debian.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Wilson Felipe Pereira <wfelipe@google.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Mike Rapoport <rppt@kernel.org>

 init/main.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/init/main.c~init-use-strscpy-in-do_initcalls
+++ a/init/main.c
@@ -1506,7 +1506,7 @@ static void __init do_initcalls(void)
 
 	for (level = 0; level < ARRAY_SIZE(initcall_levels) - 1; level++) {
 		/* Parser modifies command_line, restore it each time */
-		strcpy(command_line, saved_command_line);
+		strscpy(command_line, saved_command_line, len);
 		do_initcall_level(level, command_line);
 	}
 
_

Patches currently in -mm which might be from blum@kernel.org are


