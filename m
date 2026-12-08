Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709751;
	b=dYby5SQlrTvU8OVVm1q4kTIwn9lxb5DDzsZyLjFT+muIyspiBABnx9sNr2+kTtiHg8AS
	 idBsEo2gTUeYIEeQO3CWN/MmZg4Tn217k9kmIRdRnBzgEpZ0U95Syl6MQKu3YujOr1o7H
	 QlxNmw869uP8z1FWBbw7q4axSabzSqvxOmF6CuY20HLCUE/kVUnvyM3OGTiE8GTRQOv9Z
	 MQ+ziVR2zGLdzB2nn2ATfSJzm1kJ//4UIKFI91OAZrfqY8Zg7dTpKL+48cPFB40q1nw6x
	 gJ6Q9r8dwHbJLsiGrc5Xl8F/znqCBPhwPK1WCDn329bQkkfMkyZm4+1zBlu5sw3K9xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
	b=V1n01wqBATqWy2LTyhHRHUdC3O6/2zC8X3e/F6KvgxeSWAsuk73zt4eN55O+wcspuL2U
	 7BveRyIOUIj0qgj+CB4eJMzdVrRks2BxUk6jh7gubgTsx31nhVp1BzQMWPuS/7jMnFOb+
	 YE18z1+M1WirR6BvOYPpdbFgpHR21WhKxcwPhXyLnOCfxfFmwU8Zg4tQAF7puiHcmYjmY
	 pdCGDci5UKKkcSQl5hlJOE9r0BlxpWufqLnKtNjXuGF/XUAuEUT6ZP5g3mnd6+TSAyl1u
	 XXXd2mZWSTKZVhJAVd/NXkOD5HM2QOoQmE4GdgU6KzF0s0SGnomMbqWM4L2NvMHV5+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE9F606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 06:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b01deb6c53so5160821fa.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 22:02:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796709744; cv=none;
        d=google.com; s=arc-20260327;
        b=BKuzJzo64qSUaQ6A9q7WLtXjo6uyEhl5dJ0mzdKp9Yisaw3A/zsbtjLEUuNetCq1ns
         rHNIyXV9gBezQOiT/FdOuNv8yWMJ9GxYBMmAsBSAcrsOUhCHR7SlmifTGZdq+mfHuDzE
         VQtSWyurFIT1CRbdn4ecJmfO3s3tC5zEFHzRwFjI2YblkB7BZol9rBg/2wSknNotykTa
         97KOMKCHaxBH7w0MZeVLHxv38C6MCk50WrZ+o2wnLRzB1IhvfufNxbd0DFDNzbkxa9JJ
         JjF3JGxfykJmT+x2Z/482vWfsgKkpH0uc5t4CjqqTHt4w6hUqdbtQcDZVb0vPXwR3HKH
         JvQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
        fh=/pNdPGSL7ubAyatZ82+wlnjupiDTvrpwsizegktnd3M=;
        b=n0mUwsDuo41RbGGGRRbJa924RCCUPDlri8gLMvube9ef9B5YC88teG1v9M1vzOfjow
         yAGgZSBu5+/70CGGU6Oy0WOJMgyZd0LHY+TOY9qnn7Km+pyBlLXCuE/7esX05Uyuv5zE
         yPn43vMml/sIFcogQ9JpM4blRGgtav4iIyAr9KE15RAcppqTqn2WFeLo8JwQcU3EDRe/
         7k6KHfVrDwhsTrjGz7APtYetmWdFiuyg3T4h4PDTeQQHGGrhcj3rNqrpl4evDTZfMFlB
         wdYEU3lqQjfgozCyUCjlKmAIQT5ZICqtO1XiteAOluJy8SdZWg0WqZI9GH4X8QKdrZxW
         aNGQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709744; x=1797314544; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
        b=G6EDjnm72/X90K/mlAg6omjsJRSjunk2h75TIgUhW6YGMJg/iIKCjk5wuB6mdacJup
         nEihTAw7Xza60Q3Ub8kmjqv7rszraledxLickp40GeR7tbqUD0CYnt3/kl3gqqpRyqiI
         SlyWFB+lv3Rp+zCv1+/TSosyTKm6V5dhRlcDEsfGnKNL6HPqZY/2hT8exk1B6okts/ZG
         K/FINLF+AKNjsXxuhc/NaM5hrSmwXVMeM9uRcrhQ5zYRYUASL+8O7DOUOkY6uWb1Xj1F
         97P3mxJYpPGyFQzF5L6T6FKSas7y1tR3O/bxbb2oelM/07FRgsv5ayNnOdLh5UGAuXqs
         7lqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709744; x=1797314544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
        b=QORC2BGjU3QHfHrXh4fYQ3xbRnNU1aQbm9Rp8Q5q5KIPD++DXaXHEr3c+a97kAjlLR
         q/9abwGoD45XwBpW9fjr0eoBvw129N7vkkHun7RHwFmPTSIoJdzOuq3a40resFSIj2Wk
         qVfC9redd6LKt84pywRHsYRehjoW4cMKNaCfo/hBJNVo7W/20pAIyCbGM7acaC0GvmD6
         VZ/lR/shWXLUfv6Bp8KeKeTmHLPzrBwiAr8HKOiNKsa+So5EZDSVhT95+pq3PINjQJq1
         dnng5b/WQnIPnaUEF8taC+yDWy3rb25u1aptWRvMRhe1r807nKuurDGvUoS4QkBCv8RH
         M0cg==
