Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065552;
	b=nLP8+V/InuFvBIA8ONx6rw1Byt45j06nTPT+QRDUih1D0UuptGWU37gOgfaU1GLmo/xh
	 ePUnnJYZa9uU8PbDb4mhGsRTZGsMMWJ22V+vn7Dcr+VyPiBKBgRiT10KUP4Q77V1YpD5H
	 e8dZ+U65cUkylPcOu4M0mRXq4dWKqadAGs5hM3CE2SKCmNgcaKEWZp5sz4vkle6j5Bz8z
	 qB1rdg1PpYzxIKc3kV4skdWSQav3sRHUxR5DqgCiHfT7wvTBAVjb60edCouyUan9kQM+p
	 ppvH2K8O6DcelrT55wPrtqYm1v/+zIPIVUNugL93mFaOO6QIl/CsN8IIen0blehoePw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065552;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=W3mBsOh0vfDsMBwRl8a5OliO+xOduSjlsLtdiorToy0=;
	b=txzRjOKjNDHV630YA44X6n0IMzJiloitzfP8g3XK3/9RmceTXbvkhRyqMDptAXXOILLr
	 r84C3TMAgYnWgoKZYcQujB2c9AfQuPFu2bJu+IRSe4ZxJCu6MyLlFKQ4QrZ7lFnSgvoZj
	 l+lCy0SNwMYFNtDvMi8HGYaaHDpWI4au+rRFRvyTYOdOyWq+IYj/G4tFD6rRNh3MTwxoK
	 abtTenuOxI329hl7XAKAnqcZeUgJgQp6dhhGNlu05VeAsqp9SJ3faSArN5Sc8Jg9Ai77D
	 8keB5weJLS6fLZtN/SCoVa9WzNKXdC+e2PnHbZm0WW4iswBIAqem/TXYWNSQRd+UYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fItaOdRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20E6606A31A;
	Sat, 12 Dec 2026 08:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fItaOdRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA52A1F01562;
	Sat, 12 Dec 2026 08:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065551;
	bh=W3mBsOh0vfDsMBwRl8a5OliO+xOduSjlsLtdiorToy0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fItaOdRxkiJOstPLF460UNJmL72z8PD9w+Kk8onLLQ6GvWE2a+GZnaAPcMdJuK/Ah
	 BuD44ULji4p4yhzlfXXwbhYgGrmbAo824h/xIvRZhwGYOuguqEo+MQSlzGSzhPSsQa
	 ywwP11N7jrGBfelqcaSwXPiVnjl2XVzuHUlmd0qA=
Date: Sat, 12 Dec 2026 00:52:31 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,usama.anjum@arm.com,
	surenb@google.com,stable@vger.kernel.org,skhan@linuxfoundation.org,
	sfr@canb.auug.org.au,rppt@kernel.org,rientjes@google.com,riel@redhat.com,
	rdunlap@infradead.org,pfalcato@suse.de,mirq-linux@rere.qmqm.pl,
	mhocko@suse.com,mason@kernel.org,liam@infradead.org,jannh@google.com,
	jaharkes@cs.cmu.edu,hughd@google.com,hannes@cmpxchg.org,david@readahead.eu,
	david@kernel.org,corbet@lwn.net,avagin@gmail.com,arnd@arndb.de,
	alexs@kernel.org,akpm@linux-foundation.org,ljs@kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
Subject: [merged mm-stable] coda-never-point-a-files-f_mapping-at-a-containers-mapping.patch removed from -mm tree
Message-Id: <20261212085231.AA52A1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: coda: never point a file's f_mapping at a container's mapping
has been removed from the -mm tree.  Its filename was
     coda-never-point-a-files-f_mapping-at-a-containers-mapping.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: coda: never point a file's f_mapping at a container's mapping
Date: Fri, 27 Nov 2026 19:45:40 +0000

Patch series "mm: AI-generated fixes for coda, madvise, mprotect and
PAGEMAP_SCAN".

The usual stuff - glorious gifts of AI goodness transmuted into a smoother
form by yours truly.


This patch (of 4):

Coda file systems stack differently from other stacked file systems.

On mmap(), coda_file_mmap() switches both the Coda inode's i_mapping and
the Coda file's f_mapping for the mapping of the container file. This
causes two problems.

Firstly, the container file may not remain pinned, at which point this may
result in a dangling reference in coda_file->f_mapping, and so a
use-after-free in mmap() or lseek().

This can happen when you open the same inode across two files, mmap()'ing
in one, which assigns the i_mapping, and open()'ing another, which assigns
that i_mapping to the file's f_mapping, if the cache manager gave the two
files different containers. Each file pins only its own container.

