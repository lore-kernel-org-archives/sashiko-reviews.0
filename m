Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798275719;
	b=T2f5VycRfcHslu106WO/TtLJi7IgpedMitECgE9UXH5jkd9x27uc+yjtGWBu5e6cwWXj
	 CTKM3nupJNzn1GmPs52JZRHCqy8nNGvf5vtJuChgwTlOymuWCrFUvh8OHIRb62ZDwQjGb
	 yfuG/NhgZsR4VTFgH2SBW7+8RQ/Ctb1oeTO5EwbqSv8xoAO2b7/cXLdwVwayCaSdaf7+t
	 z1lFizWAYRc0abSR4waUWXXL4oNEoPdiAMQ+VjREhTSUXZB9UYbr6A1XS09gBmfcaDUDK
	 dNLmUP1OThKYlzVR6Uh1jlgDLF60MKWiMtn+sKOjYnTtD0V/bsjQpwaN0aGhMDTDsww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vNT6kEDQfpkDitHcqTP29Wo/U4vi2fHsZMGmsqxFrz0=;
	b=z7wCABnGR1f5nUH5tPwOaBB2tlxbJw2tXI6liAQAIIP69SRvg8Y3ddQW7jWkpHAfpLfx
	 Iq7Q6YnaNKpSAgTwi40kx0rjATfK3bNoQb8dOipNpiiKRYKQwjZRLtKXQ1lsyKqGDYF1n
	 1+5LBcUC9hp+1CCbsUKp3IM+ZF6+Q0d3K+vXRaGZnvoejlBbUIsbP3COeSTPg5VGSw+T7
	 oIqa5eeJ2DYKvNF7CpFN1rD8LRqPpCISfnbhr1igyiTRwm8IFOhaiF7a9rQ3J8lx0E7p1
	 vpmunVTzEQubEDTAxDBURLMVpWlUamFyn5tNEQFdX2TMEtLh8X++X3E+l/46CrxX1gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuoOfTiB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FB8606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 09:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuoOfTiB
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so24458125e9.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 01:01:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798275717; cv=none;
        d=google.com; s=arc-20260327;
        b=Llc9jzR3a3VOv31Pzxk73Jb3crv0nFzd31gy1NuBnhFncMBZT95r5rkBByPL2rh3Bq
         OHPcmm4cQufRRrXRgAR7N/NHkJ3A9OrieUHuOzGr8DZPVfS19kSeEDUIcnAnMaqcCjRn
         OeCapQNzNhUV8q4xWRnGereol7duyeY3rfyQAp8hOQY1axlKDngPSMxTQUWhGjlleSjT
         1Lt97UtKyKxGhKpjt5olJSbBkEjtuKPL/Mit8yprQ0aEnJkGox3NpR9uN3NpfPFTrpYd
         BGk3xeWjwdEVNU0AAZoA+RiEKKayVal40eKfT4YatN+Hd0Cvlk6jG5Nh79GWIucRgb9d
         g1Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vNT6kEDQfpkDitHcqTP29Wo/U4vi2fHsZMGmsqxFrz0=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=a2HGKWYipdLUKDdm/GI50xmKGB1SSrxbFcGdyd5vGIf3iH89XsHMp2Naa3KKAy7PsC
         TuZxl96HbrKS3pvgdsEjVQWOVVR/8Xx4ILeHMr8QHvouOzWPybD1n8zRSI/fdiPG1JTV
         aC0I3VJZxv6Eg5DtoasvZz5XLWrr/BLcKsIyggqosbi82+G7Vk7XsL1L1sexTQcjCqbk
         D2ExPE6x1VBuUKWlYYaVNBIntsXqJyeiKjgmzIxA1FoY1i+9x5I8HaMjPxT1eYi3qX75
         i9BJXIpz1VGHzh0bNRgdUNYghPGCqYNs6h2eohNN6DYVBZy/8LD42GluZbzfRFwkrxcu
         mOlg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798275717; x=1798880517; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNT6kEDQfpkDitHcqTP29Wo/U4vi2fHsZMGmsqxFrz0=;
        b=nuoOfTiBu1TLqxEHNHs7oH+A/n1cLdzx4D5yC2E8IKrjgf/rlML229AaEQiqFCYoUj
         O/6UFsQlmJOjvXn5VR8CEpy6UAq+1wP9ZcEGFLHIomA0SMXVfOp6iHH7cZIapWOZkJQd
         CTTSavbU9nJ9Q79TgZXHpVWCxkZzdrOE9r4vtsE9oZ2QW2jrub5rpji62psA67eC+i1V
         wDblzsDEQMPzBHpEq9JGPbZnS2zOB7+YMZvWDI/HinisCYae+gmY3iICzlZb2ArGcF7v
         fe96KE5LxfgWd8VftCQwoO6cgYd+5eKYPXn8dy0Zz32mM3g8VXDOY/0b7mtCHBQVQPyY
         7wxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275717; x=1798880517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNT6kEDQfpkDitHcqTP29Wo/U4vi2fHsZMGmsqxFrz0=;
        b=1jaLv10nsId7hg/UgTpdqzrkFzzYVH+RbEobYGWbDNC1jJuXPVdmc2FuZ9v16FswJ3
         xzyZrCPfaE5b6GneDKgXlfJLjjXwqopMuLzUnsRVgcevuh+NA96ry06ePfHgjPrTvCAU
         fF+D53O/2gJUgtkDgzHWeKLayhKX19Is795kdiDZfs2kHDG5kRLIxVIUGR2Dek7pzKbn
         XIruZCXCw8SSWQrsQvouaVs8sBdL/E3me7rx5YbJK7JbJVtkX6wKHXI6rkbsKbzZI0Qd
         YVI8i92JBcFzM5LIRdK0uecUpF1EWUS948xjwKza+U3iTCoozsQ7myAgWudUO9p7Oqy2
         NRKA==
