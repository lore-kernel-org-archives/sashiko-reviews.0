Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797783293;
	b=197g0lGIVr7nVeG+/f3Z5NnUoYDsi7e/W7iTYzBl1NffM5+DzujtRXo+IMHRekba/S9J
	 /gkoqvvkj33oTSCpU2CcfS7aqr8otrH5VEISfmHnBiRAmHvWGoK0DYjgmWN9xaMnhPpCD
	 3AC8KmNvT9TdM4ZooX2gl5AXsUviCwXH8/QhpJJ1oyIPin+9T5t4xym+pZSjqGxicakKt
	 wmXq/nGoHazEWjd7c/9TmEHaGWnmzJ83Tc8v0aY4scRqj4Ih5ghvUfLVTn/7Ld9rkhhPO
	 OwTr2SUt+wLhH7MwFpcYrLg4gc0Q5KYWmv+qRLFxcMTkVJjTnIUFHFA+QjP3QGFIvDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
	b=uljvIpssuR6UUEXMJkLCAR5JjOmPxbkliUzIm8hdhqxYGxJXfxyOHJc8VQQMxwduO6Sr
	 je88JDGN3QlwDL2aOCc5Pwz/zNBJ4SIwsjbtkAHm2oEwCduzd6bd5IhP0knbLnoliFsKZ
	 EJm9a+emRVP07BteceTZ8ZYy3stFeW8UppRvWvymIYpZz7iqW3zBMhmnNvSg4gOCzCBsg
	 yqEE+LGTUdtr0DOfZ8uSNBfYzWczJv4dj8bWhp9ghAb27Zeyr4ZeKSzztSYLncsDkOhpt
	 qV8IZwwnhfzXUeq429ymLsiH1DyBE/Q03RGIcMD6fimQc8Yt2kJokE+XmUW5P2IRv2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bj0kxDnV;
	arc=fail smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051FB606A32F
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 16:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bj0kxDnV
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8fd3018cbso1602617b3.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 08:14:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797783292; cv=none;
        d=google.com; s=arc-20260327;
        b=I31x0k3TIQchh7uODH+Z+TGx8Y26mm1O77RF4BQ26dlm4S/AgCkNwoozi6LjpMWXIa
         TMqUXSJyGjRuyjCHBeUHEN9xm1O8EUE9q3pArspSh7JeXHTbA2TrZvIQBy+g4Jag9lF0
         nvUm9DDlVrHjW4Pg2ia3K2U1huTAZCmWVkd7vPZH7KPe6NFBJPa/6vYHNn8XD8/+A0eS
         UEAnGr+x9pAlzLsRKbLqAGol1mEJtIiwlf21Lv3PoaefBIjlBEfwzkHBH+7wvdrbb17v
         yOlsrLCMChsjAoozVdTuqobabpQ4nvGi7aR1EOc0wivmLqpLEWiRGHllydixITMq6sR1
         PVPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
        fh=q2Zfa+3ia0gzLx7kGn8kqbj0BQmejQv+Gp55mP4NTUs=;
        b=GSA7RuF/5QKQmn5thsPfxWhMGDEe7oqyoAeJaMMuY+VjAlxjhF/UFiNn7gMNPDtfAI
         e42fmABkA+KglHcQpypbWUSBjyDzktEechZ/UhqXWzYXoPXvCOIzRppse7jT2twIpTlp
         oChujJEa1ayMDd08CkDNZipIQfPQTE6xK5c17lwopXkz8UEeyPuOiFAbkMhjsb4jx2Ln
         09r3IuM/nb7wY7fl32tXubnJscgLf1h8JoQF7hOhz42b5HJDqavmJQmVns1NW/KxUpBW
         7h3jjmmYdc1k1V+B+GrSfwIdrzMsBECPPUe6+CO6VcLJQ/hJXMWw69WoUZIo50eUk3IZ
         gucA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783292; x=1798388092; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
        b=bj0kxDnV7mbNpuZX5Y9lHub7IKSg+Gs0tHbMVaaF3Tra/9Qn/tROgNS0xol6+k6Dwd
         PCvktrxmpOiH85qIZejbrNTFPZYN/85jkjBkdmq6/QUZIfi9WmhAOXYC84Hen5MMnCNa
         e7BNiau0yAkmEONodW9xvxmNA6MybS3Y+X8J+zCrGIKdtZoBOQV4N3sCrgrPiTfusV3M
         KCv8szIGZS+tf6nhBTBENhCRUB9DCbOy1TgmpITP4r42xux+DG6VWHgy43TYsHin8EX2
         h3IzAuUIisayCJtgAZeFs6pM9+/sJfA3MbMO9YDVHlHOHX+GorjMbX1zhvbQjr0xLCR9
         9+jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783292; x=1798388092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
        b=CgXOVSL85zcvYw9Zs40F5zRCCt7T2GZcXNp4tZks7fMC8PNT/SEQGehJMZLA3oP/I6
         JXVxgFV6xKbWBJgG/fsw0KM9ZMA8vSPwrge2fNFD580eFBlY0l5B6xlLOb/UZr6+tKEN
         qtg4QSK45yziMFL0r+o5ModTyJiNAJk2kdupHYTUHvz5u79S6sx028O/MfmXhyIF1JE9
         +qvK2Pt19muxT0gAib4xCNZfTA8Cg3dkDDDhuYScw15NWbeUzVCLy4VJ4xOFEPZYlocc
         eccQYrndwZAXJCkU6DGIf5Js1nNQiStuA0iYD2ERDhGp7KzyzfZmFTGrrEXlBRVxsvkj
         Bnew==
