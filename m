Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386054;
	b=na3pH2EuBUmdx8NfELYgXPh1At+g2m3PdB3csTXIo6tVAxo0UjfGqDy0oZ9uEAwtXkkZ
	 9Ve9RwmaijuDkjePjPgSs4fj+eJK4aGSTIVDLexLaJX9wh6qWBsc+WUaJI5ngFLtCl8zk
	 qTZ7oxn70hZGU/vwexdpdDELuu5oz2rrXny/u3+NArkoDJbN8AM8O/WiTVG6vFzceXIUL
	 A43WNcQNmpquxxWKp3qZ83TYwN/e2wIEIvooTy4BXxfUAdCoCtIt3SHZoWV5s31DyhHyX
	 YXdX/ZNXLyNzB5d/JQDuodbw2KXPR7FVR6LndvXo3oOr6f5ywX0kTR8SBkiL9V8xTYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386054;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1IUiVj67VSJrDuOlhB9+6Z/DX3LV+aFJB1J1yzu2eJA=;
	b=V4XFl73y1ltBA5CSCpT/9XcVzbS1MtPHd0FGFb8dke1xl6Pkj9n7UwVk+ZjeEUhmcbCi
	 hLfbtcrL4ysAJfgoo6XGtcRsHXC0qZ9iqC1N/O55k+lNlVZoQXPplnGqByYXI2dillhxq
	 pTjLAFPQJwB/7OT0EwTgdPtk3kbmso2YTUknf+R7WsgnPRG6F6LfK5BW2EAY5gq1GplSV
	 XN/9FK9CWj/Ow9Bs5nRTSZ2EFZArywKCn6sQRL8cPbzSLR61Rax8kNTnUdITL5mqL0gMv
	 7uIGpjiPqw52LEeK9FfPOJ3Q9vXt1/Qsu1xCClvxghiD295LKj8f4Ls482PifEhgmhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Rj1NXysc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6E1606A329;
	Wed, 16 Dec 2026 01:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Rj1NXysc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FFE1F01565;
	Wed, 16 Dec 2026 01:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797386054;
	bh=1IUiVj67VSJrDuOlhB9+6Z/DX3LV+aFJB1J1yzu2eJA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Rj1NXyscj2YuXfU2NyJb0IVLBfbNDrSXDvIN3+yR4UUH6teUFfrKygoTF3jjsnJ9g
	 xR3M+fABQKABljOoMjpF9NYZI4oYxxfFASTcloCU669fLdr99YOCv7E5FlN5FGj50m
	 Ey4YWqN1Ff49DMXDYUL8IEyaiaKPAXFiV0tiRXWo=
Date: Tue, 15 Dec 2026 17:54:13 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: kernel test robot <lkp@intel.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, oe-kbuild-all@lists.linux.dev, David
 Hildenbrand <david@kernel.org>, Linux Memory Management List
 <linux-mm@kvack.org>, mm-commits@vger.kernel.org,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>, binutils@sourceware.org,
 Chenghua Xu <xuchenghua@loongson.cn>, Zhensong Liu
 <liuzhensong@loongson.cn>
Subject: Re: [akpm-mm:mm-unstable 174/211] WARNING: modpost: vmlinux:
 section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text)
 -> hung_task_init (section: .init.text)
Message-Id: <20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
In-Reply-To: <20261215194853.JJ9WajCp-lkp@intel.com>
References: <20261215194853.JJ9WajCp-lkp@intel.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 19:50:05 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
> head:   975abc6aeb25995e4f55de6872f055e66734b2c6
> commit: 187ac67229d69ddb39d773c66a7f36d86d31ec86 [174/211] mm/vmalloc: acquire init_mm write lock in vread_iter()
> config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215194853.JJ9WajCp-lkp@intel.com/config)
> compiler: loongarch64-linux-gcc (GCC) 16.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215194853.JJ9WajCp-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215194853.JJ9WajCp-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>, old ones prefixed by <<):
> 
> WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_get_parse+0x108 (section: .text) -> .LBI3713 (section: .init.text)
>
> [200 more warnings]
>

Hoo boy. loongarch again.  LLM tells me

: LoongArch's assembler retains millions of unnecessary local symbols
: for DWARF debugging information.
: 
: This causes vmlinux.o to exceed ELF32's 24-bit relocation symbol
: index limit.  The linker silently truncates those indices, causing
: relocations to reference unrelated symbols.
: 
: Consequently modpost reports nonsense.  Even an unrelated kernel
: change alters the symbol numbering and hence which warnings appear,
: confusing the kernel test robot's bisection.

