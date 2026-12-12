Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065579;
	b=XLAtgmLayuD0pVxxFMJ/MgdUk498DbbYkVbatWsRwUidLnCCyXsszRyVLRH5P2cCqfzS
	 CfDa4jg+lAMktG+ZbOuSCX6pgXJ4RKLtoI7+PNC82ARHWyU8666JCf0BpWuZ3iqo/4kZC
	 6LvTvO0P0mMG6xLv+OgwkMI3qDwP6fT4lhSJyx10lWVSacWXQGTJud7337QamcvoY3M90
	 q5UT4vcRzlN4QvpK/VcmjrLHUVYizR3NcGYUBpznMdIcG/tT4HozBysmgLjPz+O+nlLY6
	 YuyUCJeY+r2T8LMZ1rrt5VWJzJQwzxmNuUuNZKMjUr+oq2QENeOiNtphw1/q9+DHZ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065579;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tH9H/LKMVdEClDgRE2JBhdFEtvv0GSL5PW7x30C8reI=;
	b=UZWWa1P/7Z+gaBA+iBpOvsTXzjXQ7sGbHJbCg4kISskV98fndV+Ty/POZtC2PuNfVH80
	 kauQd9Chf8MxD5beio662aHNQExc6DaRfvn/1RatiiRAx7JSkAA8XzS/On+fYbroiMH9F
	 gzwlcIyvfx5xAkF8tFeT7kpG3GfIeGyPUMByDUoxqDB3ZR1imHOvhGAmNU5KP7pzv9DBY
	 44HJpw7lALISDYnxw4o+GtdoSYUZFY13nRs7XbPhRjdrZ51HKgXRT0wtTfzywn9MJXHSZ
	 /C4c0gvWWYSdf3k7Q87WveI2mJLlffEgG4/JluzzGwvayFIN2QX0VR+w5K1Dmffnt2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xsDjYEYN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69039606A31D;
	Sat, 12 Dec 2026 08:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xsDjYEYN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD9C1F01562;
	Sat, 12 Dec 2026 08:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065579;
	bh=tH9H/LKMVdEClDgRE2JBhdFEtvv0GSL5PW7x30C8reI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xsDjYEYN5Rom35N2CJp6VdAyQBDv+dTMMIXoH1aFu5PtULwZ4V4n8iIDOahO19v2n
	 0+3fPMPa6KNumVlS3m09oz/LKTlAcDvilmvkq+IaersLCTIgwz5QqT0znDaU1SNj+C
	 BljJ72NRUZfJe49Z5x9BACB+ICajqqz1qogFlCaM=
Date: Sat, 12 Dec 2026 00:52:58 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,rostedt@goodmis.org,
	mingo@kernel.org,mhiramat@kernel.org,liam@infradead.org,david@kernel.org,
	daniel@iogearbox.net,ast@kernel.org,andrii@kernel.org,jthoughton@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201211926.3463573-1-jthoughton@google.com>
References: <20261201211926.3463573-1-jthoughton@google.com>
Subject: [merged mm-stable] mm-maccess-check-nmi_uaccess_okay-in-user-nofault-helpers.patch removed from -mm tree
Message-Id: <20261212085258.CFD9C1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/maccess: check nmi_uaccess_okay() in user nofault helpers
has been removed from the -mm tree.  Its filename was
     mm-maccess-check-nmi_uaccess_okay-in-user-nofault-helpers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: James Houghton <jthoughton@google.com>
Subject: mm/maccess: check nmi_uaccess_okay() in user nofault helpers
Date: Tue, 01 Dec 2026 21:19:26 +0000

Unlike copy_from_user_nofault(), which checks nmi_uaccess_okay() before
accessing user memory, copy_to_user_nofault(),
strncpy_from_user_nofault(), and strnlen_user_nofault() do not.

On x86, nmi_uaccess_okay() verifies that cpu_tlbstate.loaded_mm matches
current->mm.  Even when current->mm is non-NULL, the active CR3 can point
to a different address space in several windows:

 - during context_switch() between switch_mm_irqs_off() and switch_to(),
 - during kthread_use_mm() between assigning tsk->mm and completing
   switch_mm_irqs_off(), and
 - while a temporary mm (such as text_poke_mm or efi_mm) is loaded via
   use_temporary_mm().

When an NMI, kprobe, tracepoint, or BPF tracing program invokes
strncpy_from_user_nofault() or strnlen_user_nofault() (for example via
bpf_probe_read_user_str() or fetch_store_string_user()) during one of
these windows, the access proceeds against the wrong page tables.  While
bpf_probe_write_user() already checks nmi_uaccess_okay() itself,
copy_to_user_nofault() is exported and should provide the same guarantee
as the rest of the user nofault helpers.

Check nmi_uaccess_okay() in copy_to_user_nofault(),
strncpy_from_user_nofault(), and strnlen_user_nofault(), failing with
-EFAULT (or 0 for strnlen_user_nofault()) if the loaded mm does not match
current->mm.

Link: https://patch.msgid.link/20261201211926.3463573-1-jthoughton@google.com
Fixes: 3d7081822f7f ("uaccess: Add non-pagefault user-space read functions")
Fixes: 1d1585ca0f48 ("uaccess: Add non-pagefault user-space write function")
Signed-off-by: James Houghton <jthoughton@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-5fcfa8c4-b00c-4ee4-95c6-4b24ec497bca
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Alexei Starovoitov <ast@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: <stable@vger.kernel.org>

 mm/maccess.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/mm/maccess.c~mm-maccess-check-nmi_uaccess_okay-in-user-nofault-helpers
+++ a/mm/maccess.c
@@ -150,6 +150,9 @@ long copy_to_user_nofault(void __user *d
 {
 	long ret = -EFAULT;
 
+	if (!nmi_uaccess_okay())
+		return ret;
+
 	if (access_ok(dst, size)) {
 		pagefault_disable();
 		ret = __copy_to_user_inatomic(dst, src, size);
@@ -188,6 +191,9 @@ long strncpy_from_user_nofault(char *dst
 	if (unlikely(count <= 0))
 		return 0;
 
+	if (!nmi_uaccess_okay())
+		return -EFAULT;
+
 	pagefault_disable();
 	ret = strncpy_from_user(dst, unsafe_addr, count);
 	pagefault_enable();
@@ -222,6 +228,9 @@ long strnlen_user_nofault(const void __u
 {
 	int ret;
 
+	if (!nmi_uaccess_okay())
+		return 0;
+
 	pagefault_disable();
 	ret = strnlen_user(unsafe_addr, count);
 	pagefault_enable();
_

Patches currently in -mm which might be from jthoughton@google.com are


