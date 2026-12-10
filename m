Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946181;
	b=le4d99ZmTwLlzJkP0u9AMHpdBnHgMxlmyg9kCj8VHqJBsNBFD0mJvCBV6cylcjtwzn87
	 F3JLIeXLK0G50BfML4e2Pp0+0HvoSNtOyRRL6fWfDMzZLafxd0QTHJ/uuUB6ewi6Uas0Q
	 PrXG/ZDN3w0FQNIGKz+8uL6cUTrYzIYmaYKHy4ZD8+e4IcdJQ3fasqWcgnB4B0fYszxol
	 bJzTSdIyED54MaiTigjY7NyNbUqyhWhYH/6UVSppm6gnfK7JRxCqMB7YnycUrMRTpPyfw
	 frvof6dEMp6UC/YePT5q6qNJ7NWNl6H9+uykxsda7TY87jYt0oC7+sxOdBK1FoYIveA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946181;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=cliMu8c+liVpKh2BNojcULGQMRHsZXOITzXuEUKOApE=;
	b=ljsncbQuTPjEkTOm0oIxmR4hTFaz+3gkof+V/34173MfB+cWcpO3lhnQNQnPzaM+Y/XV
	 NFCUsxlDQ/Y1bbmqptMLv7oK5Ad93wfu3E7WYuLto1puQb5WZYJssz9drzV7gFs/lwlNx
	 q+KUAjeCB+C895Bn32qmx4oJiHo6Y76QReF0y2V2WHpKcYAizbToahI49aRUiZ1PB+A1Z
	 fe1CTahkVB4xofiRDIq6QzFrII8cEvQVhPXKGqCHx3xbYYosgSTdUyzA6DwRNZUPI5FdJ
	 0HK8QtxFesgXKpvB5oCrKVTuUyjxcqJ5dFyN4EXUS1DPFZFzLOgbuq1mXpfTYnDfkmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=J0PgpNdi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E77606A31A;
	Thu, 10 Dec 2026 23:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=J0PgpNdi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4882A1F00A15;
	Thu, 10 Dec 2026 23:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946181;
	bh=cliMu8c+liVpKh2BNojcULGQMRHsZXOITzXuEUKOApE=;
	h=Date:To:From:Subject;
	b=J0PgpNdi2xxXZ4cnq8TjsLlIJbqgPe6q4xhctK9IVqHxXvybsQyl35HzPOl6PBTvt
	 kD5gVS64beiUybUBKub/g/gRXjBpN4Q81pPyF7ij73Yidttsgja1N6PkCj9bcVXpFP
	 xEPsro7T9rjbV3qRKd/oK05SVU7EEWMsDkHjyD6U=
Date: Thu, 10 Dec 2026 15:43:00 -0800
To: mm-commits@vger.kernel.org,
	syzbot+8fdf0d8e10bdde1c2e88@syzkaller.appspotmail.com,stable@vger.kernel.org,
	peterz@infradead.org,oleg@redhat.com,npiggin@gmail.com,
	matthias.bgg@gmail.com,ebiederm@xmission.com,bradley.morgan@linux.dev,
	angelogioacchino.delregno@collabora.com,leitao@debian.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-nonmm-stable] reboot-halt-when-power-off-fails.patch removed from -mm tree
Message-Id: <20261210234301.4882A1F00A15@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: reboot: halt when power off fails
has been removed from the -mm tree.  Its filename was
     reboot-halt-when-power-off-fails.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Breno Leitao <leitao@debian.org>
Subject: reboot: halt when power off fails
Date: Tue, 10 Nov 2026 07:24:34 -0800

The reboot syscall calls do_exit(0) when kernel_power_off() returns.  That
happens when no power off handler takes the machine down, since
machine_power_off() returns to its caller on x86, arm, arm64 and sh.

For example, an x86 kernel built with CONFIG_ACPI_REDUCED_HARDWARE_ONLY
cannot power off QEMU's pc and q35 machines.  Their FADT is not
hardware-reduced, so acpi_power_off() is still registered.  But the legacy
sleep code is compiled out and the FADT has no sleep control register, so
acpi_enter_sleep_state() returns AE_NOT_EXIST.

On x86, arm and arm64, interrupts are disabled by then, and do_exit()
warns. syzbot hit this on a GCE VM:

  ACPI: PM: Preparing to enter system sleep state S5
  kvm: exiting hardware virtualization
  reboot: Power down
  ------------[ cut here ]------------
  irqs_disabled()
  WARNING: kernel/exit.c:930 at do_exit+0x1cf7/0x2ae0 kernel/exit.c:930, CPU#0: init/6193
  CPU: 0 UID: 0 PID: 6193 Comm: init Tainted: G             L      syzkaller #0 PREEMPT(full)
  Call Trace:
   <TASK>
   __do_sys_reboot+0x36e/0x400 kernel/reboot.c:784
   do_syscall_64+0x115/0x840 arch/x86/entry/syscall_64.c:94
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

If the caller is init, do_exit() then panics. Exiting does not help
the other callers either: the devices are already shut down, and the
task still holds system_transition_mutex.

Halt instead, as the syscall already does when no power off handler is
registered, and as most other architectures do in machine_power_off().

Use machine_halt() rather than kernel_halt(). kernel_power_off() has
already run the shutdown sequence, and kernel_halt() would call the
reboot notifiers again with interrupts disabled.

Keep the fallback in the syscall.  hw_failure_emergency_action_func()
relies on kernel_power_off() returning, so that it can try an emergency
restart.

Link: https://lore.kernel.org/20261110-reboot-make-task-dead-v1-1-af88a3f37bf7@debian.org
Link: https://lore.kernel.org/all/20260713062332.21131-1-include@grrlz.net/
Fixes: 001c28e57187 ("exit: Detect and fix irq disabled state in oops")
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+8fdf0d8e10bdde1c2e88@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=8fdf0d8e10bdde1c2e88
Suggested-by: Oleg Nesterov <oleg@redhat.com>
Link: https://lore.kernel.org/all/20250404152006.GF3720@redhat.com/
Acked-by: Oleg Nesterov <oleg@redhat.com>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Eric W. Biederman <ebiederm@xmission.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Konrad Dybcio <angelogioacchino.delregno@collabora.com>
Cc: <stable@vger.kernel.org>

 kernel/reboot.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/kernel/reboot.c~reboot-halt-when-power-off-fails
+++ a/kernel/reboot.c
@@ -791,6 +791,9 @@ SYSCALL_DEFINE4(reboot, int, magic1, int
 
 	case LINUX_REBOOT_CMD_POWER_OFF:
 		kernel_power_off();
+		pr_emerg("Power off failed: System halted instead\n");
+		/* kernel_power_off() already ran the shutdown, only halt. */
+		machine_halt();
 		do_exit(0);
 		break;
 
_

Patches currently in -mm which might be from leitao@debian.org are


