Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840003;
	b=NqEDAQmkty63rXQKlvZV4Qjwejw64wTyTe4VVW3olE5jbng/J5jm7pbu4Phx3BbJWCqU
	 TE2iHBnGUBmREzjNwROTNURNRURuETnze04iSZNE6kuZYQBwKul6LMnfPLiExPDo198Aj
	 zR8lG9/HALulZzF5jcInx2fdoKrtlrFd9YCd6Jv+P5qMNhP3bJ8K5PabR0XJMhyvpWIww
	 WAV6AeWyYmjeqoeIssojgPAnRQI9rD82jZJTgXMvQ9ysmk/6V/MELhlxPjLBtcBJC2sRO
	 z9CLjeyj49AsNouYEq2k3PS67FouXsn5sNPq/dfS+zI5cndWgHVbdkOItVbEd529bEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=RMK2kr90y5OwcMGA16+0wcHrmw4w/DVHAGmPs2gkyC8=;
	b=L2fApO9NALxWYRJjNWlJrIWZz5l1FjrAKC335257MWV4bES+dOmc6RpJ1VylnFxqTpF6
	 yKEnasevfbI5Ji77B3MrCkJJTJsrduuKY2kAs9rSNsDJSkf0EmZrbffvWTCzN4y/ActOK
	 RKmGU4Jb0S7mBra1Hx8Z+m1XlgEo1vlugUsYB47A3HoOfG41r6bxxvkuoHZbbuwAooh/Y
	 meL5QrUmjJDaIoidFuxPxNYixorF8oaBoh9bEtTjANWRjWJqXjU5Wc5Jne4MzEU/kSMz0
	 zjDRCPVoEbOQnOQcSnKtHHzGCQVMTpRO5cf3CVNHWfQR/0NDzPHFsCpnrP3Zu977xvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ARPRFlOE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF87606A336;
	Mon, 21 Dec 2026 08:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ARPRFlOE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A34451F000D9;
	Mon, 21 Dec 2026 08:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797840002;
	bh=RMK2kr90y5OwcMGA16+0wcHrmw4w/DVHAGmPs2gkyC8=;
	h=Date:From:To:Cc:Subject;
	b=ARPRFlOEAqLkMg04XfWRnas6WR3ktHUwhB97YevuvFT2zKws1yhxdCgrrixrm+arU
	 +a2qPQL8n/8sFvTFXFTcmVYP4vNcHAGjfdTPPxT0iN7hZd9w2nX9Z72tm/w/tiA5Du
	 RZC1HFhgKaVozzozZxhR4E6mYwu6NS4arIZAzd8U=
Date: Mon, 21 Dec 2026 00:00:01 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, mm-commits@vger.kernel.org,
 linux-mm@kvack.org
Subject: [GIT PULL] non-MM updates for 7.5-rc1
Message-Id: <20261221000001.af53a0c70bd8c25dc0da3f4a@linux-foundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Linus, please merge this batch of other-than-MM updates for the
upcoming development cycle.

I'm presently seeing two conflicts versus non-MM trees.  Those, along
with Mark's resolutions are:

tools/include/linux/compiler.h, vs perf tree:
https://lore.kernel.org/awRHAIi2TSeFOKpB@sirena.org.uk/

Documentation/security/digsig.rst, vs docs tree:
https://lore.kernel.org/axle5mNgU8mC1Tn4@sirena.org.uk/

Thanks.


