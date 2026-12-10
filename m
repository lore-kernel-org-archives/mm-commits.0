Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946216;
	b=Nt1z6D5jSmAb5DwuY0BNHfDKfI7rADRrOVUYsVX+bQ3TXbrfeOCTHgnZpoB/5Qm1vaKM
	 w26VwK1c8ouWWF9y8Lu+Hf574JiqVmevplG7fid0t2EoxgvnwHXkNbA26mtnv6IrzrJ/X
	 1cG/w5ERfr16ezv/qnckmNLieSeeA40k1X/6aWDDJpyCFq/15wr7m5BizKgMZihfZhzn2
	 r9UGEiBwHuKl56fMmjWJwIDNS9ily8z/FwkAHyKHN5qAORkRxF9HILwtXThTcnQjp3qWe
	 Kwyy2mnQQiIRpc98zWtA3zZdnRMev7OIBdA1CkZ+/HwWPTCoblk9y9ANhkxXNEqOUeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946216;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=humbI2uhDYqe7vtoHGTVB88sXJ3M8kL0Z86xVTM6e18=;
	b=crUwLySLri3Q8JOdSYmojyWoEd8lDIpiTgzefVSbcUwxhpEaRta4+//SFTpctkOopZpR
	 avDBIMELbRywjH2MtdCnC9+V9lIdGreiNS5vcitp5asUPD1+idbyLcS84hxrJ2YgYfjxQ
	 iEn4Y6mOIQyfRjEuI7vJnO+rqK3O3SY1FImJRU2LJBGnoHDhxyj12fk6xxCmZnnWrbDyz
	 AsZAgrw3SdPxwvuUZAOJXShdY0mzFtpR3uUfrQzDX2hu+Jg1ZnddD5pmiTO+n03WnXR5S
	 mvCVvkKbFzVxVwg/loIaIN8hT3/xQUijEHNhtI2X05P+9vMhTHPKdCPN4yzMiL5wV5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iSj1kUx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537F1606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iSj1kUx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0D61F0092B;
	Thu, 10 Dec 2026 23:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946215;
	bh=humbI2uhDYqe7vtoHGTVB88sXJ3M8kL0Z86xVTM6e18=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iSj1kUx0T7lfiqsrwMMy3nYbEKpa8SJo1R6OWmPumczmglOU2Lzv4W8ceV6atvO0c
	 4zJtQuIxtXYgBtHeob58eDLRQQu896LZ7SKVORIiKDNtOz9KjxR8QaxzRa4S4LAVQz
	 Y8zx491/+yH159eoxVOmYchH9BTlNdpQ8Ji9T8o8=
Date: Thu, 10 Dec 2026 15:43:35 -0800
To: mm-commits@vger.kernel.org,wfelipe@google.com,ryan.roberts@arm.com,
	rppt@kernel.org,mhiramat@kernel.org,leitao@debian.org,ekffu200098@gmail.com,
	brauner@kernel.org,blum@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118114034.623145-2-blum@kernel.org>
References: <20261118114034.623145-2-blum@kernel.org>
Subject: [merged mm-nonmm-stable] init-use-array_size-in-unknown_bootoption.patch removed from -mm tree
Message-Id: <20261210234335.CA0D61F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: init: use ARRAY_SIZE() in unknown_bootoption()
has been removed from the -mm tree.  Its filename was
     init-use-array_size-in-unknown_bootoption.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Thorsten Blum <blum@kernel.org>
Subject: init: use ARRAY_SIZE() in unknown_bootoption()
Date: Wed, 18 Nov 2026 12:40:32 +0100

Remove the NULL terminator from the bootloader array, make its entries
const, and use ARRAY_SIZE() as the loop bound. Make the array itself
static and mark it __initconst, since it is only used during
initialization.

Also reuse the loop index i instead of redeclaring it multiple times.

Link: https://patch.msgid.link/20261118114034.623145-2-blum@kernel.org
Signed-off-by: Thorsten Blum <blum@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Breno Leitao <leitao@debian.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Wilson Felipe Pereira <wfelipe@google.com>

 init/main.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/init/main.c~init-use-array_size-in-unknown_bootoption
+++ a/init/main.c
@@ -590,7 +590,8 @@ static int __init unknown_bootoption(cha
 	 * 1. LILO/Grub pass "BOOT_IMAGE=...";
 	 * 2. kexec/kdump (kexec-tools) pass "kexec".
 	 */
-	const char *bootloader[] = { "BOOT_IMAGE=", "kexec", NULL };
+	static const char * const bootloader[] __initconst = { "BOOT_IMAGE=", "kexec" };
+	unsigned int i;
 
 	/* Handle params aliased to sysctls */
 	if (sysctl_is_alias(param))
@@ -599,7 +600,7 @@ static int __init unknown_bootoption(cha
 	repair_env_string(param, val);
 
 	/* Handle bootloader identifier */
-	for (int i = 0; bootloader[i]; i++) {
+	for (i = 0; i < ARRAY_SIZE(bootloader); i++) {
 		if (strstarts(param, bootloader[i]))
 			return 0;
 	}
@@ -617,7 +618,6 @@ static int __init unknown_bootoption(cha
 
 	if (val) {
 		/* Environment option */
-		unsigned int i;
 		for (i = 0; envp_init[i]; i++) {
 			if (!strncmp(param, envp_init[i], len+1))
 				break;
@@ -629,7 +629,6 @@ static int __init unknown_bootoption(cha
 		envp_init[i] = param;
 	} else {
 		/* Command line option */
-		unsigned int i;
 		for (i = 0; argv_init[i]; i++) {
 			if (i == MAX_INIT_ARGS) {
 				panic_later = "init";
_

Patches currently in -mm which might be from blum@kernel.org are


