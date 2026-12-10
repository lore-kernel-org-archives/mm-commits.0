Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946318;
	b=YM0L4xnE4ty3x6Mi6yWhRUy/uiHNCDKfNY/t3LVYqSKLr0l8FGakM7Q9PTL1xzu9VcKI
	 JZ0WHogiqAthDFPil7aXJTqvGl8xvTAqFanpsjGk8yF0qVRZtNN7jqnR5/SXP47R+DJGI
	 JDhxGs8mEniMpULV+zLUrI5vwYquXuIpZ+3TOKRIvzzjlNJkaL2qicLUWm/DSqfNNwgND
	 aUhJTSCHGFOFqBDVfU5y0iXWHPQurlh72M9MiSBKaSlNla7lmosTcW527V5LX2pubp/rW
	 hQ29s2xhUmNuZ/MJwHWMcGJLcnC1AYuKDxcie8Rf193J/jOzrKqfcEqquZ9ETyQYncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946318;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=OjzIEdLrGpjckXT9YVk8mzD58j02GhNdU7ZcpSr8Mj4=;
	b=D0+AUJv7ZUGlHVA4yDJShzjxGjx8YkG7n70zk2fKMaTfm+vXRsr53fpmgcfqPzZgCUwq
	 uE0kmLsmfbGG8UAzo+GHjK6GsgROG53kZN81TReJ3Ufo+4fThsfRMJrHCiwUgMYWxL3Dr
	 +ouSWCgnvkae+yVmBlGDDEsS3NzrjxEBeLOI/3tbeVYq4LUU9dmdd8TeSx/Tqc0B96qy1
	 8y7W6V0guMVgvpSAEdJLcpCakxbK5SR8HZyUrCk9HcdhszTFawJVffnpKFIOm4oPhwawh
	 j2rEREGKFC83e2cwVXp2PpqMJT7GZhqyjBzszqeubrYzkeXC8N+K4PV2Q8riR7c3L3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lAb4Atvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA42606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lAb4Atvp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349F61F0092B;
	Thu, 10 Dec 2026 23:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946318;
	bh=OjzIEdLrGpjckXT9YVk8mzD58j02GhNdU7ZcpSr8Mj4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=lAb4AtvpGOhS362guOPZVBvWBYty2XW/201Bm6e8wwBMjsf2IhEKftyObT+JcV5Ya
	 /ksW56sdOvNAFxZ8aI1TxsitPzpWL2cJA1x3by77G8lPNDcfgq8B2a0/m/d5ksZN8p
	 7PWmMRtX2I0cfvQncnClWdZAe+rI9WeEXxez/tYI=
Date: Thu, 10 Dec 2026 15:45:17 -0800
To: mm-commits@vger.kernel.org,svens@linux.ibm.com,pjw@kernel.org,
	palmer@dabbelt.com,maze@google.com,hca@linux.ibm.com,gor@linux.ibm.com,
	borntraeger@linux.ibm.com,arnd@arndb.de,aou@eecs.berkeley.edu,alex@ghiti.fr,
	agordeev@linux.ibm.com,wfelipe@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20260818231646.804507-3-wfelipe@google.com>
References: <20260818231646.804507-3-wfelipe@google.com>
Subject: [merged mm-nonmm-stable] init-kconfig-make-config-init_env_arg_limit-user-configurable.patch removed from -mm tree
Message-Id: <20261210234518.349F61F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: init/Kconfig: make config INIT_ENV_ARG_LIMIT user-configurable
has been removed from the -mm tree.  Its filename was
     init-kconfig-make-config-init_env_arg_limit-user-configurable.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Wilson Felipe Pereira <wfelipe@google.com>
Subject: init/Kconfig: make config INIT_ENV_ARG_LIMIT user-configurable
Date: Tue, 18 Aug 2026 23:16:33 +0000

Patch series "init, arch: make command line size and init arg limit
configurable", v2.

This patch series promotes COMMAND_LINE_SIZE from arch/s390/Kconfig to
init/Kconfig to be generally available to other architectures.

In some use cases, such as netboot kernels, rootfs configurations, larger
initramfs setups, require larger sizes.  While for embedded workloads, it
can be reduced to save memory.

Since COMMAND_LINE_SIZE can be larger, it also makes sense to allow
INIT_ENV_ARG_LIMIT to be configured.


This patch (of 2):

INIT_ENV_ARG_LIMIT is defined without a prompt string (`int`), making it a
hidden Kconfig symbol that defaults to 32 (or 128 for UML) and cannot be
configured in `make menuconfig`.

Now that CONFIG_COMMAND_LINE_SIZE is configurable across all
architectures, users who select larger kernel command lines (e.g., 4096
bytes) may pass more than 32 command-line arguments or environment
variables (`foo=bar`) to `/sbin/init`.  If INIT_ENV_ARG_LIMIT remains
hardcoded at 32, any argument after the 32nd sets the panic_later flag and
causes a hard kernel panic on boot.

Add a prompt string ("Maximum number of kernel command line arguments")
and a `range 32 4096` to `config INIT_ENV_ARG_LIMIT` so that users can
configure their init argument and environment variable limit when needed,
while preserving the existing default of 32 for standard builds.

Link: https://lore.kernel.org/20260818231646.804507-1-wfelipe@google.com
Link: https://patch.msgid.link/20260818231646.804507-3-wfelipe@google.com
Signed-off-by: Maciej Żenczykowski <maze@google.com>
Signed-off-by: Wilson Felipe Pereira <wfelipe@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Maciej Żenczykowski <maze@google.com>
Cc: palmer@dabbelt.com
Cc: Paul Walmsley <pjw@kernel.org>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>

 init/Kconfig |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/init/Kconfig~init-kconfig-make-config-init_env_arg_limit-user-configurable
+++ a/init/Kconfig
@@ -36,9 +36,10 @@ config BROKEN_ON_SMP
 	default y
 
 config INIT_ENV_ARG_LIMIT
-	int
+	int "Maximum number of kernel command line arguments"
 	default 32 if !UML
 	default 128 if UML
+	range 32 4096
 	help
 	  Maximum of each of the number of arguments and environment
 	  variables passed to init from the kernel command line.
_

Patches currently in -mm which might be from wfelipe@google.com are


