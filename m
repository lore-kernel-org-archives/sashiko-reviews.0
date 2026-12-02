Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.196.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230303;
	b=x/QDa++dPg5R0iTPZzPyPsv4XVwTqh9Uy5DXwIkOHVuENZaZ+eO45w0Qm0rJFSeAMSiy
	 JY3PkQ2UiNlVcMvyFeKpFU+iSm+N1LWtethSKewZZcjsZwdjv4REPGQ3xNBncXeuQ4KVs
	 lirKKJMiDeTUUlxQUefd4CFy89aM9WMnEULfzkc82qF8PO20rFvTtVvMXDinJ8KMI6CFI
	 vtWzzzh7HKxvnexjpA9JQFuH8BjfeJCY6ThIZX4zSY/PK8mSW1G5oykPw1p/0DGJ26qwh
	 GnHNZdV8Bk5FAhCVH0nLPRbaPcE81oA9AWRWA6bZ0Z8g0UMd6FZuKSyiRkP4dldEbKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230303;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ymzazevqnRXnD2MrFYnkbrCEd4y2xFp78x+KZHsE0v4=;
	b=HFXexfLBkM1gjwzHHrdepjImgWPYwrXOynfr7ayI/MSMwYHlRVhr0IxvtzkwqA90Qj7I
	 29AWJsqcTQ4V5UqLh4KERFrH0Tu5dmtogECPHTSUzPH0/BkSR8my6PJgIojlde+eB3t8b
	 K9s0vkyrNY0kr0r2gpLD1n+xiwZcZCi6uoAt4gDrqayUXZSfLHcT49NStqNIhI8QYT0E8
	 TK6prC5u+VxkPk1nBGNlXqdxgk198lKNTBEZv2sCM6ByzMa4XCLeGrH4vH92BZ3r+Uf0Z
	 m4GGsrFPXW/PwFoI6Zv1SP8IQ9TbrUI6hCsG2Fu7p+MkLzmCRY5FBEUvWtFKExpHZqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nod.at;
	spf=fail smtp.mailfrom=nod.at;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=xS4b1Gy2;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=NW0bFNgX;
	arc=none smtp.remote-ip=188.245.196.96
