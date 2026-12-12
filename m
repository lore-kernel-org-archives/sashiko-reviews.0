Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797078294;
	b=acsg7LCpabzaPPgoDkv2vYFFhSr715Isvb4QX1sNVtWvyiluOcsWRKI9DB3tQE51MGQy
	 EGRSMkh1KeOVAdeLFuCcDynKMEsQGFEXh+Be1l/Bb73Qdf6Mnwz1kQaeJ4+ww7SFg/IDg
	 4Jwpzphii48jBbezuklIbVhApfrfuskodFZIdudJdnXAkKOJOlGJrL4/SfzpaMvOcDQCk
	 IPyiZW/OTzdi8Jebc39vZNOaQjAtwa/N7dPSllp81X8/55lQlYrqxSWlkEuQznS50ttF5
	 EfBESkQI1q8l8OKKv6G4zYVOo1qhWjxRDUKdlFE51s9sT8S+YPnbfN6FQw6rPbB7bQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
	b=pRj8tIJSb6dhmiS93ZOJB+GfZZW/MhlyV4OdpcXlaKgNScLkEUBP16C/m94pt7qmtUFs
	 qRj0NiEL1RQML9Npp1Ny6Xnw9I0dSmb34BFxztYIxQejVrqGwVa0P6/dk2z+C2tpKPd2k
	 fRR0pAfEp4HYi6ZeNsXBzL29MP8Cb60l3/0NUQOi7g/nYNxLMiE/c1Buae0vH/UQuOG1J
	 yUvrL4ITB6lplgzXb4XcXvgCMetfW1oL3aqTEod+sgtna5Md5i0OZYaFjJ7sWObOWBvJt
	 kXbhtnR2B4Gn0s/KlUn+cltyPSwm3iwrdw42XXmCIc7WIEOBqlQXQBthwUQzZd1/q9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRvwSm+O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78970606A31D
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 12:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78970606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRvwSm+O
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94ac21de8efso190216485a.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 04:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797078293; cv=none;
        d=google.com; s=arc-20260327;
        b=Qovgp19Yne2MQGQBVuCdlwnhaYtiy9bXbTWh6YchiAxT/P1PaTCKADswwnGyM/G2OG
         UjC8f3XyRvUa6lsbvysOSpEnEZ9snxW1N6SjWn82lbMCCSVjzoKP8GHp4pzX3NovN0rK
         tDWD8vCv/jn2YC5pHZSNzZA4+ZuRVd2KsyhMm1+tHZx7g0MGKmTniW1gYYMLUxMac7MK
         FcVoVkfhf3HbnmcoGkYU6cJDdlKTkrqmLgAWKGKLHsFVpyyhDVZuKnnHcHSfDCsz5hjq
         1zLfKGiB+LGCwHEF0YdFN7h4Xjwqy3lnnYRTLoT2LoQGt4viHj6igx3Feip/hg/Q/T/J
         qBTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
        fh=Ie4Y0NmEhs5xtFRkSjDz8b+3SFLWlIPUUgca5oyWkEA=;
        b=NbSzY5y8J2To+SJ2kZtcqaw8aIhgOZCrI3S7/DO6IAdcExg3uOo6QeIYxufkjhplSd
         4usG1Bqkrfd53ye5qQ1WUeZQEetSbntX8N5M6Qy6Kra3sudRCwHkK3ddhjKJEifYf3hw
         cVqQyOiR0zNkqrHr1wJZJ7GT9WGtQ6vE1bhakDkAUH2FyvhXPtNtj6zw56wC41Id8+6F
         B8Ug7Pv0IYYMKIxql8zCUlkQGU4Miuo8oMdZ7F4GOwsxC2JdqSCUfYS8PqCl3tGOjMtD
         V2wCZq3rNR/DQFwlHQGkk4b4Qv22RDuGFSYXhMFnNQWZcpSFQBjuXpxKNjA5kDoT2pPL
         0BaA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078293; x=1797683093; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
        b=BRvwSm+Otl9wj3OHWkiTwLDSai+JTRFQk5wMLLeSw8Em3Ok6MGpUwwwE2u9B9FkWCO
         ocK1Cb6S8+wtSGFC8dn5tUPfM+YugYKsnHCOCtnBZ/UCm6uD6jbojB9XTWpFfJnkbOYH
         TUhblzLg6fXThXQ5mShLWCsdEfIjFCagorhhKYJK6g5b8oDJdVGj/OQ22q2el4oDzlp9
         lVigq340S9oK1+T5i9WagyqUrNW4KqQTs1zBCxO36NGcPwk8gNL4C7o3nHTTetw6OVcP
         U0xvX2fAAeVfEXjQ5xWmGKWu56Ye/9ImRylsfJmOl2XaspxgpTPtRegLrCYzVOzGkzhE
         bPDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078293; x=1797683093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e6V02RGIoG0ldnLhGiOtrQZLrmrAOvA7YC/7nRwiyPQ=;
        b=LdbtMINGneIs5Ecz80PAxwVWZ72xbpfqNF/rmGMvRwbbxVyZsW3KDbevQOje28RDFx
         g3DjJHM27gBT5fuJo2N9pmUscGfoUtszwQbyp2ZvP4EZZ2ul40OoKJF9uBhzn47WoXTb
         huCt7KhA4djx0vbvH7YvKIfnRQc6nCRsWUz2HQ0YaM4uizYOfs+j2NH1qDl0Csai4QVD
         IUddaefZlB4d57mcn3mo9Pj/IR5tPjRCNJoKsRS1XyUgiDghZQi1Ulwh80iHddKvoCH6
         LWinvvCaTrnqMixybIX8demYRQtUsHJKXkkJW8P7DYuGS+towu7hOk2FJpYM5VP7jtS5
         9/jg==
