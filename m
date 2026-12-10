Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946184;
	b=0PWMf0kobc+Z7n7seVIpv933q1Hl8psj0KIGojiZEx0YIe7oXhyqpaL72oM4QQoejiMW
	 D94nQ+2T9R92U/cEQ4ez3MT+T4EidFka347ACpbM98T5xA8Qo63BuAsi1450FqnORprfD
	 qqYDPkcwKL0dM1fQX+G9x3Hqx/b7PkMkMif3qyu/I0lPQPUUxgfUMCiyRlmKK/IQfN+9k
	 AC2tyfLZ0DRlP7EEl17Q6sE66FemaxAKE+a1YuAb2hCti4mEIMzae57+dHKq9d2ay7MXs
	 GvFE3b+8h79XgCVUfUEaq7L5mIsDQZ+obgC5Fr3Oqqit0R2CGUIARpPPNEc3ASg1bMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946184;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6nQqS+D+eM2Dv9pJoxJAKtm8T9/GlJpHUMN2f0XA9Kc=;
	b=ZOmZEBjI8/4upgZbBzLDtkOWeHnSegT9JX48PQWLjjc9EZPlIc90tfIaLfPYmbimuXGV
	 QhoaPBlB4e5MplgiSXz5GeqAx5VuOuhxiTQg2hwjg6UWbBnR9qNgzgsTQaBHNBkPGgA9A
	 7MntExv371jUBFCpeS2ou8Um/p/zLQ6xuCSd1sPxcvCC7ji8xYopYK3vMiz1nvBH5rQSs
	 9wJoHEw8ghlzkil+OHR7Wspy64Sm6rnapfK1jyOr0NBkIWe1/xOMaPnr9q8d9WGK2MYLY
	 3CJE+bNj+Eq3PzcITJYoZpVcTZxusW9zoxthyRbdKEi0m5/he4eFpSKxx/NS0gHeXUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wNekfVPz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35888606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wNekfVPz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAD7C1F00A04;
	Thu, 10 Dec 2026 23:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946184;
	bh=6nQqS+D+eM2Dv9pJoxJAKtm8T9/GlJpHUMN2f0XA9Kc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wNekfVPzZzQnLuzLFfiokIDsUXvjtlKmUuTjX9k1YP+pzONhLmjsIbW8BxXvcGpkn
	 BqGTMdSzDloj8EfkROqc2j3Wv+dpUfFoCO7TAm6crAPtwLvFd+KLETAzEtXycMq5L0
	 x7giQvnOEcpFbxhHa28X6xGKtQiMyGPRjxdlsoIA=
Date: Thu, 10 Dec 2026 15:43:03 -0800
To: mm-commits@vger.kernel.org,lance.yang@linux.dev,
	feng.tang@linux.alibaba.com,leon.hwang@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113151451.72419-1-leon.hwang@linux.dev>
References: <20261113151451.72419-1-leon.hwang@linux.dev>
Subject: [merged mm-nonmm-stable] lib-sys_info-avoid-showing-locks-info-twice-in-__sys_info.patch removed from -mm tree
Message-Id: <20261210234303.DAD7C1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/sys_info: avoid showing locks info twice in __sys_info
has been removed from the -mm tree.  Its filename was
     lib-sys_info-avoid-showing-locks-info-twice-in-__sys_info.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Leon Hwang <leon.hwang@linux.dev>
Subject: lib/sys_info: avoid showing locks info twice in __sys_info
Date: Fri, 13 Nov 2026 23:14:51 +0800

In __sys_info(), if the si_mask has both SYS_INFO_TASKS and
SYS_INFO_LOCKS, the locks info will be printed twice:
debug_show_all_locks() is also called inner show_state().

Since commit
8b2b9b4f6f4f ("hung_task: add hung_task_sys_info sysctl to dump sys info on task-hung"),
hung_task will print locks info twice when
sysctl -w kernel.hung_task_sys_info="tasks,locks".

[ 4658.894440]
               Showing all locks held in the system:
