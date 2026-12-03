Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335530;
	b=YvzJ/wXDyHJd6VZ7UrRXC+3GL6vCbpgpHEON+IDMbefj4bCCGtfv20HAtX/Xsw5xLIXO
	 2bV1LXZ1ITMUXP5yBTZNhKnxFRy8lZsob8w8nAGfUrI+c/FtJ3CgdofjkwyS4yZ4HWfaF
	 Et3msEb8Nax9Pci+3mO1pbwld+gW90nG/sQ1JgLYTeDOH9kKB77xvVgj/nxtR7W0Wp29V
	 dkd5YlqwMjRy8y5NF2cSebloURp/wY2OL8d06fK+Znj1qRqK7HKas6fWrXPoHiaoeOqII
	 X8yqTJMK+AmYjxR136kR6g/4A4oZRLNuoEXwaPxOqYdEnLneReUpihZiHO7I6A1UJBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335530;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=e2Ce4FbGS7l+QuPKDtNXrRldCfwyyuplTLoUwps+9hc=;
	b=nq3Of8YbkxUjQjLtmChXsDou5ue3nupf0NW0BXnPudGS+mw5B87+qIEzypNqlMkBw4IY
	 0O+1nZ1UUShQSBNMPUV/RMZMjhWjp/AX+RBA/1IhPosCg/iNmSDlbwjxIq79KCRLpRgby
	 cwFaZgxUjOWrpfFQd7AKjPDRyTN7pEEArYB4S/HKldZdBzmx0GWKW9LEtxIHSyHEBZJCD
	 UrsmQEBZIWTVwBC8VaZMhfVFdo5J1t8cPVso+YiCV2veDSEhf/piMEJZwbuB68JDmUcb+
	 h4eSh4UWtFddLxpbE9dtMqLq1dkPxXTETWY3uDg7QXmsfQOo9dZW5iAnZKGofkP1qjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1d4V7lIn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9204A606A32D;
	Thu,  3 Dec 2026 22:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1d4V7lIn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A81B1F000C2;
	Thu,  3 Dec 2026 22:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796335530;
	bh=e2Ce4FbGS7l+QuPKDtNXrRldCfwyyuplTLoUwps+9hc=;
	h=Date:From:To:Cc:Subject;
	b=1d4V7lInN5n4elEFfpBT+4AhQUKfwIlCKygF2mZ0Dsv8KHSRwnR0cPI5fU6ERe/8Z
	 SmHhRrNW/jXxRJPGG8ecXhQPl5SAsMgB6SxIaY9iAH1zOsaeijOut6o1QNEZkRUHCg
	 5sW8jglhrva+5Jio+9Pm2sMCyS4YzBAUoyqt6mE8=
Date: Thu, 3 Dec 2026 14:05:29 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-mm@kvack.org, mm-commits@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [GIT PULL] Non-MM hotfixes for 74-rc5
Message-Id: <20261203140529.b8e4969ca2250a3dbce3f49f@linux-foundation.org>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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


Linus, please merge this batch of other-than-MM hotfixes, thanks.


mm.git review status for linus..mm-nonmm-hotfixes-stable

Everything:

Total patches:       11
Fixes: tags:         2
cc:stable patches:   4
Reviews/patch:       0.45
Reviewed rate:       36%



The following changes since commit 6cce17ffe54a9fdcadbadfd59c00de7ac2cba25d:

  Merge tag 'staging-7.4-rc5' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging (2026-11-27 11:36:48 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-nonmm-hotfixes-stable-2026-12-03-14-02

for you to fetch changes up to d9472b052944503f2d43787ffdf52fc822b98c5e:

  .mailmap: add aliases for my many identities over the ages (2026-12-01 19:50:15 -0800)

----------------------------------------------------------------
mm.git review status for linus..mm-nonmm-hotfixes-stable

Everything:

Total patches:       11
Fixes: tags:         2
cc:stable patches:   4
Reviews/patch:       0.45
Reviewed rate:       36%

Summary of patch series in this merge:

- "ipc/msg: prevent reads after queue permission revocation"
  (Hyunho Song):

  Prevent a blocked receiver from taking a message sent after IPC_SET
  revoked its read access. Make it recheck permissions before receiving,
  including when IPC_SET races with its insertion on the wait list.

Summary of the 9 singletons in this merge:

An OCFS2 quota-file extension failure no longer tries to free a NULL
chunk, which could oops instead of returning the error. Allocate the
chunk before extending the file, so allocation failure also leaves
the file alone.

Unregister the JBD2 shrinker before OCFS2 journal shutdown takes its
semaphore. This removes a lockdep warning during unmount; the reported
cycle did not establish an actual deadlock.

----------------------------------------------------------------
Andrew Morton (1):
      ocfs2: unregister the JBD2 shrinker before journal shutdown

Atanas Filipov (1):
      mailmap: add entries for Atanas Filipov

Hyunho Song (2):
      ipc/msg: keep expelled receivers from taking new messages
      ipc/msg: serialize receive permission checks with IPC_SET

Lyude Paul (2):
      .mailmap: fix alphabetic sorting of Lance Yang
      .mailmap: add aliases for my many identities over the ages

Mukesh Kumar Savaliya (1):
      .mailmap: update email address for Mukesh Savaliya

Tushar Nimkar (1):
      .mailmap: update email address for Tushar Nimkar

Vivian Wang (1):
      mailmap: update Vivian Wang's email address

Yuanfang Zhang (1):
      mailmap: add entry for Yuanfang Zhang

Zijie Zhao (1):
      ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

 .mailmap               | 18 ++++++++++++++++--
 fs/jbd2/journal.c      | 17 +++++++++++++----
 fs/ocfs2/journal.c     |  1 +
 fs/ocfs2/quota_local.c | 13 +++++++------
 include/linux/jbd2.h   |  1 +
 ipc/msg.c              | 14 +++++++++-----
 6 files changed, 47 insertions(+), 17 deletions(-)

