Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796799389;
	b=EQ1AHHO3UYCgo6QMjGuWJQ3rxNZOp1yXcPGO4fh/wSUF3ucjOQkwOakPW1s1ZTce3S1y
	 QlRpSZDCXc5FQva51uRUR0zlpqruOoDDCwRnM7gE23p5cZveWPxEmexMAlgGqxiWw82uP
	 Bkp/504jq58b71mtQOK+G4Befqb7GPqUXFRsYggjXv1DUn02zhJqLhu9eYGL3fQbxZExJ
	 KQPOZOoSlmxFi0VZwuFPke2PZkaPldFmPSgsWp2oAEBN6zE6bL3aYPfDFhqMJzxO8UTVp
	 K5JnyPakJiYv5j8P1Y37NLsuEykvrdrHrGO1irVqsdFpxZCpAIPiAQWaHPSFycpRSvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IyeFRzg53inALHfBmS3zOSagg+hWunS5EHqr69T31/c=;
	b=4Tkk5TK0UZa+Put4/7/IEaPjDvmWJPkHm2HfPSO/HTbB92tGBCwyP5OEr1rZggAdzJZP
	 QHBKZ8Nt5ET+rRWy5mv/o37SUlBQQmkySDpC9k2J+U8N9PToFysZUITLUrTHTwpmOlW65
	 NmsjFCDifWqGHuoZLs9CYPLNHMsZJPSu4Ut4ZRgTz+jIPdLvC0tEIzwsfhH18OEQ1f4ns
	 Ien5dpPp58T9XQ/3pQhgfugLwZcsCEyR2x7FM9MiLp8VY1kxxlfxrRtcXZUli4+MpcQ6N
	 OCuEZBZLpdPeSGb0efV0RAPDi2lqQQIbsnTIUyzXwr7Zp7uEajdhqQZSZwAJIfnhQuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXpGqyDE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287F7606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 06:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXpGqyDE
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so4304771fa.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 22:56:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796799386; cv=none;
        d=google.com; s=arc-20260327;
        b=PFT5kzykatP6c71e/A4NFudtKTN/nrtM2L+W9QqvvTMPG/FGWGtaXzhyYp8WK4m7B3
         anoJkOS9XFHuU1qYnb+qnOTL6Yh9Ng3gR3NrDc6LW4DuVDjxwITsdHZ4BXbSwRe7b9qb
         LyXQBd6PwEElmRH1wbQoGcu9lavrUcYnRvRXmg8YpwBT/Z6oW5UL5upVzhdyLWH33i2P
         QgywJZyfDmGj8z4Qh9S4zL8h/FNqamX/KGCO//8i9pUuCicS3VhL9ADkSU/DbmbeJhK9
         dzHZXPJRpOr6KnFVG2n1vV/cpOV0h0m/XBKa7hNQo7pkztV7Iqs9XdwCNmfua/6AaFPm
         MGXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IyeFRzg53inALHfBmS3zOSagg+hWunS5EHqr69T31/c=;
        fh=2uwjezdKYD4IG9SpDBRoZEISQzmsPlB6HNGNppYMrnY=;
        b=cfCrKRyg451XvEs6xKb1tEfapwXcP6ZX6VDhVRtyxkpsyPEm6SMoyHjjoyktN/H/bt
         71b4Wp2LPQE1MH2xQ6KjW1/XD9Kwmy6YgC4v8aZ93+F9OpMRcb/v5UkJQ1ftDxtMXpUi
         NCwe3eQ80AhzRCVf28I14r6A2nbHBQDyDaxdJ8uu4L0++puT34g9sDuwUyTuHg7C47v+
         E/PJOjXwmjs7lWB/kJTDTtkEoad8X6k7wJXTTrCvKd5dAD49cbuGw/qN6TBub3z9/b97
         xpK0d9hrEyJPTpAxl1lym2nsH2obFNeuXg1Y/KSQf2gZI5aOCHWH1PUyaKm7xnPhovpN
         KE1g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799386; x=1797404186; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IyeFRzg53inALHfBmS3zOSagg+hWunS5EHqr69T31/c=;
        b=NXpGqyDEFpBLKSTVXjj2iaHtMFcB4i1UNEdBgM+KQEDWCu8qCEwvubVxFalZ/updxy
         RcfjMsP4fsqEabeEHDKyvY5qvsgubX1K5eMwMzuASs6pbKjrv80dydNZULxjFYPFnoPI
         fxpt7e3UYwxMWKX6zKtaM51i5SjLA0kGlCpeNBgkU/4bJXkT5EwqPrX5xDvU3LpKPnMM
         LdIkSm+J5icEyNddiw/PBDx5/0lSWUYXRjafXfGvW+hj/71Jgcd1al/u2ugABzruJbBm
         7sxvtLg3vBNgjHt2HsoIkpvS5Vc1BNK+hdJiom53lgtoG48907FCGEICdZnASDqnP/9X
         2LiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799386; x=1797404186;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IyeFRzg53inALHfBmS3zOSagg+hWunS5EHqr69T31/c=;
        b=TS1ogPxtszQ/XJMjudiQSjQTNC3je8iep0r67CN6nBPPMDoP1i2paU+fKmNpm8Um+8
         8JT2t9v9gXQOUtcjOz1ZssmnXkLwYdegyI97b04pSZZ98e5JFKIN1VDWEpARAPlVcCCQ
         se/1rmIA3XUKzrHO2WPG62Cb3tlOP4UwyEW7QanXay0Kh5vSxK+t8UtHokgQ7yJ8V9CM
         bhemeqp1tgyJlGx+ssnla25IrNJdR0YvbDwaVBRJtAISgMtbJjxvkJVGSDcTFROcoVF3
         mDHCNE6yUuN2A8WyxJOqLl/2/TPp8EJpuBGA5UrMh9zMDVf7senB8v+56OMmqfYE5Brh
         LCPA==