Consider (A, B = separate open files of the same inode):

    A, with container C1            B, with container C2
    ====================            ====================
    mmap()
      coda_file_mmap()
        i_mapping = C1's mapping
                                    open()
                                      do_dentry_open()
                                        f_mapping = i_mapping
                                        coda_open()
                                          cfi_container = C2
    munmap()
    close()
      coda_release()
        i_mapping = &i_data
        fput(C1), the last one
                                    mmap()
                                      mmap_region()
                                        mapping_map_writable(f_mapping)

Secondly, mmap_region() takes a temporary i_mmap_writable count on
file->f_mapping ahead of the mmap hook, and drops it on file->f_mapping
afterwards. As the hook changes f_mapping in between, the count is dropped
on the container's mapping rather than on the mapping it was taken on:

    i_mmap_writable of                          Coda  container
    mmap_region()
      mapping_map_writable(file->f_mapping)       1       0
      __mmap_region()
        coda_file_mmap()
          coda_file->f_mapping = host_file->f_mapping
          vma->vm_file = get_file(host_file)
        vma_link_file()
          mapping_allow_writable()                1       1
      mapping_unmap_writable(file->f_mapping)     1       0
    munmap()
      mapping_unmap_writable()                    1      -1

The container's count is negative after munmap(), so the next shared
mapping of that Coda file, if it is open for writing, fails with -EPERM.

Fix both issues by no longer updating coda_file->f_mapping in
coda_file_mmap(), and by having coda_open() always assign the canonical
mapping of the inode, as do_dentry_open() may have propagated an i_mapping
which coda_file_mmap() redirected.

Link: https://lore.kernel.org/20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org
Link: https://patch.msgid.link/20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 4bb5f5d9395b ("mm: allow drivers to prevent new writable mappings")
Fixes: 5de195060b2e ("mm: resolve faulty mmap_region() error path behaviour")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Pedro Falcato <pfalcato@suse.de>
Acked-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/aw2EjGyP_g-VGVGf@gremlin
Cc: Jan Harkes <jaharkes@cs.cmu.edu>
Cc: David Rheinsberg <david@readahead.eu>
Cc: Hugh Dickins <hughd@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Alex Shi <alexs@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Rientjes <rientjes@google.com>
Cc: Rik van Riel <riel@redhat.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Michał Mirosław <mirq-linux@rere.qmqm.pl>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Stephen Rothwell <sfr@canb.auug.org.au>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Andrei Vagin <avagin@gmail.com>
Cc: <stable@vger.kernel.org> # 5.3.x

 fs/coda/file.c |   14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

--- a/fs/coda/file.c~coda-never-point-a-files-f_mapping-at-a-containers-mapping
+++ a/fs/coda/file.c
@@ -182,7 +182,6 @@ coda_file_mmap(struct file *coda_file, s
 
 	cii = ITOC(coda_inode);
 	spin_lock(&cii->c_lock);
-	coda_file->f_mapping = host_file->f_mapping;
 	if (coda_inode->i_mapping == &coda_inode->i_data)
 		coda_inode->i_mapping = host_inode->i_mapping;
 
@@ -248,6 +247,19 @@ int coda_open(struct inode *coda_inode,
 
 	host_file->f_flags |= coda_file->f_flags & (O_APPEND | O_SYNC);
 
+	/*
+	 * On mmap coda_inode->i_mapping is updated to point at the mapping of
+	 * the mmap()'d file's container, and do_dentry_open() propagates that
+	 * to coda_file->f_mapping.
+	 *
+	 * However coda_file's container may differ, in which case the lifetime
+	 * of that mapping may not match that of coda_file.
+	 *
+	 * To avoid a dangling pointer, reassign the mapping to the canonical
+	 * one.
+	 */
+	coda_file->f_mapping = &coda_inode->i_data;
+
 	cfi->cfi_magic = CODA_MAGIC;
 	cfi->cfi_mapcount = 0;
 	cfi->cfi_container = host_file;
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch
mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch
percpu-fix-contig-hints-that-are-too-low.patch
percpu-search-the-whole-reserved-chunk.patch
mm-filemap-convert-fault-and-readahead-logic-to-use-vma_flags_t.patch
mm-madvise-convert-madvise_vma_behavior-to-use-vma_flags_t.patch
mm-convert-miscellaneous-vma-flag-tests-to-use-vma_flags_t.patch
fs-proc-task_mmu-convert-vma-flag-tests-to-use-vma_flags_t.patch
fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch
uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch
perf-convert-vma-flag-tests-to-use-vma_flags_t.patch
apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch
ima-convert-vma-flag-tests-to-use-vma_flags_t.patch
ipe-convert-vma-flag-tests-to-use-vma_flags_t.patch