The following changes since commit 36727e33dc6a7655d52370afb22696a0b418d70c:

  myri10ge: fix arm64 build error (2026-12-07 12:31:04 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-nonmm-stable-2026-12-20-23-57

for you to fetch changes up to a96e503e1ea8fb1f6cfce089fe1d4ea76dad4470:

  mailmap: add entry for Javier Carrasco (2026-12-14 21:45:27 -0800)

----------------------------------------------------------------
mm.git review status for linus..mm-nonmm-stable

Total patches:       240
Fixes: tags:         85
cc:stable patches:   34
Reviews/patch:       0.56
Reviewed rate:       41%

Summary of patch series in this merge:

 - "kallsyms: embed source file:line info in kernel stack traces" (Sasha
   Levin):

   Add CONFIG_KALLSYMS_LINEINFO to put file names and line numbers in
   kernel and module stack traces.  This saves having to track down the
   matching debuginfo and decode the trace offline.

 - "migrate ocfs2 DIO from buffer_head to iomap" (Joseph Qi):

   Switch OCFS2 direct reads and writes to iomap.  Map and allocate runs of
   contiguous clusters in one go and keep track of unwritten extents for
   each outstanding write.

 - "Squashfs: fix a lot of AI issues and AI style issues" (Phillip
   Lougher):

   Check on-disk offsets, counts and sizes more carefully in Squashfs.
   Read large table indexes on demand and fix a regression which caused
   reads to populate the page cache beyond EOF.

 - "raid: remove obsolete MMX optimized code" (Eric Biggers):

   Remove the kernel's last MMX optimizations, in the x86 XOR and RAID6
   code.  Old 32-bit machines which relied on these now use the scalar
   routines.

 - "ocfs2: split dinode validation into shared predicates" (Joseph Qi):

   Share the OCFS2 inode checks between normal reads and online filecheck.
   This lets filecheck report corruptions it used to miss and tell the
   caller when it can't repair them.

 - "lib/genalloc: fix a NULL pool check and add KUnit tests" (Amit Patole):

   Make gen_pool_dma_alloc() and gen_pool_dma_zalloc() return NULL again
   when passed a NULL pool.  Add a KUnit suite for genalloc.

 - "delaytop: add delay max, timestamp and sorting for top latency
   analysis" (Wang Yaxin):

   Teach delaytop to report each task's longest delay and when it occurred,
   and to sort by that delay.  Averages can hide some pretty long stalls.

 - "objpool: fix nested pushes from NMI context" (Shashank Mohan Jain):

   Fix a race when a kretprobe returns in NMI context and interrupts
   another objpool_push() on the same CPU.  It could hand out the same
   object twice or leave a CPU spinning with interrupts disabled.

 - "hibernation: make safe_copy_page more robust and remove debug_pagealloc
   support" (Mike Rapoport):

   Handle failures to map pages while saving a hibernation image and deal
   explicitly with KFENCE pages.  Disable hibernation when debug_pagealloc
   is active as some configurations can crash on resume.

 - "percpu_ref: make gets, puts and releases NMI safe" (Shakeel Butt):

   Prevent lost reference count updates on machines whose per-CPU
   operations aren't NMI safe.  If the last put occurs in an NMI, defer the
   release callback to irq_work.

 - "ocfs2: clean up falloc and inode flag definitions" (Anthony
   Iliopoulos):

   Replace OCFS2's private copies of the space reservation ioctls and inode
   flags with the corresponding generic definitions.

 - "lib/sort: Clean up sort_nonatomic() and sort_r_nonatomic()" (Kuan-Wei
   Chiu):

   Switch the last user of sort_r_nonatomic(), BPF's duplicate ID check, to
   sort_r() and remove both unused sorting variants.

 - "init, arch: make command line size and init arg limit configurable"
   (Wilson Felipe Pereira):

   Let more architectures configure the kernel command line length and make
   the limit on arguments and environment strings passed to init
   configurable as well.

 - "selftests: target selection fixes for cross and LLVM builds" (Sasha
   Levin):

   Select kexec tests for the target machine, use nolibc for the size test
   and skip the anonymous VMA naming test on kernels which lack that
   feature.

 - "lib/raid: opt out of initializing MXCSR and 387 state" (Eric Biggers):

   Avoid setting up floating point state which the x86 RAID and XOR
   routines don't use.  They do integer arithmetic.

 - "ipc/sem: account dynamic sops arrays and validate SEMOPM" (Yingjie
   Wang):

   Charge large semop() arrays to the caller's memory cgroup.  Blocked
   tasks can otherwise tie up substantial amounts of unaccounted memory.
   Reject negative SEMOPM settings.

 - "ptrace: reject out of range error values in PTRACE_SET_SYSCALL_INFO"
   (Renzo Davoli):

   Reject syscall errors outside [-MAX_ERRNO, -1] so a tracer can't
   inadvertently turn an error into a successful return or have the error
   number truncated.

 - "raid6: x86: asm constraints, sfence and prefetch in xor_syndrome"
   (Miroslav Cimerman):

   Tell the compiler which parity buffers the AVX-512 code updates, remove
   the now unnecessary store fences and keep Q cached for the second pass
   over the parity data.

 - "treewide: switch to __nonnull_args() macro" (Dmitry Ilvokhin):

   Use __nonnull_args() in place of open-coded compiler attributes.  Teach
   kernel-doc about it and have checkpatch suggest the conversion.

 - "mm: remove unused functions" (Shivank Garg):

   Remove unused page cache, swap and zsmalloc helpers and an unused
   variable from the NOMMU code.

 - "list: add missing empty list check to list_cut_before()" (Ziran Zhang):

   Initialize the destination to an empty list when list_cut_before() is
   passed an empty source list.  Add a KUnit test for this case.

 - "checkpatch: skip more kernel-only checks for userspace code" (Kir
   Kolyshkin):

   Stop giving userspace programmers kernel-specific advice about ENOSYS,
   BUG() and string conversions.  Keep checking kernel code which lives
   under tools/.

 - "taskstats: four more tidy-ups in the genl path" (Bradley Morgan):

   Simplify the construction of taskstats and cgroupstats netlink replies
   and tidy up the elapsed time calculation.

 - "lib/digsig: fix some bugs in digsig" (Dan Carpenter):

   Fix an error pointer dereference in RSA signature verification.  Reject
   oversized signatures and trailing garbage.

 - "lib/btree: fix two bugs with key 0" (Jyun-An Chen):

   Fix removal of a nonexistent zero key, which could lose another entry or
   corrupt memory.  Stop backwards walks from wrapping around at zero and
   looping forever.

Summary of the 106 singletons in this merge:

Fix an OCFS2 bug where a plain cp of a 12-byte file into a directory with a
default ACL could appear to work, only to force the filesystem read-only
after a remount.  Copying the source inode's inline data layout could
overwrite the destination's xattrs.  Also fix a crash at DLM shutdown and
stop counting removed heartbeat regions as failed, which could cause a node
to fence itself unnecessarily.  A Squashfs allocation failure could leave
pages locked forever and hang umount.

Keep the mapping of CPUs to I/O queues stable across CPU hotplug.  On some
NVMe systems, resuming from s2idle with CPUs offline left completed I/O
waiting for the timeout handler to notice it.  One machine stalled for
about two minutes.  Also halt the machine if a poweroff request from init
fails, as exiting init at that point panics the kernel.

Fix a RapidIO use-after-free where a repeated RIO_FREE_DMA could free a
buffer still mapped into userspace or in use by a DMA transfer.  Fix the
relay code which could lose CPU 0's buffer when setting up another CPU's
buffer failed.  This could break blktrace on that disk until reboot or
crash the kernel if it happened during CPU hotplug.  Avoid a hard lockup
seen when the stack depot filled up and WARN_ONCE() flushed a backlog of
messages to a slow nbcon serial console with interrupts disabled.

Batch synchronous FAT writes for a reported 10-13% speedup in a fallocate()
test on sync-mounted FAT32 under QEMU.  Keeping RAID6 parity data in cache
between updates on x86 gave 8-15% more IOPS in two 4K random write tests.
Replace the global percpu_ref mode switch lock with 64 hashed locks.  A
128-job fio discard test on an out-of-tree thin provisioning driver ran 3.6
to 7.1 times as fast, depending on volume size.

----------------------------------------------------------------
Alexander Lechthaler (1):
      ipc/sem: fix malformed kernel-doc comment

Amit Patole (4):
      lib/genalloc: don't dereference a NULL pool in gen_pool_dma_[z]alloc()
      lib/tests: add KUnit tests for genalloc
      lib/tests: add KUnit tests for xxHash
      lib/tests: add KUnit tests for the UCS-2 string helpers

Andrew Morton (4):
      ipc/msg: clamp negative MSG_INFO usage counts
      selftests/ptrace: test the lowest valid syscall error
      lib/atomic64: separate hashed locks by SMP cache line
      nvdimm/btt: separate map locks by SMP cache line

Anh Nguyen Hoang (1):
      ocfs2: respect the destination layout when remapping inline data

Anthony Iliopoulos (2):
      ocfs2: replace ocfs2-specific falloc ioctls with generic ones
      ocfs2: replace ocfs2-specific inode flags with generic ones

Artem Novak (1):
      fs/fat: fix typos in comments

Asaf Nuri Bertizlioğlu (1):
      mailmap: add entry for Asaf Nuri Bertizlioğlu

Avi Weiss (2):
      reboot: validate reboot CPU against the possible mask
      watchdog/softlockup: fix CPU utilization across counter wraparound

Björn Bärtschi (1):
      relay: set buf->cpu before relay_open_buf() can fail

Bradley Morgan (5):
      taskstats: use nla_put_u32() in mk_reply()
      taskstats: take the inode once in exe_add_tsk()
      taskstats: reuse na in cgroupstats_user_cmd()
      taskstats: use div_u64() for the elapsed time in tgid_stats_add_task()
      compat: make compat_sysinfo() scale far enough to actually fit

Breno Leitao (3):
      ratelimit: fix data race on ->burst in ___ratelimit()
      stackdepot: don't WARN when the depot runs out of pools
      reboot: halt when power off fails

Cen Zhang (2):
      ocfs2: drain domain handlers before destroying the DLM worker
      ocfs2: drain fs_state readers before journal teardown

Cheng Yongkang (1):
      ipc/msg: align compat version-0 msqid_ds with native IPC_OLD

Chris Gellermann (1):
      selftests/uevent: gracefully handle receive buffer overrun

Christian Loehle (1):
      squashfs: identify device in mount errors

Dan Carpenter (3):
      lib/digsig: fix error pointer dereference in digsig_verify_rsa()
      lib/digsig: reject a signature larger than the modulus
      lib/digsig: reject garbage bytes after the signature

Danila Chernetsov (1):
      lib: interval_tree_test: fix division by zero on a zero endpoint

David Laight (1):
      ipc/msg: fix saturation of percpu counts in msgctl_info()

Dmitry Ilvokhin (9):
      docs: xforms_lists: support __nonnull_args()
      string: switch to __nonnull_args() macro
      lib/list_sort: switch to __nonnull_args() macro
      xarray: switch to __nonnull_args() macro
      drm/amdgpu: switch to __nonnull_args() macro
      drm/gem: awitch to __nonnull_args() macro
      leds: pwm: switch to __nonnull_args() macro
      soc: aspeed: lpc-snoop: switch to __nonnull_args() macro
      checkpatch: suggest nonnull attribute conversion

Drif Abdelmalek Mohamed Said (1):
      selftests/proc: proc-empty-vm: wait for child's SIGSEGV instead of sleep(1)

Egor Shalashnov (1):
      percpu_ref: replace the global switch lock with hashed locks

Eric Biggers (7):
      xor: remove obsolete MMX optimized code
      raid6: remove obsolete MMX optimized code
      raid6: simplify CPU feature checks
      um: define kernel_fpu_begin_mask()
      xor: opt out of initializing MXCSR and 387 state
      raid6: opt out of initializing MXCSR and 387 state
      lib, integrity: move digsig.c into security/integrity/

Frank Li (2):
      rapidio: use dmaengine_desc_set_callback()
      rapidio/tsi721: include dmaengine private header

Gabor Juhos (1):
      lib/nmi_backtrace: fix two typos in log messages

Gu Bin (1):
      tools/laptop/dslm: fix inverted open() error check

Gui-Dong Han (1):
      objpool: fix missing acquire when reading slot->last

Guo Zihao (1):
      squashfs: read symlink error before putting cache entry

HONG Yifan (1):
      checkpatch: externalize function-like type macros

Hamdy Abou El Anein (1):
      scripts: decode_stacktrace: preserve input while reading lines

Haoxiang Li (1):
      rapidio: tsi721: disable MSI/MSI-X on master port setup failure

Heming Zhao (7):
      ocfs2: add new ocfs2_map_blocks() to introduce iomap feature
      ocfs2: switch DIO read path from buffer_head to iomap
      ocfs2: add ocfs2_get_clusters_uncached()
      ocfs2: refactor ocfs2_lock_allocators() and add a dio variant
      ocfs2: record the fsync transaction when CoW makes clusters writable
      ocfs2: rework the direct write context for multi-cluster mappings
      ocfs2: switch dio write path from buffer_head to iomap

Hungyu Lin (2):
      delayacct: preserve delay extrema when aggregating taskstats
      shmem: clamp negative used-block samples in statfs

Ilyas N (1):
      lib/prime_numbers: don't sleep under rcu_read_lock() in with_primes()

James Kim (1):
      rapidio: mport_cdev: fix use-after-free on repeated RIO_FREE_DMA

Javier Carrasco (1):
      mailmap: add entry for Javier Carrasco

Jia Zhu (1):
      Partially revert "hung_task: dump blocker task if it is not hung"

Jiakai Xu (1):
      params: serialize lookup_or_create_module_kobject()

Jiaming Zhang (1):
      ocfs2: release system inodes when loading system_dir fails

Jim Cromie (1):
      printk.h: fix overzealous pr_fmt in pr_debug_ratelimited

Joe Perches (1):
      get_maintainer.pl: fix inexact file pattern matching

Joseph Qi (38):
      ocfs2: exempt orphaned dinodes from the zero nlink check
      ocfs2: abstract the zero nlink or mode dinode check
      ocfs2: abstract the dinode i_blkno mismatch check
      ocfs2: abstract the dinode OCFS2_VALID_FL check
      ocfs2: abstract the dinode fs_generation mismatch check
      ocfs2: abstract the dinode suballoc slot checks
      ocfs2: abstract the dinode suballoc bit check
      ocfs2: abstract the dinode orphaned slot check
      ocfs2: abstract the dinode DIO orphaned slot check
      ocfs2: abstract the inline data dinode guard and cluster check
      ocfs2: abstract the inline data id_count bound check
      ocfs2: abstract the inline data i_size bound check
      ocfs2: abstract the fast symlink dinode guard and size check
      ocfs2: abstract the fast symlink NUL-termination check
      ocfs2: abstract the chain list dinode guard and count check
      ocfs2: abstract the chain list next free record check
      ocfs2: abstract the chain list bits per cluster check
      ocfs2: abstract the dinode refcount location check
      ocfs2: abstract the zero extent list count check
      ocfs2: abstract the oversized extent list count check
      ocfs2: abstract the extent list next free record check
      ocfs2: report unrepairable corruption from online filecheck fix
      ocfs2: check dinode nlink and mode in online filecheck
      ocfs2: check dinode suballoc slot in online filecheck
      ocfs2: check dinode suballoc bit in online filecheck
      ocfs2: check dinode orphaned slots in online filecheck
      ocfs2: check inline data dinodes in online filecheck
      ocfs2: check fast symlink dinodes in online filecheck
      ocfs2: check chain list dinodes in online filecheck
      ocfs2: check dinode refcount location in online filecheck
      ocfs2: check extent list dinodes in online filecheck
      ocfs2: don't BUG_ON when a group extend leaves too few free bits
      ocfs2: validate chain allocator clusters per group
      ocfs2: check chain allocator clusters per group in online filecheck
      ocfs2: keep sub-page overwrites of written blocks on direct I/O
      ocfs2: write the dio zeroed head/tail buffers out before completion
      ocfs2: make buffered writes wait for in-flight direct writes
      ocfs2: use kmemdup() in ocfs2_filecheck_repair_inode_block()

Jyun-An Chen (3):
      lib/list_sort: drop stale reference to plug_ctx_cmp()
      lib/btree: fix btree_remove() of a key 0 that is not in the tree
      lib/btree: stop btree_get_prev() from wrapping around below key 0

Kir Kolyshkin (4):
      checkpatch: is_userspace: exclude kernel code under tools/
      checkpatch: don't warn about ENOSYS in userspace code
      checkpatch: don't warn about BUG() in userspace code
      checkpatch: don't suggest kstrto<type> in userspace code

Kuan-Wei Chiu (2):
      bpf: replace sort_r_nonatomic() with sort_r() in check_dup_ids()
      Revert "lib/sort.c: add _nonatomic() variants with cond_resched()"

Leon Hwang (1):
      lib/sys_info: avoid showing locks info twice in __sys_info

Mar Dominguez (1):
      ocfs2: validate the extent list of a refcount tree root

Masaharu Noguchi (1):
      lib/tests: add KUnit tests for generic radix trees

Matheus Alves de Almeida (1):
      fat: improve fat_sync_bhs() write submission

Mauricio Faria de Oliveira (2):
      scripts/bloat-o-meter: describe output fields in help text
      scripts-bloat-o-meter-describe-output-fields-in-help-text-fix-2

Mike Rapoport (Microsoft) (5):
      hibernation: make swsusp_page helpers static
      hibernation: ensure secretmem pages don't reach a snapshot
      hibernate: handle potential errors in hibernate_{map,unmap}_page()
      hibernation, KFENCE: explicitly map/unmap KFENCE pages
      hibernation: make hibernation unavailable when debug_pagealloc is on

Miroslav Cimerman (4):
      raid6: use normal stores in the x86 x4 xor_syndrome functions
      raid6: declare the AVX-512 P/Q stores as asm outputs
      raid6: remove the sfence from the x86 xor_syndrome functions
      raid6: prefetch Q with prefetcht0 in the x86 x4 xor_syndrome functions

Muhammed Sariyildiz (1):
      selftests/ipc: use IPC_STAT to get queue information

Nguyen Ngoc Thang (2):
      squashfs: fix leaked page locks when page actor allocation fails
      ocfs2: don't reuse SINGLE_DEPTH_NESTING for unpublished inode ip_alloc_sem

Nickolai Zeldovich (1):
      lib/plist: add a plist_test case for plist_requeue() on the last priority bucket

Nico Schmidt (1):
      ocfs2/cluster: clear a removed region's bit in the failed region bitmap

Nikolai Dokutovich (1):
      selftests/ipc: restore ENOSYS handling for MSG_COPY and clean up

Oleg Nesterov (1):
      proc: use pid_has_task() in proc_inode_is_dead()

Pavee Zheng (1):
      get_maintainer: avoid double-encoding UTF-8 in --json output

Peter Graham (1):
      ocfs2: check target superblock in ocfs2_reflink_ioctl()

Phillip Lougher (23):
      Squashfs: fix regression in squashfs_copy_cache()
      Squashfs: convert SQUASHFS_COMPRESSED_* to inline functions
      Squashfs: convert SQUASHFS_INODE_* and SQUASHFS_MKINODE to inline functions
      Squashfs: convert SQUASHFS_FRAGMENT_* to inline functions
      Squashfs: convert SQUASHFS_LOOKUP_* to inline functions
      Squashfs: convert SQUASHFS_ID_* to inline functions
      Squashfs: convert SQUASHFS_XATTR_* to inline functions
      Squashfs: fix offset in squashfs_read_inode() TRACE statements
      Squashfs: don't compute start or alloc memory on empty directory or index
      Squashfs: fix fragment bytes overflow on 32-bit architectures
      Squashfs: fix fragment index table length too large exploit
      Squashfs: sanity check inode metadata block location
      Squashfs: sanity check directory metadata block location
      Squashfs: widen xattr count variables and add sanity check
      Squashfs: very large files can exceed an int or size_t
      Squashfs: add more sanity checking to squashfs_block_size()
      Squashfs: sanity check fragment block location and range
      Squashfs: sanity check block list sizes and range
      Squashfs: don't store large export table indexes in memory
      Squashfs: don't store large fragment table indexes in memory
      Squashfs: don't store large xattr id table indexes in memory
      Squashfs: fix variables in directory code and add more sanity checks
      Squashfs: check index isn't greater than S64_MAX in squashfs_read_data()

Pierre-Clément Tosi (2):
      checkpatch: fix bad FILE_PATH_CHANGES on headers
      checkpatch: fix bad COMPLEX_MACRO on asm volatile

Qingshuang Fu (1):
      selftests/proc: skip fd-003-kthread if run as non-root

Renzo Davoli (2):
      ptrace: reject out of range error values in PTRACE_SET_SYSCALL_INFO
      selftests/ptrace: check that PTRACE_SET_SYSCALL_INFO rejects invalid error values

Ruide Cao (1):
      ipc: sem: fix used_sems overflow in newary()

Sam Protsenko (1):
      MAINTAINERS, mailmap: update Sam Protsenko's email

Sang-Heon Jeon (3):
      fault-inject: use a shared initialization helper for the random state
      fault-inject: fix wrong unit of verbose_ratelimit_interval_ms
      fault-injection: fix typo in failcmd.sh

Sasha Levin (10):
      selftests/proc: search the kernel headers before the tools copies
      selftests/prctl: select the tests by ARCH alone
      selftests/prctl: skip the anonymous VMA naming test when unsupported
      selftests/kexec: select tests using the target compiler
      selftests/size: use nolibc startup and syscall wrappers
      selftests/acct: make the busy loop sink volatile
      kallsyms: embed source file:line info in kernel stack traces
      kallsyms: extend lineinfo to loadable modules
      kallsyms: delta-compress lineinfo tables for ~2.7x size reduction
      kallsyms: add KUnit tests for lineinfo feature

Saurabh Sengar (1):
      percpu_counter: compute the batch value only once at boot

Sergey Senozhatsky (3):
      zsmalloc: fix SPDX license identifier
      zram: use SPDX license identifier
      MAINTAINERS: add mm and block lists to zram entry

Shakeel Butt (2):
      percpu_ref: make get and put NMI safe where this_cpu ops are not
      percpu_ref: defer the release function when the last put is in NMI

Shashank Mohan Jain (2):
      objpool: keep objpool_push() correct when a push from NMI nests in it
      lib/tests: add KUnit test for nested objpool pushes

Shivank Garg (5):
      mm: remove unused helpers from pagemap.h
      mm/swapops: remove unused make_guard_swp_entry()
      mm/swap: remove unused folio_to_swp_tb()
      mm/zsmalloc: remove unused zpdesc_lock()
      mm: nommu: remove unused heap_stack_gap

Shuai Liu (1):
      ocfs2: fix lockdep class of newly created directories

Shubhang Kaushik (Ampere) (1):
      ipc/msg: fix msg_qbytes truncation in IPC_SET

Suyuan Wang (1):
      rapidio: use file_ns_capable() when checking config space read access

Thorsten Blum (8):
      init: reject bare rodata parameter before architecture parsing
      init: use strscpy() in do_initcalls()
      init: use kmalloc() in do_initcalls()
      init: remove strlcat() and sprintf() from do_one_initcall()
      init: use strscpy() in initcall_blacklist()
      init: combine blacklist entry allocations in initcall_blacklist()
      parport: use kstrdup() in parse_data()
      init: use ARRAY_SIZE() in unknown_bootoption()

Tianyi Gao (1):
      mailmap: add entry for Tianyi Gao

Vernon Yang (1):
      ipc/shm: fix SHM_HUGETLB size overflow in newseg()

Vishal Badole (1):
      lib/group_cpus: snapshot cluster masks to keep grouping hotplug invariant

Wang Yan (1):
      selftests: kselftest/runner.sh: return early when netns creation fails

Wang Yaxin (3):
      delaytop: add delay max for delaytop
      delaytop: add timestamp of delay max
      delaytop: sort by max delay to highlight top latency processes

Wilson Felipe Pereira (2):
      init, arch: make CONFIG_COMMAND_LINE_SIZE globally configurable
      init/Kconfig: make config INIT_ENV_ARG_LIMIT user-configurable

Xiaolei Wang (1):
      params: reject command-line values for parameters without a setter

Xionggui Chen (1):
      kcov: defer PC canonicalization until tracing is enabled

Yingjie Wang (4):
      ipc: mqueue: reject negative queues_max values
      ipc/sem: account dynamically allocated sops arrays to memcg
      ipc/sem: reject negative SEMOPM values
      ipc/sem: remove obsolete SEMOPM fragmentation warning

Yuehong Wu (1):
      lib/tests: add KUnit tests for the priority sorted list (plist)

Zhiyuan Zhang (1):
      ocfs2: fix local_alloc_bh leak in ocfs2_shutdown_local_alloc()

Ziran Zhang (5):
      include/linux/jhash.h: fix kernel-doc parameter name
      list: add missing empty list check to list_cut_before()
      list: add KUnit test for list_cut_before() empty list case
      list: make list_count_nodes() take a const head
      list: document hlist_move_list() behavior for non-empty new

zhoumin (1):
      async: use ktime_us_delta() for debug timings

 .mailmap                                           |    7 +-
 Documentation/accounting/delay-accounting.rst      |   87 +-
 Documentation/admin-guide/index.rst                |    1 +
 Documentation/admin-guide/kallsyms-lineinfo.rst    |  100 +
 Documentation/security/digsig.rst                  |  101 -
 Documentation/security/index.rst                   |    1 -
 .../translations/zh_CN/security/digsig.rst         |  103 -
 .../translations/zh_CN/security/index.rst          |    1 -
 MAINTAINERS                                        |   19 +-
 arch/alpha/include/uapi/asm/setup.h                |    4 +
 arch/arc/include/asm/setup.h                       |    2 +-
 arch/arm/include/uapi/asm/setup.h                  |    6 +-
 arch/arm64/include/uapi/asm/setup.h                |    4 +
 arch/loongarch/include/uapi/asm/setup.h            |    4 +
 arch/m68k/include/uapi/asm/setup.h                 |    6 +-
 arch/microblaze/include/uapi/asm/setup.h           |    4 +
 arch/mips/include/uapi/asm/setup.h                 |    4 +
 arch/parisc/include/uapi/asm/setup.h               |    4 +
 arch/powerpc/include/uapi/asm/setup.h              |    4 +
 arch/riscv/include/uapi/asm/setup.h                |    4 +
 arch/s390/Kconfig                                  |    8 -
 arch/sparc/include/uapi/asm/setup.h                |   10 +-
 arch/um/include/asm/fpu/api.h                      |    1 +
 arch/um/include/asm/setup.h                        |    2 +-
 arch/x86/include/asm/setup.h                       |    2 +-
 arch/xtensa/include/uapi/asm/setup.h               |    4 +
 drivers/block/zram/zram_drv.c                      |    8 +-
 drivers/block/zram/zram_drv.h                      |    8 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |    2 +-
 drivers/leds/leds-pwm.c                            |    2 +-
 drivers/nvdimm/btt.h                               |    8 +-
 drivers/parport/probe.c                            |    3 +-
 drivers/rapidio/devices/rio_mport_cdev.c           |    4 +-
 drivers/rapidio/devices/tsi721.c                   |    8 +-
 drivers/rapidio/rio-sysfs.c                        |    2 +-
 drivers/soc/aspeed/aspeed-lpc-snoop.c              |    4 +-
 fs/fat/fatent.c                                    |    2 +-
 fs/fat/inode.c                                     |    6 +-
 fs/fat/misc.c                                      |    8 +-
 fs/ocfs2/Kconfig                                   |    2 +-
 fs/ocfs2/aops.c                                    | 2420 ++++++++++++++++---
 fs/ocfs2/aops.h                                    |   45 +-
 fs/ocfs2/cluster/heartbeat.c                       |    1 +
 fs/ocfs2/dlm/dlmdomain.c                           |    3 +-
 fs/ocfs2/extent_map.c                              |   34 +-
 fs/ocfs2/extent_map.h                              |    3 +
 fs/ocfs2/file.c                                    |  432 +++-
 fs/ocfs2/file.h                                    |    4 +-
 fs/ocfs2/inode.c                                   |  604 ++++-
 fs/ocfs2/inode.h                                   |    8 +
 fs/ocfs2/ioctl.c                                   |   27 +-
 fs/ocfs2/localalloc.c                              |   11 +
 fs/ocfs2/mmap.c                                    |    3 +-
 fs/ocfs2/namei.c                                   |    7 +
 fs/ocfs2/ocfs2.h                                   |   25 +-
 fs/ocfs2/ocfs2_fs.h                                |   27 -
 fs/ocfs2/ocfs2_ioctl.h                             |   26 -
 fs/ocfs2/refcounttree.c                            |  116 +-
 fs/ocfs2/suballoc.c                                |   64 +-
 fs/ocfs2/suballoc.h                                |    5 +
 fs/ocfs2/super.c                                   |   16 +-
 fs/ocfs2/xattr.c                                   |    5 +-
 fs/proc/base.c                                     |    2 +-
 fs/squashfs/block.c                                |   20 +-
 fs/squashfs/cache.c                                |    8 +-
 fs/squashfs/dir.c                                  |  118 +-
 fs/squashfs/export.c                               |  146 +-
 fs/squashfs/file.c                                 |  101 +-
 fs/squashfs/file_direct.c                          |    3 +-
 fs/squashfs/fragment.c                             |  108 +-
 fs/squashfs/id.c                                   |    9 +-
 fs/squashfs/inode.c                                |   86 +-
 fs/squashfs/namei.c                                |  146 +-
 fs/squashfs/squashfs.h                             |    9 +-
 fs/squashfs/squashfs_fs.h                          |  104 +-
 fs/squashfs/squashfs_fs_i.h                        |    4 +-
 fs/squashfs/squashfs_fs_sb.h                       |   25 +-
 fs/squashfs/squashfs_helpers.h                     |  358 +++
 fs/squashfs/super.c                                |  140 +-
 fs/squashfs/symlink.c                              |    2 +-
 fs/squashfs/xattr.c                                |   49 +-
 fs/squashfs/xattr.h                                |   21 +-
 fs/squashfs/xattr_id.c                             |  173 +-
 include/drm/drm_gem.h                              |    2 +-
 include/linux/digsig.h                             |   60 -
 include/linux/ipc_namespace.h                      |    3 +
 include/linux/jhash.h                              |    2 +-
 include/linux/kallsyms.h                           |   18 +-
 include/linux/kfence.h                             |   29 +
 include/linux/list.h                               |   10 +-
 include/linux/list_sort.h                          |    4 +-
 include/linux/mod_lineinfo.h                       |  321 +++
 include/linux/module.h                             |   40 +
 include/linux/objpool.h                            |   40 +-
 include/linux/pagemap.h                            |   11 -
 include/linux/percpu-refcount.h                    |   98 +-
 include/linux/printk.h                             |    2 +-
 include/linux/sort.h                               |   11 -
 include/linux/string.h                             |    2 +-
 include/linux/suspend.h                            |    6 -
 include/linux/swapops.h                            |    5 -
 include/linux/xarray.h                             |    4 +-
 include/linux/zsmalloc.h                           |    7 +-
 include/uapi/asm-generic/setup.h                   |    4 +
 include/uapi/linux/sem.h                           |    7 +-
 init/Kconfig                                       |   54 +-
 init/main.c                                        |   63 +-
 ipc/ipc_sysctl.c                                   |   35 +-
 ipc/mq_sysctl.c                                    |    3 +-
 ipc/msg.c                                          |   41 +-
 ipc/sem.c                                          |   28 +-
 ipc/shm.c                                          |    5 +
 ipc/util.c                                         |    3 +-
 ipc/util.h                                         |   12 +-
 kernel/async.c                                     |   10 +-
 kernel/delayacct.c                                 |   23 +-
 kernel/hung_task.c                                 |   15 +-
 kernel/kallsyms.c                                  |  110 +-
 kernel/kallsyms_internal.h                         |   11 +
 kernel/kcov.c                                      |    3 +-
 kernel/module/kallsyms.c                           |  200 ++
 kernel/module/main.c                               |   26 +
 kernel/params.c                                    |   16 +
 kernel/power/hibernate.c                           |    6 +
 kernel/power/snapshot.c                            |  137 +-
 kernel/ptrace.c                                    |    4 +
 kernel/reboot.c                                    |   14 +-
 kernel/relay.c                                     |    2 +-
 kernel/sys.c                                       |   26 +-
 kernel/taskstats.c                                 |   14 +-
 kernel/trace/bpf_trace.c                           |    2 +-
 kernel/watchdog.c                                  |    8 +-
 lib/Kconfig                                        |    9 -
 lib/Kconfig.debug                                  |  100 +
 lib/Makefile                                       |    1 -
 lib/atomic64.c                                     |    5 +-
 lib/btree.c                                        |    4 +-
 lib/fault-inject.c                                 |   83 +-
 lib/genalloc.c                                     |    6 +
 lib/group_cpus.c                                   |  125 +-
 lib/interval_tree_test.c                           |    9 +-
 lib/list_sort.c                                    |    9 +-
 lib/math/prime_numbers.c                           |   11 +-
 lib/nmi_backtrace.c                                |    4 +-
 lib/percpu-refcount.c                              |  133 +-
 lib/percpu_counter.c                               |   12 +-
 lib/plist.c                                        |   25 +
 lib/raid/raid6/Makefile                            |    4 -
 lib/raid/raid6/x86/avx2.c                          |   35 +-
 lib/raid/raid6/x86/avx512.c                        |   65 +-
 lib/raid/raid6/x86/mmx.c                           |  118 -
 lib/raid/raid6/x86/pq_arch.h                       |   69 +-
 lib/raid/raid6/x86/recov_avx2.c                    |    4 +-
 lib/raid/raid6/x86/recov_avx512.c                  |    4 +-
 lib/raid/raid6/x86/recov_ssse3.c                   |    4 +-
 lib/raid/raid6/x86/sse1.c                          |  136 --
 lib/raid/raid6/x86/sse2.c                          |   35 +-
 lib/raid/xor/Makefile                              |    2 +-
 lib/raid/xor/x86/xor-avx.c                         |    2 +-
 lib/raid/xor/x86/xor-avx512.c                      |    2 +-
 lib/raid/xor/x86/xor-mmx.c                         |  515 ----
 lib/raid/xor/x86/xor-sse.c                         |    4 +-
 lib/raid/xor/x86/xor_arch.h                        |    5 -
 lib/ratelimit.c                                    |    4 +-
 lib/sort.c                                         |  110 +-
 lib/stackdepot.c                                   |    2 +-
 lib/sys_info.c                                     |    2 +-
 lib/test_dynamic_debug.c                           |    4 +-
 lib/tests/Makefile                                 |   10 +
 lib/tests/genalloc_kunit.c                         |  508 ++++
 lib/tests/genradix_kunit.c                         |  321 +++
 lib/tests/lineinfo_kunit.c                         | 1087 +++++++++
 lib/tests/lineinfo_kunit.h                         |   22 +
 lib/tests/lineinfo_kunit_second.c                  |   21 +
 lib/tests/list-test.c                              |   18 +
 lib/tests/objpool_kunit.c                          |  338 +++
 lib/tests/plist_kunit.c                            |  719 ++++++
 lib/tests/ucs2_string_kunit.c                      |  288 +++
 lib/tests/xxhash_kunit.c                           |  260 ++
 mm/kfence/core.c                                   |   52 +-
 mm/nommu.c                                         |    1 -
 mm/shmem.c                                         |    2 +-
 mm/swap_table.h                                    |    5 -
 mm/zpdesc.h                                        |    5 -
 mm/zsmalloc.c                                      |    8 +-
 scripts/.gitignore                                 |    1 +
 scripts/Makefile                                   |    3 +
 scripts/Makefile.modfinal                          |   44 +-
 scripts/Makefile.vmlinux                           |    4 +
 scripts/bloat-o-meter                              |   23 +-
 scripts/checkpatch.pl                              |   36 +-
 scripts/decode_stacktrace.sh                       |    2 +-
 scripts/empty_lineinfo.S                           |   38 +
 scripts/gen-mod-lineinfo.sh                        |   45 +
 scripts/gen_lineinfo.c                             | 2532 ++++++++++++++++++++
 scripts/get_maintainer.pl                          |    8 +-
 scripts/kallsyms.c                                 |   11 +
 scripts/link-vmlinux.sh                            |   91 +-
 scripts/type_macros.checkpatch                     |    6 +
 security/integrity/Kconfig                         |    3 +-
 security/integrity/Makefile                        |    2 +-
 security/integrity/digsig.c                        |    5 +-
 lib/digsig.c => security/integrity/digsig_v1.c     |   53 +-
 security/integrity/integrity.h                     |    2 +
 tools/accounting/delaytop.c                        |  289 ++-
 tools/accounting/getdelays.c                       |    8 +
 tools/include/linux/compiler.h                     |    4 +
 tools/laptop/dslm/dslm.c                           |    3 +-
 tools/lib/python/kdoc/xforms_lists.py              |    1 +
 tools/testing/fault-injection/failcmd.sh           |    2 +-
 .../selftests/acct/taskstats_fill_stats_tgid.c     |    2 +-
 tools/testing/selftests/ipc/Makefile               |    2 +-
 tools/testing/selftests/ipc/msgctl_qbytes.c        |   84 +
 tools/testing/selftests/ipc/msgque.c               |   31 +-
 tools/testing/selftests/kexec/Makefile             |   26 +-
 tools/testing/selftests/kselftest/runner.sh        |    1 +
 tools/testing/selftests/prctl/Makefile             |    6 +-
 .../selftests/prctl/set-anon-vma-name-test.c       |    3 +
 tools/testing/selftests/proc/Makefile              |    2 +-
 tools/testing/selftests/proc/fd-003-kthread.c      |    5 +
 tools/testing/selftests/proc/proc-empty-vm.c       |   24 +-
 tools/testing/selftests/ptrace/set_syscall_info.c  |   74 +
 tools/testing/selftests/size/Makefile              |    9 +-
 tools/testing/selftests/size/get_size.c            |   33 +-
 tools/testing/selftests/uevent/uevent_filtering.c  |   24 +
 225 files changed, 13555 insertions(+), 2949 deletions(-)
 create mode 100644 Documentation/admin-guide/kallsyms-lineinfo.rst
 delete mode 100644 Documentation/security/digsig.rst
 delete mode 100644 Documentation/translations/zh_CN/security/digsig.rst
 create mode 100644 fs/squashfs/squashfs_helpers.h
 delete mode 100644 include/linux/digsig.h
 create mode 100644 include/linux/mod_lineinfo.h
 delete mode 100644 lib/raid/raid6/x86/mmx.c
 delete mode 100644 lib/raid/raid6/x86/sse1.c
 delete mode 100644 lib/raid/xor/x86/xor-mmx.c
 create mode 100644 lib/tests/genalloc_kunit.c
 create mode 100644 lib/tests/genradix_kunit.c
 create mode 100644 lib/tests/lineinfo_kunit.c
 create mode 100644 lib/tests/lineinfo_kunit.h
 create mode 100644 lib/tests/lineinfo_kunit_second.c
 create mode 100644 lib/tests/objpool_kunit.c
 create mode 100644 lib/tests/plist_kunit.c
 create mode 100644 lib/tests/ucs2_string_kunit.c
 create mode 100644 lib/tests/xxhash_kunit.c
 create mode 100644 scripts/empty_lineinfo.S
 create mode 100755 scripts/gen-mod-lineinfo.sh
 create mode 100644 scripts/gen_lineinfo.c
 create mode 100644 scripts/type_macros.checkpatch
 rename lib/digsig.c => security/integrity/digsig_v1.c (83%)
 create mode 100644 tools/testing/selftests/ipc/msgctl_qbytes.c