X-Gm-Message-State: APuU4Z/1oQ/82vko4RuhFZsfhmVqnYk9ubMqGYEJ0q0tBC4YMLnL3SMk
	RbBX5uklrNSqXVcdlwgSkKfujCi7c2ajm5A7FutMdG8e+z7odwwJ8Ujeh88LIgf2765HfOiyvjl
	Fixk6SE5WkzX/H/9AkKSukJgxw1mEp6+hLR7r4vJSvw==
X-Gm-Gg: AZFdTZffMWv6N5SHZVzq24z2j23YNmmUDN45rgadBCrPaqivGO/+6UWI7H9gzSPdzPJ
	s9iQ6UaMs854PRpy+lFldsZxopuCxZ6boFeOIUqVj+74aJw9II+SbkxsWAVv2vk6jjnXR+ZIRwF
	kpMYoCoa5JpiXpLC06FWA/kGYKjPUke8ptUNQKpCpHxaTFQ5SitE5jSSjYh/O3pZ5jOifwJGJbH
	v5HiyLJAvOrZXO1HOINywONrHWciqYUCjpEicc2J6z9xtk+JFc2hwiw+0MbhDnf1UW+WVTSBuFF
	bW1WgyC8wfarPtn0SKQXAeLbNS/LH6kBj5y88ZOcFfXVjWIcuMhI3Z+eZrUpcWS6izWJ8QeuT2h
	NR0JuywGUJcWYas5eOSrzkEtYq6+CFnD1gNvxOsuSKWJTiSp48yt0ldtODA==
X-Received: by 2002:a05:620a:2995:b0:94a:cd45:78ee with SMTP id
 af79cd13be357-94af8793786mr319944085a.21.1797078292650; Sat, 12 Dec 2026
 04:24:52 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212103153.13627-1-physicalmtea@gmail.com> <sashiko-outbox-265441@kernel.org>
In-Reply-To: <sashiko-outbox-265441@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Sat, 12 Dec 2026 20:24:16 +0800
X-Gm-Features: Aa3M54pylKja8qu1VNeLAKWFKm7Km2Blnfstct-gdfceHU1Ni_mE9gJ0Ee4zYyM
Message-ID: <CAJwVaM+vW=sTLY3+9K9RF=Vuw_jiruZ8z7trhsBAjDGb2Ctp+A@mail.gmail.com>
Subject: Re: [PATCH] scsi: target: sbc: reject protected WRITE SAME before DIF processing
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] scsi: target: sbc: sbc_setup_write_same() leaves
>   cmd->data_length mutated
> --
>
> commit 159903d83ad8a54ad365e5e1888bc73601dace7f
> Author: Jia Jia <physicalmtea@gmail.com>
>
> scsi: target: sbc: reject protected WRITE SAME before DIF processing
>
> This commit rejects WRITE SAME commands with a non-zero cmd->prot_op in
> sbc_setup_write_same() before DIF processing or backend execution.
>
> > diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_c=
ore_sbc.c
> > index d50be66d32b95..e8b4c17a7994f 100644
> > --- a/drivers/target/target_core_sbc.c
> > +++ b/drivers/target/target_core_sbc.c
> > @@ -342,6 +342,11 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned =
char flags,
> >       if (ret)
> >               return ret;
> >
> > +     if (cmd->prot_op) {
> > +             pr_err_ratelimited("WRITE_SAME: Protection information no=
t supported\n");
> > +             return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
> > +     }
>
> [Severity: Medium]
> Does this error path leave cmd->data_length mutated by sbc_check_prot()?
>
> When WRPROTECT is set, sbc_check_prot() overwrites cmd->data_length with
> sectors * block_size before this check runs.  On TCP iSCSI with Immediate
> Data, iscsit_process_scsi_cmd() now sees cmd->sense_reason set and tells
> iscsit_get_immediate_data() to drain up to cmd->se_cmd.data_length bytes.
>
> For a single-block WRITE SAME carrying 520 bytes (512 data plus 8 PI),
> cmd->data_length shrinks to 512, leaving 8 unread bytes in the TCP stream
> and desynchronizing PDU framing.
>
> In addition, iscsit_handle_scsi_cmd() still calls iscsit_allocate_iovecs(=
)
> after the CDB parse failure, so an inflated cmd->data_length from a large
> sector count drives an oversized contiguous kmalloc.
>
> Restoring cmd->data_length and clearing the mutated protection fields
> before returning, or checking protection support without mutating cmd,
> would avoid both regressions.
>

Thanks for pointing this out; I'll fix it as suggested and send a v2

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212103153.13=
627-1-physicalmtea@gmail.com?part=3D1
