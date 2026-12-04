Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392448;
	b=A3Y+WjceZDkmPCCPXvgKMa9UFGD6Px+/XQGv10RUUWwqkIlUUbfo0dXNw97enPnH1MQ8
	 jTqzB8+/JLz6ZWWqbKmIr9rqerJ8vSHJFBQjKgaRLww3r3zbMh+p6wSU0ARonPv7hjT2U
	 I4yWb/Fz9TOyhieTEliAgerLUDhU/Ubdy5jkGItjhgzkUp5bT+aTUlnkAQRroBbF0W5Fi
	 hCu0SryNZkDSIn/5xxf2ldMtUO8u3I7+FL3BA8kywkn+StNY/JPpBWiGMCazBIsYSAr2J
	 cCPCOsLEEiZiumROaS+Km5gW8lg+aXjCSrOYoRvZKH97695YLUBwLmV5CgjVY38GV2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eyTMs+GLDJfiKQlwF+gnPFUuiN0MAn4hQY1+8RnrzQM=;
	b=KhdNc7egfT5gngIq0tsqTwePMEog8CgHEbu0vh9PZlIPtB9SpYIPUefKdWx44VcPRh7p
	 /PgmSL63M116KDJUgi3rm8D3fsgmkPqm//yEVfbslSEB5GLmUlPfTb185bPjxhh982Xb0
	 uwpnScTHEOerCpZa8GgDOs4r626bTHnvoHZ25wbk9m2ndZuirw638RiUmR/EqfdPt7zY8
	 CXbx8/+7sPPMrokCUNHjdn0q46HO9siMatsOJcTJ6NcTyJxGn1wexT2LUEYNBsdrXDLSS
	 a60WEMp2DlfVNfl29vXgsp57riMKwT6hS6OIKypTOb9+Nw8N4b7V4vkVoEwzPbBe47A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkvJrPXw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6354606A330
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 13:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6354606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkvJrPXw
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d543b6b6so5820117b3.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 05:54:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796392447; cv=none;
        d=google.com; s=arc-20260327;
        b=FTLA3jEZrrP4oY6d7p2RZ5HdHCkUM2oMcKduhOt0gV8hUkR4ZvdKADRo+yoo873XB5
         FoSgY05knvDtAAlZk+Pjn7JtFvcgceS1/4Ol4SV/A+SA6wkI+59lzUgqLsfXD4YYjYKb
         lmw9CuYcO8KHGoVKmghyne1QIUs3hBXZ6oqCED6VRNO7sKtUcRFwNee6gdnxrGOf8X4j
         arb6z77AQ3cApYqz2AJC36w/T8PCtqMtwFkFoCttoOGltY+qO1/ugCmmi39HPyMveFjp
         yf3Q2NLe3P+HZyBaMEqdR96M8t3mWJXM6KA0Cd8bJSkNlQSWMs68Jwa7JGMYCX9XmYVz
         0ObA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eyTMs+GLDJfiKQlwF+gnPFUuiN0MAn4hQY1+8RnrzQM=;
        fh=DC8Ac8TyddUuQgnVGHxW22ggjoEmavkZHUgRJMarBe0=;
        b=Ykt8P2a0xH7XQHfR2llmg6+UQr8aNvIFlTJ2iSdj242dp+ikMzLlCyrt9bZC0gZlaw
         8Z5DpdSp8NTAzIlZuXb5URyy8bTk56uQ8DwPi3YEjsXiWb9dTIvfKAYF/3zwICW34TYP
         wDlON7aY3Q99Z/jXvYfxxHrWW1tyG+hwHls8FuctfR/Lgw5tJEpfWk7zO4DfL6MxtSSR
         XGqO5QMNNQRHjlgZ2NeQmh3yKemen2bWjl6F+u1cs1U6Vlcmk1p1S12DB7TiooBTbFZa
         YipFR968mKkpuV3WaPiiudWnbUpDg3f7Wy5yFJp9c2Po9KeExVPwW5bVc7MQ5jsSvl3s
         kqkw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392447; x=1796997247; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eyTMs+GLDJfiKQlwF+gnPFUuiN0MAn4hQY1+8RnrzQM=;
        b=hkvJrPXwtBrt0iL+WtUz+TgXC4W0vBFeKTWMFOdHhpAC4G4SLcS9kC+GSLaf7Nd0hG
         BDwhZQOwilBgjcmlXbrWOEePRDs2Sfy6eIU7jhf7DeR+B7VM9eQd4hEWF1i0LvebeDAU
         B4XEKFbIvMjlQW/yN794noSXH/eJCThV4TAdGK4YAfwGVJKVnRXuFecvGfc2P2Uf5UmB
         E/1CHKgWuiMk4w5vzONjrNjc/AlNEDY2fwmzveUJZLWDArQIt4whou2tmtEZjxhfUO9J
         IOKf3y0Xfo5J7KvpQ+UaOWmO4IBzsIeu4DMwuhf/RDWgwkaBp5YwfFLhr4R3QnplUW6O
         5/qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392447; x=1796997247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyTMs+GLDJfiKQlwF+gnPFUuiN0MAn4hQY1+8RnrzQM=;
        b=zJaQjvSWpOvJmAkXizCzSeGhrUdZcHtx3a4fft1QU7hRFI61NBLtjyHKxNQP+T3uhu
         yH0mnz59niNleKVp1/8zKGDA8YGNpPv5P5bhuWC2aHwtkLIlTdzRF0LhlOsLaCxxyHfs
         BruE1dAU3NRpfU/eD/aPygJ/iVAby/ad0/2LjrT+P6245nNKk+tLyCiIQAHG5FaTkUXy
         yo8TGr5gnyhXulXYoF3Dvb1Epl1w0qE1GwDWxqoV9PV29XDwSJYQmEn+TWU6DFWR6nmm
         mfOfPUSc5y+9VZfFa16etLTRYse6QvQZ2MvASEljA3Z9oWr2XcBxSSiDfBRRexdXQyI9
         E8ig==