X-Gm-Message-State: AB4q+uGMlTCDPlc61cEB6SLMpcZvUKmPw5voSgkJIzcgS3uDaamkUJWz
	VWsrjsjnQmW6ez5DO08aIXrimKHb80iCWlznEPPbR2gYsrnLuax1rhJuI5QHbQPWwc0K5pcfMkA
	GaIIJe5L6oVhehi1ds0blBJ8+Auz0LeOzO9nTgKU=
X-Gm-Gg: AZFdTZd16JCl1popXBuUgRiXrQb4zBu9Mh1lOyAXdiM0I4NyJ+Bc/5Ns174FIQeVl9N
	X33I2AowR8R9fxlMSUqO6SmqtR36WHhOcV/v4mKXSIEBWgd+yTlacYp/4b8rFJPvBXz6b0mwvdI
	3jewnOSWM6pbzIAMRr8C8vvFYooMWW6AO9Ki5XudfXYCuGliKAbKsRsqz2yAtYREFwUogwZuiWV
	EBk2Suk5E5K0fX5R1k+pufdguscykxXVDnhFir/YX8wB11sa1p/RCnqf2t6+lSC/f6KcjYwgXyo
	jOLiBr82/LbVf9hz4gHouF+eUt7lAWUmySEkG+QKXIeV8EoItU2gJoZjU7B40rpoNM0PvJwzNdi
	WUUQ3tZmKaI43JMAKpPaFYYWYInNJ3HTRX33y10e2UKrF0vQ9+fU5YzzZ9QRXPLc48DBrc9g9nk
	tXGzHIk32GbiEajzM=
X-Received: by 2002:a05:690c:112:b0:8b7:f3ab:8ad4 with SMTP id
 00721157ae682-8b8e4e54b04mr16727977b3.51.1797783292004; Sun, 20 Dec 2026
 08:14:52 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219192910.1142731-5-bestswngs@gmail.com> <sashiko-outbox-279809@kernel.org>
In-Reply-To: <sashiko-outbox-279809@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Sun, 20 Dec 2026 08:14:15 -0800
X-Gm-Features: Aa3M54rBiH5aFDqZqUG6VqlOomg50bCJ9jdll69ttIk_TMmURHgMsBAVDBQpM6Y
Message-ID: <CANgPUi1KomSMvJ35_hBAGBnasUYK+YBabb_rcqpoh_UemnmcbQ@mail.gmail.com>
Subject: Re: [PATCH bpf] bpf, lsm: Reject sk_storage helpers on untrusted hooks
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:11=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpf: dead prog->aux->dst_prog check in bpf_lsm_func_proto()
> --
>
> commit 5edd86cc26feb1ba02a8f3afe3db582b6e7f7126
> Author: Weiming Shi <bestswngs@gmail.com>
>
> bpf, lsm: Reject sk_storage helpers on untrusted hooks
>
> This commit adds bpf_lsm_sk_clone_security to untrusted_lsm_hooks and
> rejects bpf_sk_storage_get() and bpf_sk_storage_delete() in
> bpf_lsm_func_proto() when prog->aux->dst_prog is set or the hook is
> untrusted.
>
> > diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> > index 1e2acb7581e70..c21b2280bd861 100644
> > --- a/kernel/bpf/bpf_lsm.c
> > +++ b/kernel/bpf/bpf_lsm.c
> > @@ -269,8 +269,12 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const=
 struct bpf_prog *prog)
> >               return &bpf_inode_storage_delete_proto;
> >  #ifdef CONFIG_NET
> >       case BPF_FUNC_sk_storage_get:
> > +             if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
> > +                     return NULL;
> >               return &bpf_sk_storage_get_proto;
> >       case BPF_FUNC_sk_storage_delete:
> > +             if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
> > +                     return NULL;
> >               return &bpf_sk_storage_delete_proto;
> >  #endif /* CONFIG_NET */
> >       case BPF_FUNC_spin_lock:
>
> [Severity: Low]
> Can prog->aux->dst_prog ever be non-NULL in bpf_lsm_func_proto()?
>
> bpf_prog_load_check_attach() rejects a non-NULL dst_prog unless the progr=
am
> type is BPF_PROG_TYPE_TRACING or BPF_PROG_TYPE_EXT, so an LSM program nev=
er
> has prog->aux->dst_prog set.
>
> For freplace (BPF_PROG_TYPE_EXT), check_attach_btf_id() calls
> bpf_check_attach_target() before switching env->ops to the target's verif=
ier
> ops, and bpf_check_attach_target() rejects extending BPF_PROG_TYPE_LSM
> programs with -EINVAL.
>
> Both prog->aux->dst_prog checks are dead code, and the commit message's
> mention of rejecting freplace extensions is inaccurate.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219192910.11=
42731-5-bestswngs@gmail.com?part=3D1

Ok, will drop the dst_prog checks and update the commit message in v2.

Best,
Weiming Shi