and it suggested a patch for loongarch gas, appended.

For a shorter-term kernel workaround it suggested this:

--- a/arch/loongarch/Makefile~loongarch-avoid-elf32-relocation-overflow-in-debug-builds
+++ a/arch/loongarch/Makefile
@@ -76,6 +76,11 @@ else  # CONFIG_32BIT_REDUCED
 ld-emul			= $(32bit-emul)
 cflags-y		+= -march=la32rv1.0 -mabi=ilp32s -mcmodel=normal
 endif
+
+# Keep .debug_str labels from exhausting the 24-bit ELF32 relocation index.
+ifdef CONFIG_DEBUG_INFO
+KBUILD_CFLAGS			+= $(call cc-option,-fno-merge-debug-strings)
+endif
 endif
 
 ifdef CONFIG_64BIT
_

which I'll toss onto the pile for bugging the loongarch maintainers
with.






From: Andrew Morton <akpm@linux-foundation.org>
Subject: gas: LoongArch: use section-relative relocations for DWARF strings
Date: Tue, 15 Dec 2026 17:20:18 -0800

LoongArch GAS keeps a local symbol for each referenced DWARF string.
A relocatable link of a 32-bit Linux kernel with debug information can
then require more than 24 bits for the symbol index in r_info.  If the
linker truncates the index, even relocations in .text can end up
referring to unrelated symbols.

With relaxation disabled, let GAS resolve simple 32-bit references to
local labels in .debug_str to the section symbol plus an offset.  The
generic adjustment code already excludes references with a nonzero
addend in mergeable sections.  Leave references to code and unwind
data alone.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261216011337.EDzg1tQT-lkp@intel.com/
Cc: Chenghua Xu <xuchenghua@loongson.cn>
Cc: Zhensong Liu <liuzhensong@loongson.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 gas/config/tc-loongarch.c               |   13 +++++++++++++
 gas/config/tc-loongarch.h               |    3 ++-
 gas/testsuite/gas/loongarch/debug-str.d |    5 +++++
 gas/testsuite/gas/loongarch/debug-str.s |    7 +++++++
 4 files changed, 27 insertions(+), 1 deletion(-)

--- a/gas/config/tc-loongarch.c
+++ b/gas/config/tc-loongarch.c
@@ -1565,5 +1565,18 @@
 }
 
+/* Use section-relative offsets for references to DWARF strings.
+   Keeping every such label can exhaust the 24-bit ELF32 relocation
+   symbol index.  Do not adjust references to code or unwind data.  */
+bool
+loongarch_fix_adjustable (fixS *fixp)
+{
+  return (!LARCH_opts.relax
+	  && fixp->fx_r_type == BFD_RELOC_32
+	  && !fixp->fx_subsy
+	  && strcmp (segment_name (S_GET_SEGMENT (fixp->fx_addsy)),
+		     ".debug_str") == 0);
+}
+
 /* Return 1 if the relocation must be forced, and 0 if the relocation
    should never be forced.  */
 int
--- a/gas/config/tc-loongarch.h
+++ b/gas/config/tc-loongarch.h
@@ -66,7 +66,8 @@
 
    If relax and norelax have different value may cause ld ".eh_frame_hdr
    refers to overlapping FDEs" error when link relax .o and norelax .o.  */
-#define tc_fix_adjustable(fixp) 0
+#define tc_fix_adjustable(fixp) loongarch_fix_adjustable (fixp)
+extern bool loongarch_fix_adjustable (struct fix *);
 
 /* Tne difference between same-section symbols may be affected by linker
    relaxation, so do not resolve such expressions in the assembler.  */
--- /dev/null
+++ b/gas/testsuite/gas/loongarch/debug-str.d
@@ -0,0 +1,5 @@
+#as: -mno-relax -mabi=ilp32s
+#readelf: -rW
+
+#...
+0+ +[0-9a-f]+ +R_LARCH_32 +0+ +\.debug_str \+ 7
--- /dev/null
+++ b/gas/testsuite/gas/loongarch/debug-str.s
@@ -0,0 +1,7 @@
+	.section .debug_str,"MS",@progbits,1
+	.asciz "abcdef"
+.Lstring:
+	.asciz "xyz"
+
+	.section .debug_info,"",@progbits
+	.4byte .Lstring