X-Gm-Message-State: AB4q+uHq9cKuY1DE/67uWGJnvJsswqowVLZSOzX0lP+yYteF/Q1MKX1h
	vDDz7RODE/cTdNYUnNwsuTxmX/W/VtC1X90NmUjAt9Gv2iAv3apRcRvA3l5fpATPQ8obJ/kirPO
	sBKehZjCyEU4v+KFV9LBwbHrlo2sPm9qm1GsLvthNag==
X-Gm-Gg: AZFdTZd0yxPYt0553npjhibt0F9gJSdYH5rdT/Q1CKDOaEl6RkMbeeILlkGAw4KINfj
	S2NLoVYRExADNNWCrdqya+euuNuqq5Oiya3L538LWVvZxne+HliQm41O6kUaF3Doj9LrQ8Wv6mx
	F9pgOlh2M5EX/5EUeoW0drb8EjYake7ug5ZrMhes24Z0KkT/3Fkl5coktmEm/wn60RZ+8K/l4q1
	LuG95BIjQ3lT1ncYPwXGI9tnRV7GmVMc3Pw1wOfWo8MCMQGJSQ+wkGqtAeDvNJvXjFWZSPHEBgu
	wDOX6SeLBjaThBgYSsc1vfQ1uXLRX7hrCy0ViKB2BKhSUhIGW96GIsk5OFc0OJ50pzlwVJZqKhU
	kiQNKJL0rEhs19sa7ts5y77wSBj+yx6nMLFAP5eSVA/UXGQeWog==
X-Received: by 2002:a05:651c:a323:b0:3ac:f258:6199 with SMTP id
 38308e7fff4ca-3b0447e247fmr4073061fa.22.1796799386054; Tue, 08 Dec 2026
 22:56:26 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207141250.120253-1-diangangli@gmail.com> <20261207141250.120253-3-diangangli@gmail.com>
 <sashiko-outbox-254278@kernel.org>
