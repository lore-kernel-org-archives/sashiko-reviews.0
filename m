Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265535;
	b=wIvw7OnaX4uFRdTQgtIVVUIzBV8EWyye5+qs7vfWDG3VpbV0TZNl8RB3I6KXf0r/ufhG
	 eoE37afp9kDEYrHCx8hiIuso9tYDYldRimHaSzdpaosvldwxubKKbVOi7XlrWqr1p+pnE
	 zPT/bFsmN3b0knzl9qWA3NAFtu8CEdGbMjoMcU+cFMQgLgInLuqWb71TkVjuK/7qbZzoG
	 6exbKEzpYCDCvoWACrtCApHiikfVLMSxT/xhkJU1FQD5bepXNKj2jJuArevh0wwOm8WnM
	 eVWhOYFtDX/MJ6mJFHC+mm+DlMoY5Ico2J3ppo848pTubTYLB2uogJ1HIhNUuXF8sWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rqCEcwARz+iELWpjUi0YqLk39O9ZS4GHUZKpvRMpjBo=;
	b=iDp9rY5MmndrCDb0py8GKD30nNxK04Nj26ZEbr0rlUM2NjlsGap9MajoKFis5TNbei6e
	 hxa/BlH3EVgBpdeIF+DA9UzRyKuEEBZybMkusdoSUkIjg+44dbYCmYh93MHYv9PMjCetM
	 b8a5HodQ1UrxaBxJZ0EVVyVzltPzW7TbC7Gva/mBKwz1cIa6A3zsrov0PT/LKXJknyczk
	 gyxy1BiLKkup/3mw+7WsRTDdxdjLS0WcpYt0b8E7CvOQI1PIbsFTRxsnasGDa4WoyV46q
	 kFeJvguSJpAG7hmB8yVSk1U+floeUNydy9GLLxYhVfEnMK9L+CVXOs8310sMr/z3xGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=bHdbr+7k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0BF606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 02:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=bHdbr+7k
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so193436b3a.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 18:38:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265534; cv=none;
        d=google.com; s=arc-20260327;
        b=FZM1hVYhqHIdCfVksvtxw4gOSAUm7JqWY2kLVSRgZkYCnH3uvKJjf7fnwaiUglivBf
         EdDmrthiFWxiI5Q6ADuolpDn2o05zlNY3HXboyDuCIhIMyj/2LC5aCPbinic2t1PdJVi
         JjSLEH6CgKJdHM7hyGnG1G6dhcvhOAEpR82MmNRztKmpO47+iceMymtF0x6tpCuMr6nV
         yq4v30GuYaZTm+mfDleT2pF1Q7XrgvCEqoodNn6mhGVltQAIxpB+nU92NqWKYGtWkMQQ
         nRv+5Cmq4rs1LwvBsaZQ2lYbudqJWsat7fNpTXnXrFjFa8buFyLRJYXfWDA7CcUiA/XK
         Yl9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rqCEcwARz+iELWpjUi0YqLk39O9ZS4GHUZKpvRMpjBo=;
        fh=P6GFKZYqBY0vUePYUQy4qQoXh7sYpHn7cBQUjfGCMm0=;
        b=WqpPX0jGZ4XR5ZBybMqK5d6puJtz5o3+9H7CskmRRpQiVRxhgPRj7g/BGwDJG2CePL
         5xAuCG3IE62Hway9uyoZgOeetIrUZ8HCSoL3YOwNiRKmvGmQJ/H/qzQt7hyegO1tBfLK
         lfZow3Zhkb+gNPKY/n1W8qTLzqzXTYDjFP/fMk7BXwQALGQP9mQSOms7utmv2H8WexKW
         WErVR3BZDmYGlQ/tpnk18J39AHGXf7bXntvT5WlrxPnhwP9kRR39pnqvVNSGYy9bGlAe
         GsYVuny3xYDU7/ejF/wguLDIxob/qcLAOKGZHrOWYSoUTdbDLTmejH5Kxw8Hqs/iRWF3
         nLew==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796265534; x=1796870334; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rqCEcwARz+iELWpjUi0YqLk39O9ZS4GHUZKpvRMpjBo=;
        b=bHdbr+7kzXK/6rye0DrNmOYmXQCunqWPvTkkYUBmVLoe5Ciy53D/6xaK27/CJAVUXV
         hZb/Iw2bBfeaJT9RBYq3YI3WyRQwM0abo9xEXBX/XKjOlOYNgOfahIFZ7MOmFiRd59N6
         aGElOT6P+0Ff9quE21XS0icdX5cP52eXMrVCdsFAPKl+IId/a5uivoqtHRtZAKWIU3QP
         Nk/NUQMaHGrZOB1k5OjU5JILNw8GXbirY8bXI8M3V0Rsy9Ag6q/xtzIMuWLtN6DnN831
         7tv31qQF5xtlTxb5EBYtpxzvAFnwESJNCUrgrje7644vmSgUtO+RrlhXPRLQlKVC4sym
         db0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265534; x=1796870334;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rqCEcwARz+iELWpjUi0YqLk39O9ZS4GHUZKpvRMpjBo=;
        b=pIOVsJ5WwdHk5X6f2MGSk4lD+5bQBvXmxJbROAIkevupMFPboyz5kavS888+QpO+xZ
         70cHLjFOsi9KtqY8IIi1RuKEvioCiCgrqD+npQAQyt2iV8xbsAMeDJHbd201J+dRc6Uz
         HjB0TgbAUKO0rZqCFMUNIGooUytrDTXKpsd0Kwnq9VfMH2eiwLm516Bcy754ZIkHpd6E
         ZjJVbi8EGcR6c10sYF2RekqQvu1XXHtgqVpsoR/PnKtTUqY8u9y5loA+/JfyitZKCcR6
         cmiNjOr0cnB3o1mcNE7u8j31fCxRyqQIIwOZsKXz0SAD2Wt2PuW5hwo3aEbs7LwF+OrG
         x9Hg==