[ 4658.894445] locks held by khungtaskd/119: 1, last CPU#7:
[ 4658.894449]  #0: ffffffff9159cd00 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks+0x3b/0x1f0
[ 4658.894468] locks held by cat/674: 1, on CPU#8:
[ 4658.894472]  #0: ffffffffc01681a0 (dummy_mutex){+.+.}-{4:4}, at: read_dummy_mutex+0x34/0x80 [hung_task_tests]
[ 4658.894487] locks held by cat/676: 1, on CPU#8:
[ 4658.894490]  #0: ffffffffc01681a0 (dummy_mutex){+.+.}-{4:4}, at: read_dummy_mutex+0x34/0x80 [hung_task_tests]
[ 4658.894504] locks held by dmesg/677: 5, last CPU#8:
[ 4658.894507]  #0: ff426e3f828ee0a0 (&tty->ldisc_sem){++++}-{0:0}, at: ldsem_down_read+0x34/0x40
[ 4658.894521]  #1: ff426e3f828ee128 (&tty->atomic_write_lock){+.+.}-{4:4}, at: file_tty_write.isra.0+0xaa/0x360
[ 4658.894535]  #2: ff426e3f828ee2c8 (&tty->termios_rwsem){++++}-{4:4}, at: n_tty_write+0x9d/0x4c0
[ 4658.894549]  #3: ff4fe07e82c57370 (&ldata->output_lock){+.+.}-{4:4}, at: remove_wait_queue+0x1b/0x60
[ 4658.894563]  #4: ffffffff927b1278 (&port_lock_key){-.-.}-{3:3}, at: uart_write_room+0x4e/0x230

[ 4658.894581] =============================================

[ 4658.894583]
               Showing all locks held in the system:
[ 4658.894586] locks held by khungtaskd/119: 1, last CPU#7:
[ 4658.894589]  #0: ffffffff9159cd00 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks+0x3b/0x1f0
[ 4658.894604] locks held by cat/674: 1, on CPU#8:
[ 4658.894607]  #0: ffffffffc01681a0 (dummy_mutex){+.+.}-{4:4}, at: read_dummy_mutex+0x34/0x80 [hung_task_tests]
[ 4658.894622] locks held by cat/676: 1, on CPU#8:
[ 4658.894625]  #0: ffffffffc01681a0 (dummy_mutex){+.+.}-{4:4}, at: read_dummy_mutex+0x34/0x80 [hung_task_tests]
[ 4658.894639] locks held by dmesg/677: 5, last CPU#8:
[ 4658.894642]  #0: ff426e3f828ee0a0 (&tty->ldisc_sem){++++}-{0:0}, at: ldsem_down_read+0x34/0x40
[ 4658.894655]  #1: ff426e3f828ee128 (&tty->atomic_write_lock){+.+.}-{4:4}, at: file_tty_write.isra.0+0xaa/0x360
[ 4658.894669]  #2: ff426e3f828ee2c8 (&tty->termios_rwsem){++++}-{4:4}, at: n_tty_write+0x9d/0x4c0
[ 4658.894683]  #3: ff4fe07e82c57370 (&ldata->output_lock){+.+.}-{4:4}, at: n_tty_write+0x190/0x4c0
[ 4658.894697]  #4: ffffffff927b1278 (&port_lock_key){-.-.}-{3:3}, at: uart_write_room+0x4e/0x230

[ 4658.894713] =============================================

To avoid showing locks info again, check '!(si_mask & SYS_INFO_TASKS)'
when checking 'si_mask & SYS_INFO_LOCKS' in __sys_info().

Link: https://patch.msgid.link/20261113151451.72419-1-leon.hwang@linux.dev
Fixes: 8b2b9b4f6f4f ("hung_task: add hung_task_sys_info sysctl to dump sys info on task-hung")
Signed-off-by: Leon Hwang <leon.hwang@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Feng Tang <feng.tang@linux.alibaba.com>

 lib/sys_info.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/lib/sys_info.c~lib-sys_info-avoid-showing-locks-info-twice-in-__sys_info
+++ a/lib/sys_info.c
@@ -147,7 +147,7 @@ static void __sys_info(unsigned long si_
 	if (si_mask & SYS_INFO_TIMERS)
 		sysrq_timer_list_show();
 
-	if (si_mask & SYS_INFO_LOCKS)
+	if ((si_mask & SYS_INFO_LOCKS) && !(si_mask & SYS_INFO_TASKS))
 		debug_show_all_locks();
 
 	if (si_mask & SYS_INFO_FTRACE)
_

Patches currently in -mm which might be from leon.hwang@linux.dev are