In-Reply-To: <sashiko-outbox-254278@kernel.org>
From: Li Diangang <diangangli@gmail.com>
Date: Wed, 9 Dec 2026 14:56:14 +0800
X-Gm-Features: Aa3M54q0P-_B7ZEAiycvZ7Yb46GeC8oL3Tnm4-QCeIkVgVN6DxJ6N9H_YgTYh-w
Message-ID: <CADPgJOt-CrCzoNa0O1Lfe4GVhTevK=ocuAjg=wDL=C2xFsojEg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, 
	Diangang Li <lidiangang@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 7 Dec 2026 at 22:46, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ext4: ext4_nonda_switch() widens writeback from superblock to
>   shared bdi
> --
>
> commit e5c32757866a933623c58ccc872c20024897572d
> Author: Diangang Li <lidiangang@bytedance.com>
>
> ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
>
> This commit replaces try_to_writeback_inodes_sb() with
> wakeup_flusher_threads_bdi() in ext4_nonda_switch() so low-space
> writeback is kicked asynchronously without blocking or taking s_umount.
>
> > diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> > index 07a62d8569d31..76822cb159b9a 100644
> > --- a/fs/ext4/inode.c
> > +++ b/fs/ext4/inode.c
> > @@ -3323,7 +3323,7 @@ int ext4_nonda_switch(struct super_block *sb)
> >        * Start pushing delalloc when 1/2 of free blocks are dirty.
> >        */
> >       if (dirty_clusters && (free_clusters < 2 * dirty_clusters))
> > -             try_to_writeback_inodes_sb(sb, WB_REASON_FS_FREE_SPACE);
> > +             wakeup_flusher_threads_bdi(sb->s_bdi, WB_REASON_FS_FREE_S=
PACE);
>
> [Severity: Medium]
> Does switching to wakeup_flusher_threads_bdi() widen writeback from this
> superblock to every partition sharing the same physical disk?
>
> All partitions on a disk share one backing_dev_info via setup_bdev_super(=
),
> and wakeup_flusher_threads_bdi() sets WB_start_all on every dirty wb on
> sb->s_bdi.  wb_check_start_all() then runs writeback with work.sb =3D=3D =
NULL,
> so writeback_sb_inodes() no longer skips inodes from other superblocks.
>
> On a multi-partition disk, buffered writes on a nearly full ext4 partitio=
n
> force immediate writeback on healthy sibling partitions across all cgroup
> wbs, defeating delayed allocation and write coalescing while delaying
> delalloc reclamation on the low-space partition.
>

Yes, on a partitioned disk this will also kick WB_SYNC_NONE writeback on
sibling partitions sharing sb->s_bdi.

Since commit 3c4d716538f3 ("writeback: queue work on stack in
writeback_inodes_sb"), fs-writeback assumes any work with work.sb !=3D
NULL has s_umount held by a synchronous waiter. Doing async per-sb
untagged writeback would need per-sb in-flight deduplication, passive sb
pinning, and super_trylock_shared() handling in wb_writeback() just for
ext4_nonda_switch(). Given this only triggers when free_clusters < 2 *
dirty_clusters, flushing dirty pages on the same disk early doesn't seem
worth complicating fs-writeback superblock lifetime rules.

> Because wb_check_start_all() also leaves for_background and for_kupdate
> unset, wb_writeback() does not yield to queued wb->work_list items such
> as sync_inodes_sb(), and continued writes keep re-arming WB_start_all.
>

try_to_writeback_inodes_sb() -> __writeback_inodes_sb_nr() also leaves
for_background and for_kupdate unset, and additionally sets
tagged_writepages =3D 1 (write_chunk =3D LONG_MAX).

Re-arming WB_start_all cannot starve wb->work_list either: WB_start_all
is only cleared after wb_writeback() returns, and wb_workfn() ->
wb_do_writeback() always drains wb->work_list before checking
wb_check_start_all() again.

So I'd prefer to keep this simple.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207141250.12=
0253-1-diangangli@gmail.com?part=3D2