X-Gm-Message-State: APuU4Z8ELE4CT3DBdMlqfb9fZ29JlDSIFMooug2LvE/1XGqa3YB+6Fdo
	ONp4x4ese2iHuQrQ7hFIAehTiD+VISaYz9SQo7DuRgNeLdwgssWlgSArTdRKAh9GW0aRYGcuAQg
	A8TS951oX3brqcasjL6FHHvui+ur/PQmKpHOgLZ3fjnzQubt9Ge/hhsYub54=
X-Gm-Gg: AZFdTZdbWsarauFL5YDw+fNUQoZ+fni4aHShAsfmfdfY11vX31qgGz8glZfprND4893
	ihmtLzH68tr3GBOD6/M8ZoON3hDATJre3iHrIz7f55wxwBes4MQ//sSKwu/Vq2H/ZfFM9uz/f0V
	QzMarI8KFrXOOsxpMFk4ukfkBEthOEobrPW2N/E2xbRVehtm+w/7vFaNniuDhSt9DxghZijZzVU
	K07QhNN20HX6zd0rNsKnslUR+V9OXSBaomnmVABvx80eomrD93xyEH57VwYIRsGUPckE4gIjTp/
	E3/osW7ns1Nja/63V3c1YqVAqaAYK5diC61Gek1SxrmXHVG9gZT8SlCz9OUXKxEk8Dn7nH8PpNa
	86R7ow6CgO7H6h4QZwLb+GCIPmGj91BOY/Vz8xcsyZGT52gDwugiYzSMr3YOwwjRCntMVawDrRF
	IAmteYJQYDjz85ew==
X-Received: by 2002:a05:6a21:920d:b0:3fa:c1f3:5406 with SMTP id
 adf61e73a8af0-4014b56428emr43516113637.12.1796265534287; Wed, 02 Dec 2026
 18:38:54 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260921133145.17768-2-stephen.smalley.work@gmail.com> <20260921134830.ADFE41F000FF@smtp.kernel.org>
In-Reply-To: <20260921134830.ADFE41F000FF@smtp.kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 21:38:42 -0500
X-Gm-Features: Aa3M54pm-wRk1Tiw9z7sE_zAwg54HhhyARoKiZ_Xlfq-tknliCPpVg3-PzmimBk
Message-ID: <CAHC9VhRKkqfZNPyti3zryYN75=+hYxyp=QetqJH0vmTFmbSz3w@mail.gmail.com>
Subject: Re: [PATCH v5] selinux: implement namespace_init and
 namespace_install hooks
To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Sep 21, 2026 at 9:59=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential issu=
e(s) to consider:
> - [Medium] selinux: audit log records ns_id=3D0 for all namespace creatio=
ns
> --
>
> commit ee58aea3229beb02443b58cad2bfbb58dd22830b
> Author: Daniel Durning <danieldurning.work@gmail.com>
>
> selinux: implement namespace_init and namespace_install hooks
>
> Add implementations of the namespace_init and namespace_install
> hooks for SELinux. Corresponding permissions are defined for each
> hook (create and setns, respectively).
>
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > index f2394cf6646e5..cd7ec2c90d1d0 100644
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
> [ ... ]
> > @@ -7184,6 +7211,41 @@ static int selinux_inode_getsecctx(struct inode =
*inode, struct lsm_context *cp)
> >       cp->id =3D LSM_ID_SELINUX;
> >       return 0;
> >  }
> > +
> > +static int selinux_namespace_init(struct ns_common *ns)
> > +{
> > +     struct common_audit_data ad;
> > +     struct ns_security_struct *nssec =3D selinux_ns(ns);
> > +     u16 sclass =3D ns_type_to_security_class(ns);
> > +     u32 sid =3D current_sid();
> > +
> > +     ad.type =3D LSM_AUDIT_DATA_NS;
> > +     ad.u.ns.ns_type =3D ns->ns_type;
> > +     ad.u.ns.ns_id =3D ns->ns_id;
>
> [Severity: Medium]
> Will this regression result in the audit log systematically recording an
> ns_id of 0 for every namespace creation?

This will be fixed with the patch below:

https://lore.kernel.org/linux-security-module/20261029-work-security-namesp=
ace_free-v2-4-65591dbba7b3@kernel.org/

--=20
paul-moore.com