X-Gm-Message-State: AB4q+uGQrx6+KSk3m3h0YdjI88iNP3RrujpKjf9Alq1kZflZZbSKDePE
	neUEuTetm3V3SBTnZE5OiKMq2JbOU6uFpl9dQljaBL0h5p3zKO/UEphqHvoFIdt41phgMSnPfzP
	t0sBc+ruS9l+f3NPbmtLs19LjpSp4QIWFQz47
X-Gm-Gg: AZFdTZdSnW236PWw5XEqIhOU7TDU3/m6Ezfr5+3JWKagYv6bmBJtOEcynD1n9csOFcS
	i0MrX5jBAXFwIML8EkM6ef+mGfGVMkiqzr18WtjEZY1wDmMS/EAsUshnr/TNobOjFbSM/Z8dnCc
	Uh6m7qDWK8FBfTAKvlqvHpB0fje0WSnRHtPHcwhCHXL7ZZgI0aSu+pOyVFb9ZMpqpV+X7Me2ujS
	VrgRzyr6FEVASJTYJrvnwt++7eG4smCg8KfIgH4zw6r2Xbdod5xuuuVgLZwdpevVZvLY5EUJze6
	udsLZXMEW0NLBzKkJsl5sTf5FxIytp01BqkLDVbCV0lwggwL4TNq9JW7RA8Sjsshp0Aemj3tvmX
	4ZHXCgDKMDcKTJIi4OWmoXkGlnsAGz74dV8c8
X-Received: by 2002:a05:6512:1587:b0:5c3:9c32:696a with SMTP id
 2adb3069b0e04-5c3a9000fe7mr307945e87.32.1796709743740; Mon, 07 Dec 2026
 22:02:23 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244914@kernel.org>
In-Reply-To: <sashiko-outbox-244914@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:02:11 -0800
X-Gm-Features: Aa3M54rSQINrK_PQeDS1c7CgphRHnr-mT-XS5AfeIpY0j0sP2z25d_-gLvDE4gU
Message-ID: <CACpmpofMgYc6_ziwUM_iccVPYyK+Ubf98Kd3qVXX=By=FqBY1A@mail.gmail.com>
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: zswap: unconditional memcg walk in zswap_store() on
>   compressible folios
> --
>
> commit b0a698a16636e6d780852601de469cf0d0c4e0bf
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Obtain folio's wb_enabled status once in zswap_store().
>
> This commit queries mem_cgroup_zswap_writeback_enabled() once in
> zswap_store() and passes the result down through zswap_store_page() to
> zswap_compress().
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index cdca497ef8dbb..c0c00696599b1 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, lo=
ng index,
> >        * to the active LRU list in the case.
> >        */
> >       if (comp_ret) {
> > -             rcu_read_lock();
> > -             if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio=
))) {
> > -                     rcu_read_unlock();
> > +             if (!wb_enabled)
> >                       goto unlock;
> > -             }
> > -             rcu_read_unlock();
> >               comp_ret =3D 0;
> >               dlen =3D PAGE_SIZE;
> >               dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
>
> [ ... ]
>
> > @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
> >               mem_cgroup_put(memcg);
> >       }
> >
> > +     rcu_read_lock();
> > +     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     rcu_read_unlock();
> > +
> >       for (index =3D 0; index < nr_pages; ++index) {
> > -             if (!zswap_store_page(folio, index, objcg, pool))
> > +             if (!zswap_store_page(folio, index, objcg, pool, wb_enabl=
ed))
> >                       goto put_pool;
> >       }
>
> [Severity: Medium]
> Does hoisting mem_cgroup_zswap_writeback_enabled() into zswap_store()
> add an unconditional cgroup hierarchy walk on the hot swap-out path for
> compressible folios?
>
> In zswap_compress(), wb_enabled is only checked inside the if (comp_ret)
> fallback when a page fails to compress below PAGE_SIZE.  On the common
> fast path where all pages in the folio compress normally (comp_ret =3D=3D=
 0),
> mem_cgroup_zswap_writeback_enabled() was previously not called at all,
> whereas zswap_store() now walks parent_mem_cgroup(memcg) up to the root
> memcg on every folio store even when wb_enabled is never used.

Thanks for this suggestion; I have incorporated it in v6.


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.80=
90-1-kanchanapsridhar2026@gmail.com?part=3D6