X-Gm-Message-State: AB4q+uFSwU63dbkerUUDakofmpNaUvJjHGAsDFcrgwRSjsExqXYRsDYu
	7wioKsi2yG9o9ksw7jkCBQU4N3vtuyNaW9l9e9PZIUyV6q/oNt8MPC5kQu2AiHAwd1rAb7JcJYf
	q3C2bTdiN7SWd0StKmuSiXvfW2xNocZyD8+crFT6WgQ==
X-Gm-Gg: AZFdTZfG0YA5LdvUbxOXOTgvM0Vo1fiaBXuY3xFAewykF2WUlAMTaVZzB2sRD1/UpkS
	cpl3a9/XBAfowga4QBV3P9MudX6XtsbHGGaw11uKFIWnrwG64tNJz6ch106Ah3fmy8jpJcrnO2s
	BhFpqoxgSCqKgozIZVSuOMtXrKZgMPbYm6IdemlfAhWwhMIoLSKYYpWROArpHBeuPko2j3mgQfD
	1IIjM/oeNdxT2+8yQE2zRa667HrRLH5JZyUCdkvKSczl+sIjnWK/yKOcQ2+cgLYDyOkcwNtPwed
	kAXR1SB0Dcs9VB5h68uhAemiDN7G4AiCts8HnD95a6uVzZNyXOLM6GfYFbgChY8WLkVbOcgJ6sT
	UdepA5CLesA/5Dt8r+OPqKf5X4czQ5dpGKjDqCOC5+hcySFOZjkCgsBkSePcbVOi4hxw4wlDvFU
	iN6p7WLITnik79MxCgMKkBux9u0Mdz13YaBoZPeQ==
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id
 5b1f17b1804b1-4bdcf8bfb46mr226855385e9.14.1798275716247; Sat, 26 Dec 2026
 01:01:56 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226063847.400359-1-jt26wzz@gmail.com> <20261226063847.400359-2-jt26wzz@gmail.com>
 <sashiko-outbox-288705@kernel.org>
In-Reply-To: <sashiko-outbox-288705@kernel.org>
From: Zhenzhong Wu <jt26wzz@gmail.com>
Date: Sat, 26 Dec 2026 17:01:44 +0800
X-Gm-Features: Aa3M54o4MqAwS_CGDqDQZgu4pQUWJfLr17IwV93qx-6k2zFCZy6Qv-e767tiQeI
Message-ID: <CALgi0XkaB_3RE05M-C0P-e+4BD4KroNmemD_f9EyrLB2rCHwAw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 1/2] bpf: Expose expected_attach_type in bpf_prog_info
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Will fold this into v2.

On Sat, Dec 26, 2026 at 2:48=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpf: missing explicit 32-bit tail padding in struct
>   bpf_prog_info
> --
>
> commit f25e13f1f7a80fffa8c64ad0514285565deeb8fd
> Author: Zhenzhong Wu <jt26wzz@gmail.com>
>
> bpf: Expose expected_attach_type in bpf_prog_info
>
> This commit adds expected_attach_type to struct bpf_prog_info, populates =
it
> from prog->expected_attach_type in bpf_prog_get_info_by_fd(), and updates
> the corresponding BPF selftests.
>
> > diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
> > index 4cc342c8163a1..d88261897f85d 100644
> > --- a/include/uapi/linux/bpf.h
> > +++ b/include/uapi/linux/bpf.h
> > @@ -6919,6 +6919,7 @@ struct bpf_prog_info {
> >       __u32 attach_btf_obj_id;
> >       __u32 attach_btf_id;
> >       __u32 owner_prog_id; /* the program that has the code, see struct=
 bpf_prog_entry */
> > +     __u32 expected_attach_type;
> >  } __attribute__((aligned(8)));
>
> [Severity: Low]
> Should struct bpf_prog_info include an explicit __u32 :32; tail padding
> field after expected_attach_type?
>
> Because struct bpf_prog_info is aligned(8) and owner_prog_id ended on an
> 8-byte boundary, adding a single __u32 leaves 4 bytes of implicit tail
> padding.  This triggers -Wpadded warnings in userspace code and obscures
> the zero-checked tail slot, unlike struct bpf_map_info right below it.
>
> Adding __u32 :32; after expected_attach_type in both
> include/uapi/linux/bpf.h and tools/include/uapi/linux/bpf.h would keep th=
e
> tail padding explicit.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226063847.40=
0359-1-jt26wzz@gmail.com?part=3D1