X-Forwarded-Encrypted: i=1; AL+hErGMnaYaxfPgeyfY+N074NMyo4rTcGCVqlq4boRoGaK5I7IQ9pqh5qXjQwCcwZbHEgSUp4v6Tk4Xq6zv24QKIgw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFPTIzT3MRWV4QOVZObsPPnXWzUn0W9z+fBZUe9wqpyUPHK90fQ
	QCBW+sad0LYhr6y0C9jTuWKrlbgCHr9vQ8moGMBW+aD890ZIkYhbyv0Gf+VU3LFMPCtIy3h82UP
	X7w8mbR6CLkdlNPniPCLvBIR0XsEp7Ro=
X-Gm-Gg: AZFdTZeSNAEltYm4AniY5pAvGvVXOwQio2zwLQ4okpL1F09gC+LiGzgdNb6Wi1T6/+8
	a2ZANKT6Y4l92tyatziNoqKOZ2guadRwYkDH+M/jfgo6dQ1Mi5nw+RFmhY8NSA/6I0O6QzyJrG3
	ao+/+THozJMQywzU6+y6toNJkBgN4bcUbyXlVJaZ7O2MPzTymj/igPW7F+WWRGlyY8Ki0wiWXs+
	olQX+9QI+v306vVi4p5LocXbol3T4aKFTmessF0+jGCA+aedt01hpJ1rB9KtUavy4EIUoGIB7Z7
	x3tkK0VMWpPkx7gMT9PxTxzCxebyQE++CHSBndDEFnqtnKcu+21zqOG0UjKriafXQDY8B5Hegq8
	qqOzmF0iM0xO+VZEGbKgiSf8+y7Lc0ceB17qWWvlg22aZt10sLlyQfcGi4iDjfO7eX/rW2YByik
	HxwF6uTy0bu2m727teKbMBt1APMeTwmqNNbzeENw5Qo3tiO9m92/NP+5PCFb8=
X-Received: by 2002:a05:690c:693:b0:8b3:58d3:b114 with SMTP id
 00721157ae682-8b660dbd8d3mr8744267b3.101.1796392446969; Fri, 04 Dec 2026
 05:54:06 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179633283854.20472.2166041983398323812@skku.edu> <CAEjxPJ6SKyQOdVFPsDYE83aV3w=zEJnyfOxpXZ4OttAwS66Phw@mail.gmail.com>
In-Reply-To: <CAEjxPJ6SKyQOdVFPsDYE83aV3w=zEJnyfOxpXZ4OttAwS66Phw@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 08:53:55 -0500
X-Gm-Features: Aa3M54rxLBYFT1PQSX9N5s5NN1188D7A_noUpVAbygxNwm8oWLN9Vqy7sUtFAXs
Message-ID: <CAEjxPJ5FhksspkepKkaOj1wNf7fV7nKJMKxq-ds=U6y+gxHyDg@mail.gmail.com>
Subject: Re: [PATCH v3] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	sashiko-reviews@lists.linux.dev, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:48=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Fri, Dec 4, 2026 at 12:06=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> =
wrote:
> >
> > policydb_read() trusts each symbol table's primary count independently
> > of its serialized entries.  A malformed policy can therefore request
> > oversized policy index arrays and trigger allocator warnings.
> >
> > Bound each count by the remaining policy size where every primary value
> > requires serialized data.  Exclude the type table on policy versions
> > before AVTAB because type attributes contribute to its primary count bu=
t
> > are not serialized in those versions.
> >
> > The input-size bound still permits large arrays when the policy contain=
s
> > padding.  Allocate all policy index arrays with kvzalloc and
> > __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> > requiring physically contiguous memory.
> >
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> > ---
>
> > diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/polic=
ydb.c
> > index fe0c0792583f..54d2a227aa7a 100644
> > --- a/security/selinux/ss/policydb.c
> > +++ b/security/selinux/ss/policydb.c
> > @@ -3015,6 +3020,14 @@ int policydb_read(struct policydb *p, struct pol=
icy_file *fp)
> >                         goto bad;
> >                 nprim =3D le32_to_cpu(buf[0]);
> >                 nel =3D le32_to_cpu(buf[1]);
> > +               if (i !=3D SYM_TYPES || p->policyvers >=3D POLICYDB_VER=
SION_AVTAB) {
>
> This is gated on the wrong policyvers; kernel policy formats do not
> include attributes in the type table until POLICYDB_VERSION_BOUNDARY
> (24).
> Please fix here and in the commit message.
> Also note that role attributes are counted in nprim but never
> serialized in kernel policies at any version; the check nonetheless
> passes because the bound is deliberately loose.

See also sashiko's review at
https://lore.kernel.org/selinux/CAEjxPJ6SKyQOdVFPsDYE83aV3w=3DzEJnyfOxpXZ4O=
ttAwS66Phw@mail.gmail.com/T/#m9a17bcf2eee55695f44fc4b2cea7fc02e993be25