Received: from calculus.sigma-star.at (calculus.sigma-star.at [188.245.196.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37289606A323
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 16:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37289606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nod.at
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nod.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=xS4b1Gy2;
	dkim=pass (2048-bit key, unprotected) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=NW0bFNgX
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796230278; bh=ymzazevqnRXnD2MrFYnkbrC
	Ed4y2xFp78x+KZHsE0v4=; b=xS4b1Gy2Rwg/p45EQQFS8MJAui1qMIyGVhFqEbzAazQm1CVPtN
	S1+aqgk/oHqveI3b6ynPNSyEpZ4liBnRI2CA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796230278; bh=ymzazevqnRXnD2MrFYnkbrC
	Ed4y2xFp78x+KZHsE0v4=; b=NW0bFNgXilsD/EBf+a7JzJOTbkBDnTzlHB1mdWw8vmnwNTiXE0
	fRVQ/8UtqE2ARtWFnvt+wB13jw/p4Yvn09uwvAj/LlStWVaLIAhSdeoJzkX3tSYBtNOPonD8G0U
	McgncD/BakcVmIFqGe9l3FUOWgt0R7kh9km2uyNHkTcNfmeiZqMsAZ1goU8GLzkVxCp74lfZ3PB
	R6CnUkhtaRspq8dXLJy6jO7yad1TTh4Jqbmj8/K4JCDY/IvyC6rg9z8xmVhsG6cpApaDitTp5Vl
	BfNVPUuzthc1mO4PCObmbwM1UYrQmDApXh0pp8dd3/2XOWL3gGvzDiQVhUBHFIR3OFw==;
From: "Richard Weinberger" <richard@nod.at>
To: <sashiko-reviews@lists.linux.dev>, "Tristan Madani" <tristmd@gmail.com>,
 "David Woodhouse" <dwmw2@infradead.org>
Cc: "Haris Iqbal" <haris.iqbal@linux.dev>, "KaiGai Kohei"
 <kaigai@ak.jp.nec.com>, <linux-mtd@lists.infradead.org>, "Tristan Madani"
 <tristan@talencesecurity.com>,
 <syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com>
Subject: =?us-ascii?Q?AW:_[PATCH_v4]_jffs2:_free_xattr_refs_before_deletin?=
 =?us-ascii?Q?g_inode_cache_in_jffs2=5Fdo=5Fclear=5Finode?=
Message-ID: <mx6d4p9q.05e3190c-c914-4031-85d1-52c00da9a2c6@nod.at>
In-Reply-To: <sashiko-outbox-246013@kernel.org>
References: <20261202142230.2786265-1-tristmd@gmail.com>
 <sashiko-outbox-246013@kernel.org>
Date: Wed, 2 Dec 2026 16:51:18 +0000
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Am Wed, Dec 2, 2026, 15:54 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] jffs2: slab use-after-free and double-free via
>   jffs2_xattr_free_inode()
> - [Medium] jffs2: race in jffs2_do_clear_inode() sleeping before
>   jffs2_del_ino_cache()
> --
>=20
> commit f0babf6847b43591c83eb9e29c15e43ea415f4c6
> Author: Tristan Madani <tristan@talencesecurity.com>
>=20
> jffs2: free xattr refs before deleting inode cache in jffs2_do_clear_inod=
e
>=20
> This commit calls jffs2_xattr_free_inode() before jffs2_del_ino_cache() i=
n
> jffs2_do_clear_inode() to clear any remaining xattr references on the
> inode cache entry before deleting it.
>=20
> > diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
> > index 1caabff9dc910..9ff780e5f65f1 100644
> > --- a/fs/jffs2/readinode.c
> > +++ b/fs/jffs2/readinode.c
> > @@ -1439,8 +1439,10 @@ void jffs2_do_clear_inode(struct jffs2_sb_info *=
c, struct jffs2_inode_info *f)
> > =20
> >  	if (f->inocache && f->inocache->state !=3D INO_STATE_CHECKING) {
> >  		jffs2_set_inocache_state(c, f->inocache, INO_STATE_CHECKEDABSENT);
> > -		if (f->inocache->nodes =3D=3D (void *)f->inocache)
> > +		if (f->inocache->nodes =3D=3D (void *)f->inocache) {
> > +			jffs2_xattr_free_inode(c, f->inocache);
> >  			jffs2_del_ino_cache(c, f->inocache);
> > +		}
> >  	}
> > =20
> >  	mutex_unlock(&f->sem);
>=20
> [Severity: High]
> Does calling jffs2_xattr_free_inode() here cause a use-after-free and
> double free of struct jffs2_xattr_ref and struct jffs2_xattr_datum?
>=20
> Each on-flash xattr node is tracked by a physical jffs2_raw_node_ref in
> c->blocks whose next_in_ino list terminates directly at the
> jffs2_xattr_ref or jffs2_xattr_datum object:
>=20
> fs/jffs2/nodelist.h:jffs2_raw_ref_to_ic() {
> 	while(raw->next_in_ino)
> 		raw =3D raw->next_in_ino;
>=20
> 	/* NB. This can be a jffs2_xattr_datum or jffs2_xattr_ref and
> 	   not actually a jffs2_inode_cache. Check ->class */
> 	return ((struct jffs2_inode_cache *)raw);
> }
>=20
> jffs2_xattr_free_inode() is an unmount teardown helper that immediately
> frees ref and xd back to their slab caches without unlinking or obsoletin=
g
> their raw_node_ref chains in c->blocks.  In the normal unmount path,
> jffs2_free_ino_caches() runs right before jffs2_free_raw_node_refs()
> bulk-frees the raw_node_ref arrays.
>=20
> When jffs2_do_clear_inode() runs earlier (for example during runtime
> eviction after jffs2_iget() fails and obsoletes an inode's dnodes while
> pino_nlink > 0, or during unmount before jffs2_put_super() flushes the
> write buffer), the physical raw_node_ref entries for the xattrs remain
> live in c->blocks.  Later calls to jffs2_raw_ref_to_ic() during garbage
> collection (jffs2_garbage_collect_pass()), eraseblock cleanup
> (jffs2_remove_node_refs_from_ino_list()), or write-buffer recovery will
> follow raw->next_in_ino into the freed xattr_ref and xattr_datum objects
> (and dereference the freed inocache via ref->ic) and free them a second
> time via jffs2_release_xattr_ref() and jffs2_release_xattr_datum().
>=20
> [Severity: Medium]
> Can sleeping in jffs2_xattr_free_inode() after setting the inocache state
> to INO_STATE_CHECKEDABSENT also allow a concurrent reader to claim the
> same f->inocache before jffs2_del_ino_cache() unlinks it?
>=20
> jffs2_set_inocache_state() sets f->inocache->state to
> INO_STATE_CHECKEDABSENT, wakes c->inocache_wq, and drops c->inocache_lock
> while f->inocache is still linked in c->inocache_list.  When
> jffs2_do_clear_inode() is reached via iget_failed(), the VFS inode has
> already been unhashed, so another thread calling jffs2_iget() for the sam=
e
> inode number is not serialized by the VFS inode cache:
>=20
> CPU0                              CPU1
> jffs2_do_clear_inode()
>   jffs2_set_inocache_state(...,
>     INO_STATE_CHECKEDABSENT)
>   jffs2_xattr_free_inode()
>     down_write(&c->xattr_sem)
>       [blocks]
>                                   jffs2_iget()
>                                     jffs2_do_read_inode()
>                                       f->inocache =3D jffs2_get_ino_cache=
()
>                                       /* sees INO_STATE_CHECKEDABSENT */
>                                       f->inocache->state =3D INO_STATE_RE=
ADING
>                                     /* fails as nodes =3D=3D inocache */
>                                     iget_failed()
>                                       ...
>                                         jffs2_do_clear_inode()
>                                           jffs2_xattr_free_inode()
>                                           jffs2_del_ino_cache()
>                                             jffs2_free_inode_cache()
>   jffs2_del_ino_cache()
>     jffs2_free_inode_cache()  <-- use-after-free / double free
>=20
> Both threads end up running jffs2_xattr_free_inode() and
> jffs2_del_ino_cache() on the same inocache entry.

I fear sashiko is right.

How about something like that?
diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc91..551677927025 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -1410,6 +1410,20 @@ int jffs2_do_crccheck_inode(struct jffs2_sb_info *c,=
 struct jffs2_inode_cache *i
 	return ret;
 }
=20
+/*
+ * xrefs point to their inode cache and GC reaches them via the raw node
+ * refs, so an inode cache with xrefs has to stay until
+ * jffs2_free_ino_caches() tears down both.
+ */
+static bool jffs2_ic_has_xrefs(struct jffs2_inode_cache *ic)
+{
+#ifdef CONFIG_JFFS2_FS_XATTR
+	return ic->xref;
+#else
+	return false;
+#endif
+}
+
 void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info=
 *f)
 {
 	struct jffs2_full_dirent *fd, *fds;
@@ -1439,7 +1453,8 @@ void jffs2_do_clear_inode(struct jffs2_sb_info *c, st=
ruct jffs2_inode_info *f)
=20
 	if (f->inocache && f->inocache->state !=3D INO_STATE_CHECKING) {
 		jffs2_set_inocache_state(c, f->inocache, INO_STATE_CHECKEDABSENT);
-		if (f->inocache->nodes =3D=3D (void *)f->inocache)
+		if (f->inocache->nodes =3D=3D (void *)f->inocache &&
+		    !jffs2_ic_has_xrefs(f->inocache))
 			jffs2_del_ino_cache(c, f->inocache);
 	}
