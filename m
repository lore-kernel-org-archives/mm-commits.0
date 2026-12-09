Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836999;
	b=OL9zaSTAowiowFMIbix9HT2LumXXI8i0xyw72iVtLPKxFGm5k6yv/vsQtgTtoIJCwjBe
	 p3MeItXHZC1/rK/C/5qdqqh+4byL1b20PUrFAMEtfmM3M4YfFup2i3VipXlPdi7HMakPl
	 LEqv6emaTqnpjDdZ6YfCPtUSljxCAGIBUEamvfvZaMJo4RlgOTiMK2QYeC5RxIwBfiX54
	 8X+yaXcPZXMJxkHNU7vr46qMAKoFzN8RgJZnBUQVHx2kbrl3xsh9gz58QsSJMIFllKEIJ
	 l9UTOlTMGCorQE/LsfPjHl5kQWwlbh2xwSWlptJ3XeIJSVG5uLmcsh3rfwFTy2bNl9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836999;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FFa9wmGFMmM0ryb+Oe0NmnAiunetb2tS/P4ORyln+bA=;
	b=B6R3akJ4Pcu0DH93BxQ//MKsVZP7tgQ3xL0z/I4yf4cA1ixWoW5aibQ9PU2vMweJW0x7
	 XZ1mravQh4clLm9vuvVJ0OuV/bkr+H6YUF1J3N95SWewi/5HLIOjvKi8BsFvhX2peNRXL
	 TFEchwYIZjX/SGR9JfDTpR93NQa7ECFddnG7RvMXXa8P28M224S7Ar2Wmd8vq0/48ebtE
	 nqT1Dd5z0HRKXQw1gHPV8yn41OGOjz3EleY8iTWoCbFi+TMkufqVcXqnmynCwz8Jy/aiW
	 UymH6hNz3OMAoiKOc1yBxXwSqecHPbuyImf/UgVMdFIUl34r6l4slrQ7jHYARdx1ctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rkOx5KbN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E234606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rkOx5KbN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4171F00936;
	Wed,  9 Dec 2026 17:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836999;
	bh=FFa9wmGFMmM0ryb+Oe0NmnAiunetb2tS/P4ORyln+bA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=rkOx5KbNfkQJBxyTWY0T5PLRVxYck5y5S4V6cEzBF/RenuayPu/+xoXJUWximJtlS
	 2KJcy6Akgco14BTz3TEKGrXALhnjxWMnBZaOPuLia0FYqllkFIfYKOq7n9aOrbyGKV
	 lI4aww6S+TB4Ox2DmLmOa40ETaGM01BbW3WCl/LE=
Date: Wed, 09 Dec 2026 09:23:18 -0800
To: mm-commits@vger.kernel.org,arnd@arndb.de,brads@mainlining.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105003129.3130709-4-brads@mainlining.org>
References: <20261105003129.3130709-4-brads@mainlining.org>
Subject: [merged mm-nonmm-stable] compat-make-compat_sysinfo-scale-far-enough-to-actually-fit.patch removed from -mm tree
Message-Id: <20261209172319.3F4171F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: compat: make compat_sysinfo() scale far enough to actually fit
has been removed from the -mm tree.  Its filename was
     compat-make-compat_sysinfo-scale-far-enough-to-actually-fit.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Bradley Morgan <brads@mainlining.org>
Subject: compat: make compat_sysinfo() scale far enough to actually fit
Date: Thu,  5 Nov 2026 00:31:29 +0000

compat_sysinfo() checks whether totalram or totalswap is too big for the
compat struct and scales the values down to fit, but the loop stops as
soon as s.mem_unit reaches PAGE_SIZE.  That caps the compression at one
page, 12 bits with 4K pages.  On a 64 bit kernel do_sysinfo() always hands
it values in bytes with mem_unit == 1, its own overflow math runs on
unsigned long so it does not bail until 16 EiB, so the loop runs its 12
turns, the values come back out as a page count, and anything past 2^32
pages still does not fit.  Storing that into the u32 field then just drops
the top bits.

So a 32 bit process on a box past 2^32 pages gets a wrapped number instead
of a coarse one, with 4K pages that starts at 16 TiB:

  ram      old                  new
  8 TiB    2147483648 x 4096    unchanged
  16 TiB   0 x 4096             2147483648 x 8192
  17 TiB   268435456 x 4096     2281701376 x 8192
  32 TiB   0 x 4096             2147483648 x 16384

The 17 TiB row is the nasty one, a 32 bit process is told the box has 1
TiB of ram.  Keep scaling until the values fit instead of until the unit
reaches a page, the unit then says how coarse the number is, which is what
mem_unit is for.

Nothing that works today changes.  I ran both loops side by side over ram
from 1 MiB to 2^56 with 4K and 64K pages, they disagree on exactly the
inputs where the old one dropped bits and agree on every one it got right.

Link: https://patch.msgid.link/20261105003129.3130709-4-brads@mainlining.org
Signed-off-by: Bradley Morgan <brads@mainlining.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Arnd Bergmann <arnd@arndb.de>

 kernel/sys.c |   26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

--- a/kernel/sys.c~compat-make-compat_sysinfo-scale-far-enough-to-actually-fit
+++ a/kernel/sys.c
@@ -3035,24 +3035,22 @@ COMPAT_SYSCALL_DEFINE1(sysinfo, struct c
 	do_sysinfo(&s);
 
 	/* Check to see if any memory value is too large for 32-bit and scale
-	 *  down if needed
+	 * down if needed.  Keep going until the values fit, not just until the
+	 * unit reaches a page.  The values halve each turn, so this ends.
 	 */
 	if (upper_32_bits(s.totalram) || upper_32_bits(s.totalswap)) {
-		int bitcount = 0;
-
-		while (s.mem_unit < PAGE_SIZE) {
+		while (s.mem_unit < PAGE_SIZE || upper_32_bits(s.totalram) ||
+		       upper_32_bits(s.totalswap)) {
 			s.mem_unit <<= 1;
-			bitcount++;
+			s.totalram >>= 1;
+			s.freeram >>= 1;
+			s.sharedram >>= 1;
+			s.bufferram >>= 1;
+			s.totalswap >>= 1;
+			s.freeswap >>= 1;
+			s.totalhigh >>= 1;
+			s.freehigh >>= 1;
 		}
-
-		s.totalram >>= bitcount;
-		s.freeram >>= bitcount;
-		s.sharedram >>= bitcount;
-		s.bufferram >>= bitcount;
-		s.totalswap >>= bitcount;
-		s.freeswap >>= bitcount;
-		s.totalhigh >>= bitcount;
-		s.freehigh >>= bitcount;
 	}
 
 	memset(&s_32, 0, sizeof(s_32));
_

Patches currently in -mm which might be from brads@mainlining.org are


